# RPT Advanced Traditional Mandarin
`rpt-advanced-lang-zh-hant` installs Traditional Mandarin text, speech and Morse forms at
`/usr/share/rpt-advanced/messages/v1/zh-Hant.ftl` for compatible standalone and
Asterisk hosts. It is optional; the compatible US English package remains
the required fallback. Installing or updating this pack neither restarts a
service nor writes operator overrides. Activate changed wording at the next
startup or module reload; reinstall the previous compatible version to
roll back wording changes.

## Checks
Preserve the message IDs, the three attributes, typed arguments and runtime
rendering bounds from the English v1 contract. Native amd64 and arm64
pull-request checks download the signed English 1.0.0-1 baseline and native
catalog library from the project APT repository. They call `from_sources`
with both source files, reject diagnostics, and verify localized rendering
and reversible independent installation.

```sh
bash tests/check-signed.sh
```

First-release translation is derived from the GPL-2.0-or-later project
catalog, English v1.0.0, full source hash
`3d26da7296ca33319c90e009c6b27c35ab20fd2d16e1b807c6a2bf9e9e3839f9`.
See [COPYING](COPYING). Technical validation does not certify translations
or voice quality; review radio wording before release.

After the exact tested tree merges to main, tag `v1.0.0`. The release
publishes the architecture-independent package, source, and checksums. The
signed intake requires an explicit repository/package pair; confirm the
same asset in both signed architecture indexes before announcing it.

This catalog is written in Traditional Chinese for Mandarin prompts. It does not provide Taiwanese Hokkien, Hakka, Cantonese or a speech voice. Morse prose uses tone-free Mandarin romanization.
