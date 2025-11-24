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

    var isFavoriteAuthorsTabVisible = false

    init(authorLikesLoader: AuthorLikesLoader) {
        self.authorLikesLoader = authorLikesLoader
    }

    func loadData() {
        isFavoriteAuthorsTabVisible = !authorLikesLoader.getLikedAuthors().isEmpty
    }
}
