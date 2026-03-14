import SwiftUI
import AVFoundation

// MARK: - 루프 재생 비디오 플레이어

struct LoopingVideoPlayerView: UIViewRepresentable {
    let videoName: String

    class VideoView: UIView {
        override class var layerClass: AnyClass { AVPlayerLayer.self }
        var playerLayer: AVPlayerLayer { layer as! AVPlayerLayer }
    }

    class Coordinator {
        var observerToken: NSObjectProtocol?
        deinit {
            if let token = observerToken {
                NotificationCenter.default.removeObserver(token)
            }
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> VideoView {
        let view = VideoView()
        view.backgroundColor = .black

        guard let url = Bundle.main.url(forResource: videoName, withExtension: "mp4") else {
            return view
        }

        let player = AVPlayer(url: url)
        player.isMuted = true
        player.actionAtItemEnd = .none
        view.playerLayer.player = player
        view.playerLayer.videoGravity = .resizeAspectFill

        context.coordinator.observerToken = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem,
            queue: .main
        ) { _ in
            player.seek(to: .zero) { _ in player.play() }
        }

        player.play()
        return view
    }

    func updateUIView(_ uiView: VideoView, context: Context) {}
}

// MARK: - 영상 배경 뷰

struct VideoBackgroundView: View {
    let videoName: String
    let fallbackColors: [Color]

    private var videoExists: Bool {
        Bundle.main.url(forResource: videoName, withExtension: "mp4") != nil
    }

    var body: some View {
        Group {
            if videoExists {
                LoopingVideoPlayerView(videoName: videoName)
                    .id(videoName)
                    .ignoresSafeArea()
            } else {
                LinearGradient(colors: fallbackColors, startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
            }
        }
    }
}

// MARK: - Preview

#Preview("영상 배경 - 공부 (영상 없음)") {
    VideoBackgroundView(
        videoName: "hiking",
        fallbackColors: [Color(red: 0.10, green: 0.30, blue: 0.14),
                         Color(red: 0.04, green: 0.14, blue: 0.06)]
    )
}

#Preview("영상 배경 - 휴식 (영상 없음)") {
    VideoBackgroundView(
        videoName: "shelter",
        fallbackColors: [Color(red: 0.30, green: 0.18, blue: 0.05),
                         Color(red: 0.14, green: 0.08, blue: 0.02)]
    )
}
