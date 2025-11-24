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

    var isFavoriteAuthorsTabVisible: Bool {
        !authorLikesLoader.getLikedAuthors().isEmpty
    }

    init(authorLikesLoader: AuthorLikesLoader) {
        self.authorLikesLoader = authorLikesLoader
    }
}
