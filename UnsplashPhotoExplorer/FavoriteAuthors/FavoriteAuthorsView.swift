//
//  FavoriteAuthorsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI
import WebKit

struct FavoriteAuthorsView: View {

    @Environment(FavoriteAuthorsViewModel.self) private var viewModel
    @State private var selectedAuthor: String?

    var body: some View {
        NavigationSplitView {
            List(viewModel.likedAuthors, id: \.userName, selection: $selectedAuthor) { author in
                Text(author.name)
            }
            .navigationTitle("Liked Authors")
        } detail: {
            if #available(iOS 26.0, *), let selectedAuthor {
                WebView(url: URL(string: "https://unsplash.com/@\(selectedAuthor)")!)
            }
        }
        .onAppear {
            viewModel.loadLikedAuthors()
        }
    }
}

#Preview {
    FavoriteAuthorsView()
}
