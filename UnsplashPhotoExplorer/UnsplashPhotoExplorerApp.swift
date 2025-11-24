//
//  UnsplashPhotoExplorerApp.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

@main
struct UnsplashPhotoExplorerApp: App {

    private let client: HTTPClient = URLSessionHTTPClient()
    private let authorLikesStore = AuthorLikesInMemoryStore()

    var body: some Scene {
        WindowGroup {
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
