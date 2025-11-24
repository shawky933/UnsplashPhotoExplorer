//
//  AuthorLikesInMemoryStore.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

protocol AuthorLikesLoader {
    func isAuthorLiked(userName: String) -> Bool
    func getLikedAuthors() -> [String]
}

protocol AuthorLikesSaver {
    func setAuthorLiked(_ liked: Bool, userName: String)
}

final class AuthorLikesInMemoryStore: AuthorLikesLoader, AuthorLikesSaver {
    private var likedAuthors: Set<String> = []

    func isAuthorLiked(userName: String) -> Bool {
        likedAuthors.contains(userName)
    }

    func getLikedAuthors() -> [String] {
        Array(likedAuthors)
    }

    func setAuthorLiked(_ liked: Bool, userName: String) {
        if liked {
            likedAuthors.insert(userName)
        } else {
            likedAuthors.remove(userName)
        }
    }
}
