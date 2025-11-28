//
//  PhotoDetailViewModelTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Testing
@testable import UnsplashPhotoExplorer
import Foundation

struct PhotoDetailViewModelTests {

    @MainActor @Test func init_doesNotCallLoaders() {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        let isInitial = if case .initial = sut.state { true } else { false }
        #expect(isInitial)
        #expect(loader.receivedIDs.isEmpty)
        #expect(likesLoader.receivedUserNames.isEmpty)
    }

    @MainActor @Test func loadPhotoDetails_withNilID_setsStateToError() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        await sut.loadPhotoDetails(id: nil)

        var isError = false
        if case let .error(message) = sut.state {
            isError = true
            #expect(message == "No ID passed")
        }
        #expect(isError, "Expected state to be error")
        #expect(loader.receivedIDs.isEmpty)
    }

    @MainActor @Test func loadPhotoDetails_callsLoaderWithCorrectID() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A beautiful photo",
            userName: "john_doe",
            authorName: "John Doe"
        )
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        await sut.loadPhotoDetails(id: "photo123")

        #expect(loader.receivedIDs == ["photo123"])
    }

    @MainActor @Test func loadPhotoDetails_updatesPropertiesOnSuccess() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        let expectedURL = URL(string: "https://example.com/photo.jpg")!
        let expectedThumbURL = URL(string: "https://example.com/thumb.jpg")!
        let expectedDescription = "A beautiful photo"
        let expectedUserName = "john_doe"
        let expectedAuthorName = "John Doe"
        loader.photoDetailToLoad = PhotoDetail(
            url: expectedURL,
            thumbUrl: expectedThumbURL,
            description: expectedDescription,
            userName: expectedUserName,
            authorName: expectedAuthorName
        )
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        await sut.loadPhotoDetails(id: "photo123")

        #expect(sut.url == expectedURL)
        #expect(sut.description == expectedDescription)
        #expect(sut.authorName == expectedAuthorName)
    }

    @MainActor @Test func loadPhotoDetails_setsStateToLoadedOnSuccess() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A photo",
            userName: "user",
            authorName: "User"
        )
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        await sut.loadPhotoDetails(id: "photo123")

        let isLoaded = if case .loaded = sut.state { true } else { false }
        #expect(isLoaded, "Expected state to be loaded")
    }

    @MainActor @Test func loadPhotoDetails_setsStateToErrorOnLoaderError() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.errorToThrow = NSError(domain: "Test", code: 0)
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        await sut.loadPhotoDetails(id: "photo123")

        var isError = false
        if case .error = sut.state {
            isError = true
        }
        #expect(isError, "Expected state to be error")
    }

    @MainActor @Test func loadPhotoDetails_checksIfAuthorIsLiked() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A photo",
            userName: "john_doe",
            authorName: "John Doe"
        )
        likesLoader.isLiked = true
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        await sut.loadPhotoDetails(id: "photo123")

        #expect(likesLoader.receivedUserNames == ["john_doe"])
        #expect(sut.isFavorite == true)
    }

    @MainActor @Test func loadPhotoDetails_setsFavoriteToFalseWhenAuthorNotLiked() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A photo",
            userName: "john_doe",
            authorName: "John Doe"
        )
        likesLoader.isLiked = false
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)

        await sut.loadPhotoDetails(id: "photo123")

        #expect(sut.isFavorite == false)
    }

    @MainActor @Test func toggleFavorite_togglesIsFavoriteFromFalseToTrue() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A photo",
            userName: "john_doe",
            authorName: "John Doe"
        )
        likesLoader.isLiked = false
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)
        await sut.loadPhotoDetails(id: "photo123")

        sut.toggleFavorite()

        #expect(sut.isFavorite == true)
    }

    @MainActor @Test func toggleFavorite_togglesIsFavoriteFromTrueToFalse() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A photo",
            userName: "john_doe",
            authorName: "John Doe"
        )
        likesLoader.isLiked = true
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)
        await sut.loadPhotoDetails(id: "photo123")

        sut.toggleFavorite()

        #expect(sut.isFavorite == false)
    }

    @MainActor @Test func toggleFavorite_savesLikedStatusWithCorrectAuthor() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A photo",
            userName: "john_doe",
            authorName: "John Doe"
        )
        likesLoader.isLiked = false
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)
        await sut.loadPhotoDetails(id: "photo123")

        sut.toggleFavorite()

        #expect(likesSaver.receivedLikedStates == [true])
        #expect(likesSaver.receivedAuthors.count == 1)
        #expect(likesSaver.receivedAuthors.first?.userName == "john_doe")
        #expect(likesSaver.receivedAuthors.first?.name == "John Doe")
    }

    @MainActor @Test func toggleFavorite_savesUnlikedStatusWhenTogglingFromLiked() async {
        let loader = PhotoDetailLoaderSpy()
        let likesLoader = AuthorLikesLoaderSpy()
        let likesSaver = AuthorLikesSaverSpy()
        loader.photoDetailToLoad = PhotoDetail(
            url: URL(string: "https://example.com/photo.jpg")!,
            thumbUrl: URL(string: "https://example.com/thumb.jpg")!,
            description: "A photo",
            userName: "john_doe",
            authorName: "John Doe"
        )
        likesLoader.isLiked = true
        let sut = PhotoDetailViewModel(loader: loader, authorLikesLoader: likesLoader, authorLikesSaver: likesSaver)
        await sut.loadPhotoDetails(id: "photo123")

        sut.toggleFavorite()

        #expect(likesSaver.receivedLikedStates == [false])
    }

    // MARK: - Helpers
    private class PhotoDetailLoaderSpy: PhotoDetailLoader {
        var receivedIDs: [String] = []
        var errorToThrow: Error?
        var photoDetailToLoad: PhotoDetail?

        func loadPhotoDetails(id: String) async throws -> PhotoDetail {
            if let error = errorToThrow {
                throw error
            }
            receivedIDs.append(id)
            return photoDetailToLoad!
        }
    }

    private class AuthorLikesLoaderSpy: AuthorLikesLoader {
        var receivedUserNames: [String] = []
        var isLiked: Bool = false

        func isAuthorLiked(userName: String) -> Bool {
            receivedUserNames.append(userName)
            return isLiked
        }

        func getLikedAuthors() -> [Author] {
            []
        }
    }

    private class AuthorLikesSaverSpy: AuthorLikesSaver {
        var receivedLikedStates: [Bool] = []
        var receivedAuthors: [Author] = []

        func setAuthorLiked(_ liked: Bool, author: Author) {
            receivedLikedStates.append(liked)
            receivedAuthors.append(author)
        }
    }
}

