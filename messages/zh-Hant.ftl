no-links =
    .text = 無連線
    .tts = 目前沒有連線
    .morse = WU LIANXIAN

incoming-text =
    .text = { $source }說：{ $body }
    .tts = { $kind ->
        [node] 節點 { $source } 傳來訊息：{ $body }
       *[callsign] { $source }說：{ $body }
        }
    .morse = { $source } SHUO { $body }

peer-connected-local =
    .text = { $peer } 已連線
    .tts = { $peer } 已連線
    .morse = { $peer } YI LIANXIAN

peer-disconnected-local =
    .text = { $peer } 已離線
    .tts = { $peer } 已離線
    .morse = { $peer } YI DUANXIAN

link-status =
    .text = { $count ->
        [1] 鏈路 { $peer } { $mode ->
            [transceive] 收發
            [monitor] 僅接收
           *[local] 本機
        }
       *[other] { $count }條鏈路。{ $peer } { $mode ->
            [transceive] 收發
            [monitor] 僅接收
           *[local] 本機
        }
    }
    .tts = { $count ->
        [1] 已連線 { $peer }。{ $mode ->
            [transceive] 收發
            [monitor] 僅接收
           *[local] 本機
        }
       *[other] 共有 { $count } 條鏈路。{ $peer } { $mode ->
            [transceive] 收發
            [monitor] 僅接收
           *[local] 本機
        }
    }
    .morse = { $count ->
        [1] LIANXIAN { $peer } { $mode ->
            [transceive] SHOUFA
            [monitor] JIN JIESHOU
           *[local] BENJI
        }
       *[other] { $count } TIAO LIANXIAN { $peer } { $mode ->
            [transceive] SHOUFA
            [monitor] JIN JIESHOU
           *[local] BENJI
        }
    }

last-keyed-none =
    .text = 無上次發射紀錄
    .tts = 目前沒有發射紀錄
    .morse = WU SHANGCI FASHE

last-keyed =
    .text = 上次發射：{ $peer }
    .tts = 上次發射的節點是 { $peer }
    .morse = SHANGCI FASHE { $peer }

peer-connected-third-party =
    .text = { $first } 已連線到 { $second }
    .tts = { $first } 已連線到 { $second }
    .morse = { $first } YI LIANXIAN { $second }

peer-disconnected-third-party =
    .text = { $first } 已與 { $second } 中斷連線
    .tts = { $first } 已與 { $second } 中斷連線
    .morse = { $first } YI DUANKAI { $second }

day-of-week =
    .text = { $day ->
        [sunday] 星期日
        [monday] 星期一
        [tuesday] 星期二
        [wednesday] 星期三
        [thursday] 星期四
        [friday] 星期五
        *[saturday] 星期六
    }
    .tts = { $day ->
        [sunday] 星期日
        [monday] 星期一
        [tuesday] 星期二
        [wednesday] 星期三
        [thursday] 星期四
        [friday] 星期五
        *[saturday] 星期六
    }
    .morse = { $day ->
        [sunday] XINGQI RI
        [monday] XINGQI YI
        [tuesday] XINGQI ER
        [wednesday] XINGQI SAN
        [thursday] XINGQI SI
        [friday] XINGQI WU
        *[saturday] XINGQI LIU
    }

greeting-morning =
    .text = 早上好
    .tts = 早上好
    .morse = ZAO AN

greeting-afternoon =
    .text = 下午好
    .tts = 下午好
    .morse = WU AN

greeting-evening =
    .text = 晚上好
    .tts = 晚上好
    .morse = WANSHANG HAO

time-announcement =
    .text = { $greeting_text }。現在時間是 { $time }。
    .tts = { $greeting_tts }。現在時間是 { $time }。
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $period ->
        [am] 上午
       *[pm] 下午
    }{ $join }{ $hour }點{ $join }{ $exact_hour ->
        [yes] 整
       *[no] { $minute }分{ $include_seconds ->
            [yes] { $join }{ $second }{ $second_number ->
                [1] 秒
               *[other] 秒
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }點{ $join }{ $exact_hour ->
        [yes] 整
       *[no] { $minute }分{ $include_seconds ->
            [yes] { $join }{ $second }{ $second_number ->
                [1] 秒
               *[other] 秒
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = { $join }{ $number ->
        [0] 零
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] 零
        [1] 一
        [2] 二
        [3] 三
        [4] 四
        [5] 五
        [6] 六
        [7] 七
        [8] 八
        [9] 九
        [10] 十
        [11] 十一
        [12] 十二
        [13] 十三
        [14] 十四
        [15] 十五
        [16] 十六
        [17] 十七
        [18] 十八
        [19] 十九
        [20] 二十
        [21] 二十一
        [22] 二十二
        [23] 二十三
        [24] 二十四
        [25] 二十五
        [26] 二十六
        [27] 二十七
        [28] 二十八
        [29] 二十九
        [30] 三十
        [31] 三十一
        [32] 三十二
        [33] 三十三
        [34] 三十四
        [35] 三十五
        [36] 三十六
        [37] 三十七
        [38] 三十八
        [39] 三十九
        [40] 四十
        [41] 四十一
        [42] 四十二
        [43] 四十三
        [44] 四十四
        [45] 四十五
        [46] 四十六
        [47] 四十七
        [48] 四十八
        [49] 四十九
        [50] 五十
        [51] 五十一
        [52] 五十二
        [53] 五十三
        [54] 五十四
        [55] 五十五
        [56] 五十六
        [57] 五十七
        [58] 五十八
        [59] 五十九
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = 節點，{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = 現在時間是 { $time }。
    .morse = { $time }

site-temperature =
    .text = 溫度：{ $temperature }
    .tts = 溫度為 { $temperature }。
    .morse = WENDU { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } 不可用
    .tts = 無法取得 { $label }。
    .morse = { $label } WUFA QUDE

site-query-unavailable =
    .text = 無法取得指定量測值
    .tts = 無法取得指定量測值。
    .morse = WUFA QUDE LIANGCE ZHI

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label } 為 { $value }{ $unit }。
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } 啟動
    .tts = { $label } 已啟動。
    .morse = { $label } QIDONG

site-input-inactive =
    .text = { $label } 未啟動
    .tts = { $label } 未啟動。
    .morse = { $label } WEI QIDONG

site-unit-volts =
    .text = 伏
    .tts = 伏
    .morse = V

site-unit-amps =
    .text = 安
    .tts = 安
    .morse = A

site-unit-celsius =
    .text = 攝氏度
    .tts = 攝氏度
    .morse = C

site-unit-watts =
    .text = 瓦
    .tts = 瓦
    .morse = W

site-unit-joules =
    .text = 焦耳
    .tts = 焦耳
    .morse = J

site-unit-rpm =
    .text = 轉每分鐘
    .tts = 轉每分
    .morse = RPM

site-unit-percent =
    .text = 百分比
    .tts = 百分比
    .morse = BAIFENBI

loop-rejected =
    .text = 拒絕連線節點 { $node }：會形成迴路
    .tts = 連線 { $node } 會形成迴路，已拒絕。
    .morse = JUJUE LIANXIAN { $node } HUI YOU HUILU

remote-command-unsupported =
    .text = 節點 { $node } 不支援遠端指令
    .tts = { $node } 不支援遠端指令
    .morse = JIEDIAN { $node } BU ZHIYUAN YUANDUAN ZHILING

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] 節點 { $node } { $callsign }
       *[node] 節點 { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] 節點 { $node } { $callsign }
       *[node] 節點 { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] JIEDIAN { $node } { $callsign }
       *[node] JIEDIAN { $node }
    }

priority-group-selected =
    .text = { $group }：節點 { $peer } 已連線
    .tts = { $group }。{ $peer } 已連線
    .morse = { $group } JIEDIAN { $peer } YI LIANXIAN

priority-group-unavailable =
    .text = { $group } 不可用
    .tts = { $group } 不可用
    .morse = { $group } BU KE YONG

scheduled-link-change =
    .text = { $direction ->
        [connect] { $time_remaining }後連線 { $target }
       *[disconnect] { $time_remaining }後與 { $target } 中斷連線
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] { $time_remaining } HOU LIANXIAN { $target }
       *[disconnect] { $time_remaining } HOU DUANKAI { $target }
        }

repeater-timed-out =
    .text = 發射 { $duration }後，中繼台逾時。
    .tts = 發射 { $duration }後，中繼台逾時。
    .morse = ZHONGJITAI { $duration } HOU YUSHI

repeater-timeout-cleared =
    .text = 中繼台發射逾時已解除。
    .tts = 中繼台發射逾時已解除。
    .morse = ZHONGJITAI YUSHI YI JIECHU

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count }個月
           *[other] { $count }個月
            }
        [week] { $count ->
            [one] { $count }週
           *[other] { $count }週
            }
        [day] { $count ->
            [one] { $count }天
           *[other] { $count }天
            }
        [hour] { $count ->
            [one] { $count }小時
           *[other] { $count }小時
            }
        [minute] { $count ->
            [one] { $count }分鐘
           *[other] { $count }分鐘
            }
       *[second] { $count ->
            [one] { $count }秒
           *[other] { $count }秒
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head }，{ $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = 峰值 { $peak_dbfs } 滿刻度分貝。均方根位準 { $rms_dbfs } 滿刻度分貝。
    .tts = 峰值 { $peak_dbfs } 滿刻度分貝。均方根位準 { $rms_dbfs } 滿刻度分貝。
    .morse = FENGZHI { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = 沒有輸入數字
    .tts = 沒有輸入數字
    .morse = WU SHUZI
pad-test-overflow =
    .text = 輸入數字過多
    .tts = 輸入數字過多
    .morse = SHUZI GUODUO
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] 星號
        [pound] 井字鍵
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] XINGHAO
        [pound] JINGZI
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = 遠端電台指令已執行。
    .morse = YUANDUAN ZHILING WANCHENG
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] 遠端電台正忙，請重試。
        [stopped] 遠端電台不可用。
        [stale_source] 遠端電台指令已取消。
       *[rejected] 遠端電台指令失敗。錯誤 { $code }。
        }
    .morse = YUANDUAN { $reason ->
        [busy] ZHENG MANG
        [stopped] BU KE YONG
        [stale_source] QUXIAO
       *[rejected] SHIBAI { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] 赫茲
        [2] 毫瓦
        [3] D C S
        [4] 分貝
        [5] 每分鐘詞數
        [6] 比值
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] BILU
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] 接收頻率
        [2] 發射頻率
        [3] 模式
        [4] 通帶寬度
        [5] 接收 V F O
        [6] 發射 V F O
        [7] 異頻收發
        [8] 中繼台頻差
        [9] 接收微調
        [10] 發射微調
        [11] 發射功率
        [12] 發射 C T C S S
        [13] 接收 C T C S S
        [14] 發射 D C S
        [15] 接收 D C S
        [16] C T C S S 編碼
        [17] C T C S S 解碼
        [20] 按鍵發射
        [21] 載波偵測
        [100] 音訊增益
        [101] 射頻增益
        [102] 麥克風增益
        [103] 靜噪
        [104] 壓縮
        [105] 自動增益控制
        [106] 中頻偏移
        [107] 前置放大器
        [108] 衰減器
        [109] 雜訊抑制
        [110] 陷波
        [111] 電子鍵速度
        [200] 天線
        [300] 脈衝雜訊抑制
        [301] 雜訊抑制已啟用
        [302] 自動陷波
        [303] 手動陷波
        [304] 壓縮器已啟用
        [305] 天線調諧器已啟用
        [306] 監聽
        [307] 接收微調已啟用
        [308] 發射微調已啟用
        [400] 編碼來源
        [401] 解碼訊號來源
        [402] 解碼設定來源
        [403] 發射 D C S 反相
        [404] 接收 D C S 反相
       *[other] 設定 { $selector }
        }
    .morse = SET { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts } 為 { $value } { remote-unit.tts }。
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] 要求的設定。
        [applied] 已套用的設定。
        [observed] 讀回的設定。
       *[memory] 記憶頻道設定。
        } { $available ->
        [0] 不可用。
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] REQ
        [applied] APPL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] 接收頻率，赫茲
        [tx_hz] 發射頻率，赫茲
        [mode] 模式
        [bandwidth_hz] 通帶寬度，赫茲
        [rx_vfo] 接收 V F O
        [tx_vfo] 發射 V F O
        [split] 異頻收發已啟用
        [offset_hz] 頻差，赫茲
        [rit_hz] 接收微調，赫茲
        [rit_enabled] 接收微調已啟用
        [xit_hz] 發射微調，赫茲
        [xit_enabled] 發射微調已啟用
        [power_mw] 功率，毫瓦
        [channel] 頻道
        [encode_source] 編碼器來源
        [encode_control_source] 編碼器控制來源
        [encode_enabled] 編碼器已啟用
        [encode_ctcss_tenths_hz] 編碼 C T C S S，赫茲
        [encode_dcs_bits] 編碼 D C S 代碼
        [encode_inverted] 編碼反相
        [decode_source] 解碼器來源
        [decode_control_source] 解碼器控制來源
        [decode_enabled] 解碼器已啟用
        [decode_ctcss_tenths_hz] 解碼 C T C S S，赫茲
        [decode_dcs_bits] 解碼 D C S 代碼
        [decode_inverted] 解碼反相
        [tx_inhibited] 禁止發射
        [receive_permitted] 允許接收
        [serviced_ptt] 已套用的發射鍵狀態
        [running] 正在掃描
        [paused] 掃描已暫停
        [list] 掃描清單
        [activity_hold] 有訊號時暫停掃描
        [direction] 掃描方向
        [priority] 優先記憶頻道
        [failed_memory] 故障記憶頻道
        [last_error] 上次的掃描錯誤
        [deadline_ms] 下次操作時間，毫秒
        [skipped] 已跳過的項目
        [dwell_ms] 停留時間，毫秒
        [resume_delay_ms] 恢復延遲，毫秒
       *[memory] 目前記憶頻道
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] 調頻
            [2] 調幅
            [3] 上邊帶
            [4] 下邊帶
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] 控制器數字訊號處理
            [2] 外部
            [3] 電台
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] 控制器數字訊號處理
            [2] 外部
            [3] 電台
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] 不可用
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] 記憶頻道
       *[scans] 掃描清單
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }，編號 { $selector }。讀 { $read }，寫 { $write }。範圍 { $minimum } 至 { $maximum } { remote-unit.tts }，小數 { $places } 位。
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = 編號 { $selector }，選項 { $value }。
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = 沒有更多{ $catalog ->
        [capabilities] 設定
        [memories] 記憶頻道
       *[scans] 掃描清單
        }.
    .morse = JIESHU { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = 指令巨集已停止
    .tts = 指令巨集已停止
    .morse = JUJI YI TINGZHI

phone-authentication =
    .text = { $state ->
        [login] 輸入語音信箱號碼後按井字鍵
        [password] 輸入密碼後按井字鍵
        [authenticated] 語音信箱驗證成功
        [unavailable] 指定的操作不可用
        [failed] 指令失敗
       *[retry] 登入失敗。輸入語音信箱號碼後按井字鍵
        }
    .tts = { $state ->
        [login] 輸入您的語音信箱號碼後按井字鍵
        [password] 輸入您的存取碼後按井字鍵
        [authenticated] 語音信箱驗證成功
        [unavailable] 指定的操作不可用
        [failed] 指令失敗
       *[retry] 登入失敗。輸入語音信箱號碼後按井字鍵
        }
    .morse = { $state ->
        [login] XINXIANG HAOMA JINGZI
        [password] MIMA JINGZI
        [authenticated] YANZHENG CHENGGONG
        [unavailable] WUFA CAOZUO
        [failed] ZHILING SHIBAI
       *[retry] DENGLU SHIBAI XINXIANG HAOMA JINGZI
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] 指定的操作不可用
        [muted] 已靜音
        [unmuted] 已取消靜音
        [failed] 指令失敗
       *[completed] 指令已完成
        }
    .morse = { $result ->
        [unavailable] WUFA CAOZUO
        [muted] JINGYIN
        [unmuted] QUXIAO JINGYIN
        [failed] ZHILING SHIBAI
       *[completed] ZHILING WANCHENG
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] 線路忙線中。
        [unanswered] 無人接聽。
        [declined] 對方拒接。
       *[failed] 無法接通。
        }
    .morse = TONGHUA SHIBAI

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] 輸入語音信箱號碼後按 { $terminator }。
        [pin] 輸入存取碼後按 { $terminator }。{ voice-menu-back.tts }
        [retry] 登入失敗。輸入語音信箱號碼後按 { $terminator }。
        [menu] { $voice ->
                [shown] 聽留言按一，留話按二。
               *[hidden] { "" }
            } { $phone ->
                [shown] 電話接無線電按三。
               *[hidden] { "" }
            } { $announcement ->
                [shown] 公告按四。
               *[hidden] { "" }
            } 選好後按 { $terminator }。
        [folders] 收件匣按一，已儲存按二。{ voice-menu-back.tts }
        [inbox] 播放按一，跳過按二，儲存按三，刪除按四。{ voice-menu-back.tts }
        [empty] 沒有更多留言。{ voice-menu-back.tts }
        [destination] 輸入收件人信箱號碼後按 { $terminator }。{ voice-menu-back.tts }
        [record-rf] 按住發射鍵錄音，放開結束。{ voice-menu-back.tts }
        [record-phone] 聽到嗶聲後錄音。按 { $terminator }結束。{ voice-menu-back.tts }
        [review] 錄音完成。播放按一，重錄按二，{ $review_action ->
                [send] 發送按三
               *[save] 儲存按三
            }. { voice-menu-back.tts }
        [saved] 已儲存。
        [full] 留言儲存空間已滿。
        [interval] 輸入間隔分鐘數後按 { $terminator }。{ voice-menu-back.tts }
        [announcement] 新公告按零，瀏覽現有公告按一。{ voice-menu-back.tts }
       *[unavailable] 指定的操作不可用。
        }
    .morse = { $state ->
        [mailbox] XINXIANG HAOMA ZAI AN { $terminator }
        [pin] CUNQU MA ZAI AN { $terminator } { voice-menu-back.morse }
        [retry] DENGLU SHIBAI XINXIANG HAOMA ZAI AN { $terminator }
        [menu] { $voice ->
                [shown] SHOUTING 1 LIUYAN 2
               *[hidden] { "" }
            } { $phone ->
                [shown] DIANHUA JIERU DIANTAI 3
               *[hidden] { "" }
            } { $announcement ->
                [shown] GUANGBO 4
               *[hidden] { "" }
            } XUANZE HOU AN { $terminator }
        [folders] SHOUJIANXIA 1 YI CHUCUN 2 { voice-menu-back.morse }
        [inbox] BOFANG 1 TIAOGUO 2 CHUCUN 3 SHANCHU 4 { voice-menu-back.morse }
        [empty] MEIYOU GENG DUO LIUYAN { voice-menu-back.morse }
        [destination] SHOUJIANREN XINXIANG HAOMA ZAI AN { $terminator } { voice-menu-back.morse }
        [record-rf] ANZHU PTT LUYIN SONGKAI JIESHU { voice-menu-back.morse }
        [record-phone] TISHI YIN HOU LUYIN AN { $terminator } JIESHU { voice-menu-back.morse }
        [review] LUYIN WANBI BOFANG 1 CHONGLU 2 { $review_action ->
                [send] CHUANSONG 3
               *[save] CHUCUN 3
            }. { voice-menu-back.morse }
        [saved] YI CHUCUN
        [full] LIUYAN KONGJIAN YI MAN
        [interval] JIANGE FENZHONG ZAI AN { $terminator } { voice-menu-back.morse }
        [announcement] XIN GUANGBO 0 JIYOU GUANGBO 1 { voice-menu-back.morse }
       *[unavailable] WUFA CAOZUO
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = 返回請按 { $back }、零，再按 { $terminator }。
    .morse = FANHUI AN { $back } 0 { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } 有一條新留言。
       *[other] { $callsign } 有 { $count } 條新留言。
        }
    .morse = { $count ->
        [one] { $callsign } YOU YI TIAO XIN LIUYAN
       *[other] { $callsign } YOU { $count } TIAO XIN LIUYAN
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }。下一條按一，間隔按二，重錄按三。{ voice-menu-back.tts }
    .morse = { $name } XIAYI TIAO 1 JIANGE 2 CHONGLU 3 { voice-menu-back.morse }
