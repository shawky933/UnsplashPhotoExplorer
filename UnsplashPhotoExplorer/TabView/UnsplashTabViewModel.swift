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
    let searchViewModel: SearchViewModel
    let photoDetailViewModel: PhotoDetailViewModel

    var isFavoriteAuthorsTabVisible: Bool {
        !authorLikesLoader.getLikedAuthors().isEmpty
    }

    init(
        authorLikesLoader: AuthorLikesLoader,
        favoriteAuthorsViewModel: FavoriteAuthorsViewModel,
        searchViewModel: SearchViewModel,
        photoDetailViewModel: PhotoDetailViewModel
    ) {
        self.authorLikesLoader = authorLikesLoader
        self.favoriteAuthorsViewModel = favoriteAuthorsViewModel
        self.searchViewModel = searchViewModel
        self.photoDetailViewModel = photoDetailViewModel
    }
}
