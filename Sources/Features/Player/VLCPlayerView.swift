import SwiftUI
import UIKit
import VLCKit

/// VLCKit 的 SwiftUI 包装：P0 用于验证 VLCKit 已正确链接、嵌入并可播放。
struct VLCPlayerView: UIViewRepresentable {
    let url: URL
    @Binding var isPlaying: Bool

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        context.coordinator.attach(to: view, url: url)
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        context.coordinator.update(url: url, isPlaying: isPlaying)
    }

    static func dismantleUIView(_ uiView: UIView, coordinator: Coordinator) {
        coordinator.stop()
    }

    final class Coordinator {
        private let player = VLCMediaPlayer()
        private var currentURL: URL?
        private var lastRequestedPlaying = false

        func attach(to view: UIView, url: URL) {
            player.drawable = view
            load(url: url)
        }

        func update(url: URL, isPlaying: Bool) {
            if currentURL != url {
                load(url: url)
                return
            }
            guard isPlaying != lastRequestedPlaying else { return }
            lastRequestedPlaying = isPlaying
            if isPlaying {
                player.play()
            } else {
                player.pause()
            }
        }

        func stop() {
            player.stop()
            player.drawable = nil
            currentURL = nil
            lastRequestedPlaying = false
        }

        private func load(url: URL) {
            currentURL = url
            lastRequestedPlaying = true
            player.stop()
            player.media = VLCMedia(url: url)
            player.play()
        }
    }
}
