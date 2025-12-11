//
//  WebViewRepresentable.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI
import WebKit
import Combine

// MARK: - Navigation Action
enum WebViewNavigationAction: Equatable {
    case goBack
    case goForward
    case reload
}

// MARK: - WebView Representable
struct WebViewRepresentable: UIViewRepresentable {
    let url: URL
    let navigationAction: WebViewNavigationAction?

    @Binding var canGoBack: Bool
    @Binding var canGoForward: Bool
    @Binding var currentURL: URL?

    func makeCoordinator() -> Coordinator {
        Coordinator(
            canGoBack: $canGoBack,
            canGoForward: $canGoForward,
            currentURL: $currentURL
        )
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        webView.scrollView.bounces = true
        webView.customUserAgent = "Mozilla/5.0 AppleWebKit Safari Mobile"

        // Setup refresh control
        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(
            context.coordinator,
            action: #selector(Coordinator.handleRefresh),
            for: .valueChanged
        )
        webView.scrollView.addSubview(refreshControl)
        context.coordinator.refreshControl = refreshControl

        // Setup Combine subscriptions
        context.coordinator.setupSubscriptions(for: webView)

        // Load initial URL
        webView.load(URLRequest(url: url))

        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        // Handle URL changes
        if context.coordinator.lastLoadedURL != url {
            context.coordinator.lastLoadedURL = url
            webView.load(URLRequest(url: url))
        }

        // Handle navigation actions
        if let action = navigationAction, action != context.coordinator.lastNavigationAction {
            context.coordinator.lastNavigationAction = action

            switch action {
            case .goBack:
                webView.goBack()
            case .goForward:
                webView.goForward()
            case .reload:
                webView.reload()
            }
        }
    }

    static func dismantleUIView(_ webView: WKWebView, coordinator: Coordinator) {
        coordinator.cleanup()
    }

    // MARK: - Coordinator
    class Coordinator: NSObject, WKNavigationDelegate {
        private var canGoBackBinding: Binding<Bool>
        private var canGoForwardBinding: Binding<Bool>
        private var currentURLBinding: Binding<URL?>

        private var cancellables = Set<AnyCancellable>()
        var refreshControl: UIRefreshControl?
        var lastLoadedURL: URL?
        var lastNavigationAction: WebViewNavigationAction?

        init(canGoBack: Binding<Bool>, canGoForward: Binding<Bool>, currentURL: Binding<URL?>) {
            self.canGoBackBinding = canGoBack
            self.canGoForwardBinding = canGoForward
            self.currentURLBinding = currentURL
            super.init()
        }

        func setupSubscriptions(for webView: WKWebView) {
            // Observe canGoBack
            webView.publisher(for: \.canGoBack)
                .receive(on: DispatchQueue.main)
                .sink { [weak self] canGoBack in
                    self?.canGoBackBinding.wrappedValue = canGoBack
                }
                .store(in: &cancellables)

            // Observe canGoForward
            webView.publisher(for: \.canGoForward)
                .receive(on: DispatchQueue.main)
                .sink { [weak self] canGoForward in
                    self?.canGoForwardBinding.wrappedValue = canGoForward
                }
                .store(in: &cancellables)

            // Observe URL changes
            webView.publisher(for: \.url)
                .receive(on: DispatchQueue.main)
                .sink { [weak self] url in
                    self?.currentURLBinding.wrappedValue = url
                }
                .store(in: &cancellables)
        }

        @objc func handleRefresh() {
            guard let webView = refreshControl?.superview?.superview as? WKWebView else {
                refreshControl?.endRefreshing()
                return
            }
            webView.reload()
        }

        func cleanup() {
            cancellables.removeAll()
            refreshControl?.removeFromSuperview()
            refreshControl = nil
        }

        // MARK: - WKNavigationDelegate
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            refreshControl?.endRefreshing()
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            refreshControl?.endRefreshing()
        }
    }
}
