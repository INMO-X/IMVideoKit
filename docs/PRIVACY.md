# Privacy（IMVideoKit）

## 隐私清单

源码：`IMVideoKit/Resources/PrivacyInfo.xcprivacy`。

| Key | 取值 |
|-----|------|
| `NSPrivacyTracking` | `false` |
| `NSPrivacyTrackingDomains` | 空 |
| `NSPrivacyCollectedDataTypes` | 空。成片写在宿主沙盒，模板请求走宿主的 IMBaseKit 网络栈，本库不单独采集。 |
| `NSPrivacyAccessedAPITypes` | System boot time `35F9.1` |

`ProcessInfo.systemUptime` 只用来给导出日志算耗时，不上报开机时间。

不读 UserDefaults、文件时间戳、磁盘空间。

## 二进制里清单的位置

1. 每个切片：`IMVideoKit.framework/PrivacyInfo.xcprivacy`
2. CocoaPods：`IMVideoKit.bundle`（静态链接靠它进 App）

美摄 `NvStreamingSdkCore` 是动态库，嵌入后由宿主重新签名。该二进制未附带隐私清单。它不在苹果「常用第三方 SDK」名单上；若审核对它的 Required Reason API 提出要求，需要美摄提供清单，不要在本库里编造原因码。

## 宿主自己声明

相册读取 / 写入（素材与成片）、以及模板接口所需的账号登录。本库不申请相机权限（`DisableCapture`）。
