//
//  UnsplashPhotoExplorerApp.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import AppIntents
import SwiftUI

@main
struct UnsplashPhotoExplorerApp: App {

    private let client: URLSessionHTTPClient = {
        guard let apiKey = Bundle.main.object(forInfoDictionaryKey: "UnsplashAPIKey") as? String,
              !apiKey.isEmpty else {
            fatalError("Missing UnsplashAPIKey — see README.md for setup instructions")
        }
        return URLSessionHTTPClient(apiKey: apiKey)
    }()
    private let authorLikesInMemoryStore = AuthorLikesInMemoryStore()
    @State var searchViewModel: SearchViewModel

    init() {
        let searchViewModel = SearchViewModel(loader: RemoteSearchLoader(url: URLBuilder.search(_:_:), client: client))
        AppDependencyManager.shared.add(dependency: searchViewModel)
        self.searchViewModel = searchViewModel
    }

    var body: some Scene {
        WindowGroup {
            UnsplashTabView(
                viewModel: UnsplashTabViewModel(
                    authorLikesLoader: authorLikesInMemoryStore,
                    favoriteAuthorsViewModel: FavoriteAuthorsViewModel(authorLikesLoader: authorLikesInMemoryStore),
                    searchWithDetailViewModel: SearchWithDetailsViewModel(
                        searchViewModel: searchViewModel,
                        photoDetailViewModel: PhotoDetailViewModel(
                            loader: RemotePhotoDetailLoader(url: URLBuilder.photo(_:), client: client),
                            authorLikesLoader: authorLikesInMemoryStore,
                            authorLikesSaver: authorLikesInMemoryStore
                        )
                    )
                )
            )
        }
    }
}
