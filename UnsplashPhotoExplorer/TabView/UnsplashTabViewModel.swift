//
//  UnsplashTabViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

@Observable
final class UnsplashTabViewModel {
    private let authorLikesLoader: AuthorLikesLoader
    let favoriteAuthorsViewModel: FavoriteAuthorsViewModel
    let searchWithDetailViewModel: SearchWithDetailsViewModel

    var isFavoriteAuthorsTabVisible: Bool {
        !authorLikesLoader.getLikedAuthors().isEmpty
    }

    init(
        authorLikesLoader: AuthorLikesLoader,
        favoriteAuthorsViewModel: FavoriteAuthorsViewModel,
        searchWithDetailViewModel: SearchWithDetailsViewModel
    ) {
        self.authorLikesLoader = authorLikesLoader
        self.favoriteAuthorsViewModel = favoriteAuthorsViewModel
        self.searchWithDetailViewModel = searchWithDetailViewModel
    }
}
