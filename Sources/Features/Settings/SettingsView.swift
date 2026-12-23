import SwiftUI

struct SettingsView: View {
    private var version: String {
        let short = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "0.1.0"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return "\(short) (\(build))"
    }

    private var bundleID: String {
        Bundle.main.bundleIdentifier ?? "com.cili.app"
    }

    var body: some View {
        NavigationStack {
            List {
                Section("关于") {
                    LabeledContent("版本", value: version)
                    LabeledContent("Bundle ID", value: bundleID)
                }

                Section("播放内核") {
                    LabeledContent("引擎", value: "VLCKit 4.0.0-b1")
                    LabeledContent("许可证", value: "LGPL-2.1+")
                    NavigationLink("播放器自测") {
                        PlayerLabView()
                    }
                    if let url = URL(string: "https://github.com/videolan/vlckit") {
                        Link("VLCKit 源码", destination: url)
                    }
                }

                Section("隐私") {
                    Text("无账号、无广告、无统计、无崩溃上报、无自有服务器。所有下载与播放均在本机完成。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Section("进度") {
                    Text("P0 工程骨架：磁力解析、下载、文件预览与边下边播将在 P1–P3 接入。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("设置")
        }
    }
}
