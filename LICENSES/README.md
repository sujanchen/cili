# 第三方组件与许可证

本仓库整体以 **AGPL-3.0** 发布（见根目录 `LICENSE`）。以下组件/来源的许可证与义务分别适用。

| 组件 | 版本/来源 | 许可证 | 使用方式 | 许可证文件 |
|---|---|---|---|---|
| VLCKit | [videolan/vlckit](https://github.com/videolan/vlckit) `4.0.0-b1`（官方 Swift Package；二进制由 download.videolan.org 分发） | LGPL-2.1+ | 动态链接并嵌入 `VLCKit.framework`，未修改源码 | `VLCKit-LGPL-2.1.txt` |
| Cloudn | [mengangs/Cloudn](https://github.com/mengangs/Cloudn) | AGPL-3.0 | P1 起裁剪复用其纯 Swift BT 内核 | `AGPL-3.0.txt` |
| iTorrent | [XITRIX/iTorrent](https://github.com/XITRIX/iTorrent) | MIT | 设计参考（顺序下载/首尾块优先/本地流服务），不包含 Firebase、广告、VLCKit 旧版或 libtorrent 代码 | `iTorrent-MIT.txt` |
| Gopeed | [GopeedLab/gopeed](https://github.com/GopeedLab/gopeed) | GPL-3.0 | 设计参考（任务状态机、tracker 订阅、HTTP 回退）；若直接翻译其代码将在此标注具体文件 | `Gopeed-GPL-3.0.txt` |

## VLCKit / LGPL-2.1+ 告知

- 本 App 动态链接 VideoLAN 的 VLCKit；VLCKit 及其修改版本（如有）的源码可从 <https://github.com/videolan/vlckit> 获取，本仓库未修改 VLCKit 源码。
- 对应版本标签：`4.0.0-b1`；Swift Package 地址：`https://github.com/videolan/vlckit.git`；官方二进制包：`https://download.videolan.org/cocoapods/prod/VLCKit-4.0-20261217-1231.zip`。
- 许可证全文见 `VLCKit-LGPL-2.1.txt`；版权归 VideoLAN 及其贡献者所有。
- 如你修改 VLCKit，请按 LGPL-2.1+ 要求公开修改并保留告知。

## 未使用的组件

本项目**不包含** Firebase、Google Mobile Ads、Unity Ads、Meta Audience Network、Sentry、Amplitude、Mixpanel、Flutter、Go 运行时、libtorrent、MobileVLCKit 3.x 等。
