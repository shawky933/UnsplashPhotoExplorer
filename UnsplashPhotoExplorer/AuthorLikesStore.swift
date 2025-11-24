//
//  AuthorLikesInMemoryStore.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

protocol AuthorLikesLoader {
    func isAuthorLiked(userName: String) -> Bool
    func getLikedAuthors() -> [Author]
}

protocol AuthorLikesSaver {
    func setAuthorLiked(_ liked: Bool, author: Author)
}

final class AuthorLikesInMemoryStore: AuthorLikesLoader, AuthorLikesSaver {
    private var likedAuthors: Set<Author> = []

    func isAuthorLiked(userName: String) -> Bool {
        likedAuthors.contains { $0.userName == userName }
    }

    func getLikedAuthors() -> [Author] {
        Array(likedAuthors)
    }

    func setAuthorLiked(_ liked: Bool, author: Author) {
        if liked {
            likedAuthors.insert(author)
        } else {
            likedAuthors.remove(author)
        }
    }
}
