import SwiftUI

struct FilesView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "暂无已下载文件",
                systemImage: "folder",
                description: Text("下载完成的文件会保存在 App 的 Documents 目录，并可通过“文件”App 访问。")
            )
            .navigationTitle("文件")
        }
    }
}
