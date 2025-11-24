//
//  FavoriteAuthorsViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

@Observable
final class FavoriteAuthorsViewModel {
    private let authorLikesLoader: AuthorLikesLoader

    var likedAuthors = [Author]()

    init(authorLikesLoader: AuthorLikesLoader) {
        self.authorLikesLoader = authorLikesLoader
    }

    func loadLikedAuthors() {
        let userNames = authorLikesLoader.getLikedAuthors()
        // Fetch authors' info
    }

}
