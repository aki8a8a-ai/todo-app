import SwiftUI
import WebKit

@main
struct TaskObservatoryApp: App {
    var body: some Scene {
        WindowGroup {
            WebView()
                .ignoresSafeArea()
                .background(Color(red: 0.027, green: 0.012, blue: 0.055))
                .preferredColorScheme(.dark)
        }
    }
}

struct WebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        let handler = context.coordinator
        config.userContentController.add(handler, name: "shareNotes")
        let web = WKWebView(frame: .zero, configuration: config)
        web.navigationDelegate = context.coordinator
        context.coordinator.webView = web
        web.scrollView.contentInsetAdjustmentBehavior = .never
        web.isOpaque = false
        let bg = UIColor(red: 0.027, green: 0.012, blue: 0.055, alpha: 1)
        web.backgroundColor = bg
        web.scrollView.backgroundColor = bg
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            web.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
    func makeCoordinator() -> Coordinator { Coordinator() }

    final class Coordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        weak var webView: WKWebView?

        // 「メモに保存」: iOSの共有シートを開く(メモ・リマインダー・ファイル等へ送れる)
        func userContentController(_ c: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "shareNotes",
                  let body = message.body as? [String: Any],
                  let text = body["text"] as? String else { return }
            let vc = UIActivityViewController(activityItems: [text], applicationActivities: nil)
            vc.setValue(body["title"] as? String ?? "タスク観測所", forKey: "subject")
            guard let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first,
                  var top = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController else { return }
            while let presented = top.presentedViewController { top = presented }
            vc.popoverPresentationController?.sourceView = webView
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            top.present(vc, animated: true)
        }

        // 外部リンクはアプリ内で開かず、標準ブラウザへ渡す
        func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if action.navigationType == .linkActivated, let url = action.request.url, !url.isFileURL {
                UIApplication.shared.open(url)
                decisionHandler(.cancel)
            } else {
                decisionHandler(.allow)
            }
        }
    }
}
