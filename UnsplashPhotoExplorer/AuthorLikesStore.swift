//
//  AuthorLikesInMemoryStore.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

protocol AuthorLikesLoader {
    func isAuthorLiked(authorID: String) -> Bool
    func getLikedAuthors() -> [String]
}

protocol AuthorLikesSaver {
    func setAuthorLiked(_ liked: Bool, authorID: String)
}

final class AuthorLikesInMemoryStore: AuthorLikesLoader, AuthorLikesSaver {
    private var likedAuthors: Set<String> = []

    func isAuthorLiked(authorID: String) -> Bool {
        likedAuthors.contains(authorID)
    }

    func getLikedAuthors() -> [String] {
        Array(likedAuthors)
    }

    func setAuthorLiked(_ liked: Bool, authorID: String) {
        if liked {
            likedAuthors.insert(authorID)
        } else {
            likedAuthors.remove(authorID)
        }
    }
}
