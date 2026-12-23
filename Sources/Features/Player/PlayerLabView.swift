import SwiftUI

struct PlayerLabView: View {
    @State private var urlText = "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"
    @State private var playbackURL: URL?
    @State private var isPlaying = false
    @State private var errorMessage: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("输入一个可公开访问的视频 URL，验证 VLCKit 播放链路。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                TextField("视频 URL", text: $urlText)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .keyboardType(.URL)
                    .textFieldStyle(.roundedBorder)

                HStack(spacing: 12) {
                    Button("播放") {
                        start()
                    }
                    .buttonStyle(.borderedProminent)

                    Button(isPlaying ? "暂停" : "继续") {
                        isPlaying.toggle()
                    }
                    .disabled(playbackURL == nil)

                    Button("停止") {
                        stop()
                    }
                    .disabled(playbackURL == nil)
                }

                if let playbackURL {
                    VLCPlayerView(url: playbackURL, isPlaying: $isPlaying)
                        .aspectRatio(16.0 / 9.0, contentMode: .fit)
                        .background(Color.black)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else {
                    ContentUnavailableView(
                        "尚未播放",
                        systemImage: "play.rectangle",
                        description: Text("点击“播放”后，VLCKit 会在这里渲染视频。")
                    )
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                    .background(Color.secondary.opacity(0.10))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                if let errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
            }
            .padding()
        }
        .navigationTitle("播放器自测")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func start() {
        let trimmed = urlText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: trimmed),
              let scheme = url.scheme?.lowercased(),
              ["http", "https"].contains(scheme)
        else {
            errorMessage = "请输入合法的 http/https 视频地址"
            return
        }
        errorMessage = nil
        playbackURL = url
        isPlaying = true
    }

    private func stop() {
        playbackURL = nil
        isPlaying = false
    }
}
