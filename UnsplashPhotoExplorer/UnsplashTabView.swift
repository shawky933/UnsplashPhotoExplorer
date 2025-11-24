//
//  UnsplashTabView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct UnsplashTabView: View {

    private let client: HTTPClient = URLSessionHTTPClient()
    private var authorLikesStore = AuthorLikesInMemoryStore()

    var body: some View {
        TabView {
            Tab("Search", systemImage: "magnifyingglass") {
                SearchWithDetailsView(
                    searchViewModel: SearchViewModel(
                        loader: RemoteSearchLoader(url: URLBuilder.search(_:_:), client: client)
                    ),
                    photoDetailViewModel: PhotoDetailViewModel(
                        loader: RemotePhotoDetailLoader(url: URLBuilder.photo(_:), client: client),
                        authorLikesLoader: authorLikesStore,
                        authorLikesSaver: authorLikesStore
                    )
                )
            }

            if !authorLikesStore.getLikedAuthors().isEmpty {
                Tab("Liked Authors", systemImage: "heart.fill") {
                    FavoriteAuthorsView(
                        viewModel: FavoriteAuthorsViewModel(
                            authorLikesLoader: authorLikesStore
                        )
                    )
                }
            }
        }
    }
}
