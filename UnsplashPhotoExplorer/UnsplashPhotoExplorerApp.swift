//
//  UnsplashPhotoExplorerApp.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

@main
struct UnsplashPhotoExplorerApp: App {

    private let client = URLSessionHTTPClient()
    private let authorLikesInMemoryStore = AuthorLikesInMemoryStore()

    @State private var searchViewModel: SearchViewModel
    @State private var photoDetailViewModel: PhotoDetailViewModel
    @State private var tabViewModel: UnsplashTabViewModel

    init() {
        searchViewModel = SearchViewModel(loader: RemoteSearchLoader(url: URLBuilder.search(_:_:), client: client))
        photoDetailViewModel = PhotoDetailViewModel(
            loader: RemotePhotoDetailLoader(url: URLBuilder.photo(_:), client: client),
            authorLikesLoader: authorLikesInMemoryStore,
            authorLikesSaver: authorLikesInMemoryStore
        )
        tabViewModel = UnsplashTabViewModel(
            authorLikesLoader: authorLikesInMemoryStore,
            favoriteAuthorsViewModel: FavoriteAuthorsViewModel(authorLikesLoader: authorLikesInMemoryStore)
        )
    }

    var body: some Scene {
        WindowGroup {
            UnsplashTabView()
                .environment(searchViewModel)
                .environment(photoDetailViewModel)
                .environment(tabViewModel)
        }
    }
}
