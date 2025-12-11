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
        _ = makeSUT(authorLikesLoader: loader)

        #expect(loader.getLikedAuthorsCalled == false)
    }

    @Test func isFavoriteAuthorsTabVisible_returnsFalseWhenNoLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        loader.authorsToReturn = []
        let sut = makeSUT(authorLikesLoader: loader)

        #expect(sut.isFavoriteAuthorsTabVisible == false)
    }

    @Test func isFavoriteAuthorsTabVisible_returnsTrueWhenThereAreLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        loader.authorsToReturn = [
            Author(userName: "user1", name: "Author 1")
        ]
        let sut = makeSUT(authorLikesLoader: loader)

        #expect(sut.isFavoriteAuthorsTabVisible == true)
    }

    @Test func isFavoriteAuthorsTabVisible_returnsTrueWhenMultipleLikedAuthors() {
        let loader = AuthorLikesLoaderSpy()
        loader.authorsToReturn = [
            Author(userName: "user1", name: "Author 1"),
            Author(userName: "user2", name: "Author 2"),
            Author(userName: "user3", name: "Author 3")
        ]
        let sut = makeSUT(authorLikesLoader: loader)

        #expect(sut.isFavoriteAuthorsTabVisible == true)
    }

    // MARK: - Helpers
    private func makeSUT(authorLikesLoader: AuthorLikesLoader) -> UnsplashTabViewModel {
        let favoriteAuthorsViewModel = FavoriteAuthorsViewModel(authorLikesLoader: authorLikesLoader)
        let searchViewModel = SearchViewModel(loader: SearchLoaderStub())
        let photoDetailViewModel = PhotoDetailViewModel(
            loader: PhotoDetailLoaderStub(),
            authorLikesLoader: authorLikesLoader,
            authorLikesSaver: AuthorLikesSaverStub()
        )
        let searchWithDetailViewModel = SearchWithDetailsViewModel(
            searchViewModel: searchViewModel,
            photoDetailViewModel: photoDetailViewModel
        )
        return UnsplashTabViewModel(
            authorLikesLoader: authorLikesLoader,
            favoriteAuthorsViewModel: favoriteAuthorsViewModel,
            searchWithDetailViewModel: searchWithDetailViewModel
        )
    }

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

    private class SearchLoaderStub: SearchLoader {
        func loadResults(for query: String, page: Int) async throws -> [SearchPhoto] {
            return []
        }
    }

    private class PhotoDetailLoaderStub: PhotoDetailLoader {
        func loadPhotoDetails(id: String) async throws -> PhotoDetail {
            throw NSError(domain: "test", code: 0)
        }
    }

    private class AuthorLikesSaverStub: AuthorLikesSaver {
        func setAuthorLiked(_ liked: Bool, author: Author) {}
    }
}
