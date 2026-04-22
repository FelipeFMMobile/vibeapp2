import SwiftUI
import WebKit

struct YouTubePlayerView: UIViewRepresentable {
    let videoURL: URL?

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.scrollView.isScrollEnabled = false
        webView.isOpaque = false
        webView.backgroundColor = .black
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        guard let videoURL else { return }

        if context.coordinator.lastLoadedURL != videoURL {
            context.coordinator.lastLoadedURL = videoURL
            let request = URLRequest(url: videoURL)
            webView.load(request)
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    final class Coordinator {
        var lastLoadedURL: URL?
    }
}

#Preview {
    YouTubePlayerView(
        videoURL: URL(string: "https://www.youtube.com/embed/dQw4w9WgXcQ")
    )
    .frame(height: 220)
    .padding()
}
