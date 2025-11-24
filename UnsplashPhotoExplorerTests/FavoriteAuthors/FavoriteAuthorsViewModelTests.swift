//
//  FavoriteAuthorsViewModelTests.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Testing
@testable import UnsplashPhotoExplorer
import Foundation

struct FavoriteAuthorsViewModelTests {

    @Test func init_doesNotCallLoader() {
        let loader = AuthorLikesLoaderSpy()
        let sut = FavoriteAuthorsViewModel(authorLikesLoader: loader)

        #expect(sut.likedAuthors.isEmpty)
        #expect(loader.getLikedAuthorsCalled == false)
    }

    @Test func init_startsWithEmptyLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        let sut = FavoriteAuthorsViewModel(authorLikesLoader: loader)

        #expect(sut.likedAuthors.isEmpty)
    }

    @Test func loadLikedAuthors_callsLoaderGetLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        let sut = FavoriteAuthorsViewModel(authorLikesLoader: loader)

        sut.loadLikedAuthors()

        #expect(loader.getLikedAuthorsCalled == true)
    }

    @MainActor @Test func loadLikedAuthors_updatesLikedAuthorsWithLoadedResults() {
        let loader = AuthorLikesLoaderSpy()
        let expectedAuthors = [
            Author(userName: "user1", name: "Author 1"),
            Author(userName: "user2", name: "Author 2")
        ]
        loader.authorsToReturn = expectedAuthors
        let sut = FavoriteAuthorsViewModel(authorLikesLoader: loader)

        sut.loadLikedAuthors()

        #expect(sut.likedAuthors == expectedAuthors)
    }

    @Test func loadLikedAuthors_updatesLikedAuthorsWithEmptyArrayWhenNoResults() {
        let loader = AuthorLikesLoaderSpy()
        loader.authorsToReturn = []
        let sut = FavoriteAuthorsViewModel(authorLikesLoader: loader)

        sut.loadLikedAuthors()

        #expect(sut.likedAuthors.isEmpty)
    }

    @MainActor @Test func loadLikedAuthors_replacesExistingLikedAuthorsWithNewResults() {
        let loader = AuthorLikesLoaderSpy()
        let initialAuthors = [
            Author(userName: "user1", name: "Author 1")
        ]
        let newAuthors = [
            Author(userName: "user2", name: "Author 2"),
            Author(userName: "user3", name: "Author 3")
        ]
        loader.authorsToReturn = initialAuthors
        let sut = FavoriteAuthorsViewModel(authorLikesLoader: loader)

        sut.loadLikedAuthors()
        #expect(sut.likedAuthors == initialAuthors)

        loader.authorsToReturn = newAuthors
        sut.loadLikedAuthors()

        #expect(sut.likedAuthors == newAuthors)
    }

    // MARK: - Helpers
    private class AuthorLikesLoaderSpy: AuthorLikesLoader {
        var getLikedAuthorsCalled = false
        var authorsToReturn: [Author] = []

        func isAuthorLiked(userName: String) -> Bool {
            return false
        }

        func getLikedAuthors() -> [Author] {
            getLikedAuthorsCalled = true
            return authorsToReturn
        }
    }
}
