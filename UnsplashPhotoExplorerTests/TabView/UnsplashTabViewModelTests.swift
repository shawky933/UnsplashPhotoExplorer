//
//  UnsplashTabViewModelTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Testing
@testable import UnsplashPhotoExplorer
import Foundation

struct UnsplashTabViewModelTests {

    @Test func init_doesNotCallLoader() {
        let loader = AuthorLikesLoaderSpy()
        _ = UnsplashTabViewModel(authorLikesLoader: loader)

        #expect(loader.getLikedAuthorsCalled == false)
    }

    @Test func isFavoriteAuthorsTabVisible_returnsFalseWhenNoLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        loader.authorsToReturn = []
        let sut = UnsplashTabViewModel(authorLikesLoader: loader)

        #expect(sut.isFavoriteAuthorsTabVisible == false)
    }

    @Test func isFavoriteAuthorsTabVisible_returnsTrueWhenThereAreLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        loader.authorsToReturn = [
            Author(userName: "user1", name: "Author 1")
        ]
        let sut = UnsplashTabViewModel(authorLikesLoader: loader)

        #expect(sut.isFavoriteAuthorsTabVisible == true)
    }

    @Test func isFavoriteAuthorsTabVisible_returnsTrueWhenMultipleLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        loader.authorsToReturn = [
            Author(userName: "user1", name: "Author 1"),
            Author(userName: "user2", name: "Author 2"),
            Author(userName: "user3", name: "Author 3")
        ]
        let sut = UnsplashTabViewModel(authorLikesLoader: loader)

        #expect(sut.isFavoriteAuthorsTabVisible == true)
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
