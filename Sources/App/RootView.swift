import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("首页", systemImage: "link")
                }

            DownloadsView()
                .tabItem {
                    Label("下载", systemImage: "arrow.down.circle")
                }

            FilesView()
                .tabItem {
                    Label("文件", systemImage: "folder")
                }

            SettingsView()
                .tabItem {
                    Label("设置", systemImage: "gearshape")
                }
        }
        .tint(.orange)
    }
}
