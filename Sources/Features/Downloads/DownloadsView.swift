import SwiftUI

struct DownloadsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "暂无下载任务",
                systemImage: "arrow.down.circle",
                description: Text("P1 接入 BT 内核后，磁力与直链任务会显示在这里。")
            )
            .navigationTitle("下载")
        }
    }
}
