import SwiftUI
import WebKit

struct NightReaderView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: DimmerStore
    @State private var urlText = "https://en.m.wikipedia.org/wiki/Dark_adaptation"
    @State private var currentURL = URL(string: "https://en.m.wikipedia.org/wiki/Dark_adaptation")!

    var body: some View {
        NavigationStack {
            ZStack {
                WebView(url: currentURL)
                    .ignoresSafeArea(edges: .bottom)

                if store.isEnabled {
                    store.appearance.swiftUIColor
                        .ignoresSafeArea()
                        .allowsHitTesting(false)
                }
            }
            .navigationTitle("Night Reader")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Done") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        store.isEnabled.toggle()
                    } label: {
                        Image(systemName: store.isEnabled ? "moon.fill" : "moon")
                    }
                }
                ToolbarItem(placement: .bottomBar) {
                    HStack(spacing: 8) {
                        TextField("Enter URL", text: $urlText)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.URL)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .onSubmit { loadAddress() }
                        Button("Go") { loadAddress() }
                            .buttonStyle(.borderedProminent)
                    }
                }
            }
        }
    }

    private func loadAddress() {
        let trimmed = urlText.trimmingCharacters(in: .whitespacesAndNewlines)
        let normalized = trimmed.hasPrefix("http://") || trimmed.hasPrefix("https://")
            ? trimmed
            : "https://\(trimmed)"
        if let url = URL(string: normalized) {
            currentURL = url
        }
    }
}

private struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        if uiView.url != url {
            uiView.load(URLRequest(url: url))
        }
    }
}
