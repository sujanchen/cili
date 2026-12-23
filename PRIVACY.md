# cili 隐私说明 / Privacy Policy

生效日期：2026-12-23

## 一句话

**cili 没有账号体系、没有广告、没有统计分析、没有崩溃上报、没有自有服务器。** 下载与播放都在你的设备上完成，App 只直接连接你主动提供的链接、BT tracker/peer，以及本机回环播放服务。

## 1. 我们不做的事

- 不要求登录，不收集手机号、邮箱、Apple ID、姓名等账号信息
- 不保存 Cookie、访问令牌、刷新令牌，不使用 Keychain
- 不集成 Firebase、Google Analytics、AdMob、Unity Ads、Meta Audience Network、Sentry、Amplitude、Mixpanel 等 SDK
- 不做远程配置、不自动检查更新、不向开发者或第三方上传使用统计
- 不读取相册、通讯录、定位、麦克风、相机；不申请对应权限

## 2. 保存在设备上的数据

- **任务记录**：你创建的下载任务（链接、文件名、进度等）保存在 App 沙盒的 `Application Support` 中
- **下载文件**：保存在 App 沙盒的 `Documents/Downloads` 中，可通过系统“文件”App 访问或导出
- **日志**：仅保存在本机，不自动上传；不记录播放会话 token 或文件内容

删除 App 会一并删除沙盒数据。

## 3. 网络访问

- **你提供的磁力/种子/直链**：App 直接连接对应 tracker、DHT 节点、peer 或文件服务器，以完成你发起的下载
- **VLCKit 播放**：只访问你提供的播放地址或本机 `127.0.0.1` 回环地址；VLCKit 的本地网络发现功能未启用
- **本地回环服务（P3 接入）**：仅监听 `127.0.0.1`，路径含每次播放随机生成的 token，只提供当前任务已校验的字节，不接受上传或写操作

除上述直接连接外，App 不连接任何开发者服务器或第三方统计服务。

## 4. 第三方组件

- **VLCKit 4.0.0-b1**（VideoLAN，LGPL-2.1+）：本地媒体播放内核，不包含广告或统计 SDK；其源码与许可证见 `LICENSES/`
- **系统框架**：SwiftUI、UIKit、Foundation、Network、QuickLook 等由 iOS 提供

## 5. 儿童与政策变更

本 App 为自用测试工具，不面向儿童，也不会有意收集儿童信息。若未来功能变化导致数据处理方式改变，会更新本文件并修改生效日期。

## 6. 联系

请通过公开仓库提交 Issue：<https://github.com/sujanchen/cili/issues>
