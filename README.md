# cili

自用测试用的 iOS 下载器：SwiftUI、iOS 17+、磁力/直链下载、文件预览、边下边播。  
**不登录、无广告、无统计、无自有服务器**；构建产物为未签名 IPA，不上架 App Store、不使用 TestFlight。

- 公开仓库：<https://github.com/sujanchen/cili>
- Bundle ID：`com.cili.app`
- 当前阶段：**P0 工程骨架**（XcodeGen + SwiftUI 4 Tab + VLCKit 链接/播放自测 + 未签名 IPA 流水线）
- 播放内核：**[VLCKit 4.0.0-b1](https://github.com/videolan/vlckit)**（官方 Swift Package，LGPL-2.1+）

## 当前已实现（P0）

- XcodeGen `project.yml` 管理工程；不提交 `.xcodeproj`
- SwiftUI App：首页 / 下载 / 文件 / 设置 4 个 Tab
- 设置 → 播放器自测：输入 HTTP(S) 视频 URL，用 `VLCKit` 的 `VLCMediaPlayer` 播放，验证链接、嵌入与运行
- `Resources/Info.plist`：`ITSAppUsesNonExemptEncryption=false`、`MinimumOSVersion=17.0`、`UIFileSharingEnabled`、`UIBackgroundModes=[audio]`
- `Resources/PrivacyInfo.xcprivacy`：不追踪、不收集
- `.github/workflows/build.yml`：`macos-26` + Xcode 26.x + XcodeGen + `CODE_SIGNING_ALLOWED=NO` 构建 Release，打包 `Payload/cili.app → cili.ipa` 并上传 artifact

## 尚未实现（P1–P3）

- 磁力解析、元数据获取、BT 下载（CloudnKit 纯 Swift 内核接入）
- 直链下载、任务持久化、暂停/继续
- 文件页、QuickLook 预览
- 顺序分块 + MP4 `moov` 优先 + 本地回环 206 Range 服务 + VLCKit 边下边播

## 本地生成与构建（macOS）

```bash
brew install xcodegen
xcodegen generate
open cili.xcodeproj
```

或命令行构建未签名 Release：

```bash
xcodebuild \
  -project cili.xcodeproj \
  -scheme cili \
  -configuration Release \
  -sdk iphoneos \
  -destination 'generic/platform=iOS' \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  build
```

首次解析会下载 VLCKit 的官方二进制包（约 870 MB，含多平台切片），耗时取决于网络。

## GitHub Actions 构建与下载

1. 打开仓库 **Actions → build → Run workflow**（`workflow_dispatch`）
2. 等待 `Build unsigned cili.ipa` 绿色
3. 在运行页下载 artifact **`cili-unsigned-ipa`**（zip），解压得到 `cili.ipa` 与 `cili.ipa.sha256`
4. 校验：`shasum -a 256 cili.ipa`

> artifact 有保留期限（当前 30 天）；长期保存可把 `cili.ipa` 另挂到 GitHub Release。

## 安装（未签名 IPA）

`cili.ipa` **未签名**，不能直接安装，需要你自己的 Apple ID 重签：

- **AltStore / SideStore / Sideloadly**：导入 `cili.ipa`，用你自己的 Apple ID 签名安装；免费账号通常 7 天后需续签
- **TrollStore**：仅适用于其支持的系统版本，按 TrollStore 方式安装
- 若 App 内嵌 `Frameworks/VLCKit.framework`，重签工具需一并签名内嵌 framework

仓库不包含任何证书、描述文件、Apple ID、Team ID 或令牌；CI 不需要任何 Secrets。

## 功能边界

- **播放格式**：已选择引入 VLCKit，目标覆盖 MKV / AVI / FLV / TS 等主流容器与编码；仍不保证极冷门编码 100% 播放
- **后台**：不承诺 BT 后台持续下载；磁力下载与边下边播限前台。`UIBackgroundModes` 仅声明 `audio`
- **边下边播**：P3 实现；依赖顺序分块、MP4 `moov` 尾块优先与本地 127.0.0.1 HTTP 206 Range 服务
- **App Store**：不适用；`NSAllowsArbitraryLoads=true` 仅用于自用测试包兼容 HTTP tracker/直链

## 隐私

见 [PRIVACY.md](PRIVACY.md)。摘要：无账号、无 Keychain、无广告/统计/崩溃 SDK、无自有后端、无自动更新检查；仅访问用户提供的链接、tracker/peer，以及本机回环播放服务。

## 许可证与来源

- 本项目整体：**AGPL-3.0**（见 [LICENSE](LICENSE)）
- 设计/代码来源：Cloudn（AGPL-3.0）、iTorrent（MIT）、Gopeed（GPL-3.0，仅设计参考或翻译时标注）
- 唯一第三方二进制依赖：**VLCKit 4.0.0-b1**（LGPL-2.1+，动态链接，见 [LICENSES/README.md](LICENSES/README.md)）
- 不使用 Firebase、AdMob、Unity Ads、Meta Audience Network、Sentry、Flutter 等
