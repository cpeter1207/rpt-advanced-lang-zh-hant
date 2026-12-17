# SPDX-License-Identifier: GPL-2.0-or-later
"""Exercise the prebuilt catalog v1 API with exact signed English and a Traditional Mandarin overlay."""

import ctypes as c
import json
import os
import re
import sys
from contextlib import contextmanager
from pathlib import Path


# Layouts and compatibility checks follow rptadvmedia_catalog.h and catalog_smoke.c.
class Text(c.Structure):
    _fields_ = [("data", c.c_void_p), ("length", c.c_size_t)]


def text(data):
    if data is None:
        return Text()
    return Text(c.cast(c.create_string_buffer(data), c.c_void_p), len(data))


class Forms(c.Structure):
    _fields_ = [("text", Text), ("tts", Text), ("morse", Text)]


class Argument(c.Structure):
    _fields_ = [
        ("name", Text),
        ("kind", c.c_uint32),
        ("number", c.c_double),
        ("forms", Forms),
    ]


Handle = c.c_void_p
Sink = c.CFUNCTYPE(None, c.c_void_p, Forms)
Prepare = c.CFUNCTYPE(c.c_int32, Text, Text, Text, c.POINTER(Handle))
Format = c.CFUNCTYPE(
    c.c_int32, Handle, Text, c.POINTER(Argument), c.c_size_t, Sink, c.c_void_p
)


class CatalogAPI(c.Structure):
    _fields_ = [
        ("size", c.c_uint32),
        ("version", c.c_uint32),
        ("capability", c.c_uint8 * 16),
        ("capture", c.c_void_p),
        ("release", c.c_void_p),
        ("prepare", c.c_void_p),
        ("from_sources", Prepare),
        ("destroy", c.CFUNCTYPE(None, Handle)),
        ("inspect", c.c_void_p),
        ("warning", c.c_void_p),
        ("format", Format),
        ("format_bounded_attributes", Format),
    ]


def descriptor(library):
    get = library.rptadv_media_catalog_descriptor_v1
    get.argtypes = []
    get.restype = c.POINTER(c.c_uint32)
    pointer = get()
    if not pointer or pointer[0] < c.sizeof(CatalogAPI):
        raise RuntimeError("Missing or truncated catalog table")
    api = c.cast(pointer, c.POINTER(CatalogAPI)).contents
    if (
        api.version != 1
        or bytes(api.capability) != b"rptadv.catalog\0\0"
        or not all(getattr(api, name) for name, _ in api._fields_[3:])
    ):
        raise RuntimeError("Incompatible catalog v1 provider")
    return api


@contextmanager
def prepare(api, english, locale=b"en-US", overlay=None):
    handle = Handle()
    status = api.from_sources(
        text(locale), text(english), text(overlay), c.byref(handle)
    )
    if status == -2:  # RPTADV_CATALOG_INVALID_ENGLISH
        raise ValueError("Invalid or incomplete v1 English catalog")
    if status or not handle:
        raise RuntimeError(f"Catalog preparation failed ({status})")
    try:
        yield handle
    finally:
        api.destroy(handle)


def render(api, handle, message=b"no-links", argument=None):
    result = []

    @Sink
    def copy(_, forms):
        # All borrowed spans expire when this callback returns.
        result.append(
            tuple(
                c.string_at(f.data, f.length)
                for f in (forms.text, forms.tts, forms.morse)
            )
        )

    args = None if argument is None else c.byref(argument)
    status = api.format(handle, text(message), args, int(args is not None), copy, None)
    if status in (-3, -4):  # RPTADV_CATALOG_INVALID_MESSAGE, RPTADV_CATALOG_TOO_LONG
        raise ValueError(f"Invalid rendering of {message!r}")
    if status or len(result) != 1:
        raise RuntimeError(f"Expected exactly one rendering of {message!r} ({status})")
    return result[0]


class CatalogInfo(c.Structure):
    _fields_ = [("warning_count", c.c_size_t), ("speech_is_english", c.c_uint32)]


def contract(source):
    ids = {}
    for segment in re.split(rb"(?m)^(?=[a-z][a-z0-9-]*\s*=)", source):
        if not (message := re.match(rb"([a-z][a-z0-9-]*)\s*=", segment)):
            continue
        forms = {}
        attrs = re.split(rb"(?m)^\s+\.([a-z]+)\s*=", segment)
        for name, body in zip(attrs[1::2], attrs[2::2], strict=True):
            if name in forms:
                raise ValueError("Duplicate form")
            forms[name] = body
        if message[1] in ids:
            raise ValueError("Duplicate message")
        ids[message[1]] = forms

    def arguments(message, form, seen):
        key = (message, form)
        if key in seen:
            raise ValueError("Cyclic attribute reference")
        body = ids[message][form]
        names = set(re.findall(rb"\$([a-z][a-z0-9-]*)", body))
        for target, attribute in re.findall(
            rb"\{\s*([a-z][a-z0-9-]*)\.([a-z]+)\s*\}", body
        ):
            names.update(arguments(target, attribute, seen | {key}))
        return names

    return {
        message: {form: arguments(message, form, set()) for form in forms}
        for message, forms in ids.items()
    }


def main():
    baseline, translation, library = map(Path, sys.argv[1:])
    api = descriptor(c.CDLL(os.fspath(library)))
    try:
        english = baseline.read_bytes()
        overlay = translation.read_bytes()
        overlay.decode("utf-8")
        if contract(overlay) != contract(english):
            raise ValueError("Translation contract differs from English")
        inspect = c.CFUNCTYPE(c.c_int32, Handle, c.POINTER(CatalogInfo))(api.inspect)
        with prepare(api, english, b"zh-Hant", overlay) as handle:
            info = CatalogInfo()
            if (
                inspect(handle, c.byref(info))
                or info.warning_count
                or info.speech_is_english
            ):
                raise ValueError(
                    f"Traditional Mandarin overlay diagnostics: {info.warning_count}"
                )
            peer = b"506316"
            forms = Forms(text(peer), text(peer), text(peer))
            arg = Argument(text(b"peer"), 1, 0, forms)
            if render(api, handle, b"peer-connected-local", arg) != (
                peer + " 已連線".encode(),
                peer + " 已連線".encode(),
                peer + b" YI LIANXIAN",
            ):
                raise ValueError(
                    "Traditional Mandarin peer forms unexpectedly fell back"
                )
            generic = render(api, handle)
            with prepare(api, english) as fallback:
                if any(
                    a == b for a, b in zip(generic, render(api, fallback), strict=True)
                ):
                    raise ValueError(
                        "Traditional Mandarin link status unexpectedly fell back"
                    )
    except (KeyError, OSError, ValueError) as error:
        print(error, file=sys.stderr)
        return 65
    print(
        json.dumps(
            dict(
                zip(
                    ("text", "tts", "morse"), (m.decode() for m in generic), strict=True
                )
            )
        )
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
