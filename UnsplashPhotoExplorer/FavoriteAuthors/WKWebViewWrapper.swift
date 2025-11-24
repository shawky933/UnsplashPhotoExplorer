//
//  WKWebViewWrapper.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct WKWebViewWrapper: View {
    let url: URL
    @State private var canGoBack = false
    @State private var canGoForward = false
    @State private var currentURL: URL?
    @State private var navigationAction: WebViewNavigationAction?

    var body: some View {
        WebViewRepresentable(
            url: url,
            navigationAction: navigationAction,
            canGoBack: $canGoBack,
            canGoForward: $canGoForward,
            currentURL: $currentURL
        )
        .toolbar {
            ToolbarItemGroup {
                Button {
                    navigationAction = .goBack
                } label: {
                    Image(systemName: "chevron.left")
                }
                .disabled(!canGoBack)

                Button {
                    navigationAction = .goForward
                } label: {
                    Image(systemName: "chevron.right")
                }
                .disabled(!canGoForward)

                Spacer()

                if let currentURL {
                    ShareLink(item: currentURL) {
                        Image(systemName: "square.and.arrow.up")
                    }
                }
            }
        }
    }
}
