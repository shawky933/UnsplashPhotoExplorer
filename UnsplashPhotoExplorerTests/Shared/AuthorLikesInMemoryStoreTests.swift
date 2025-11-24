//
//  AuthorLikesInMemoryStoreTests.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Testing
@testable import UnsplashPhotoExplorer
import Foundation

struct AuthorLikesInMemoryStoreTests {

    @Test func init_startsWithEmptyLikedAuthors() {
        let sut = makeSUT()

        #expect(sut.getLikedAuthors().isEmpty)
    }

    @Test func isAuthorLiked_returnsFalseForUnlikedAuthor() {
        let sut = makeSUT()
        let author = makeAuthor(userName: "user1", name: "Author 1")

        let result = sut.isAuthorLiked(userName: author.userName)

        #expect(result == false)
    }

    @Test func isAuthorLiked_returnsTrueForLikedAuthor() {
        let sut = makeSUT()
        let author = makeAuthor(userName: "user1", name: "Author 1")

        sut.setAuthorLiked(true, author: author)

        #expect(sut.isAuthorLiked(userName: author.userName) == true)
    }

    @Test func getLikedAuthors_returnsEmptyArrayInitially() {
        let sut = makeSUT()

        let authors = sut.getLikedAuthors()

        #expect(authors.isEmpty)
    }

    @Test func getLikedAuthors_returnsAllLikedAuthors() {
        let sut = makeSUT()
        let author1 = makeAuthor(userName: "user1", name: "Author 1")
        let author2 = makeAuthor(userName: "user2", name: "Author 2")

        sut.setAuthorLiked(true, author: author1)
        sut.setAuthorLiked(true, author: author2)

        let authors = sut.getLikedAuthors()
        #expect(authors.count == 2)
        #expect(authors.contains(author1))
        #expect(authors.contains(author2))
    }

    @MainActor @Test func setAuthorLiked_addsAuthorWhenLikedIsTrue() {
        let sut = makeSUT()
        let author = makeAuthor(userName: "user1", name: "Author 1")

        sut.setAuthorLiked(true, author: author)

        #expect(sut.getLikedAuthors() == [author])
        #expect(sut.isAuthorLiked(userName: author.userName) == true)
    }

    @Test func setAuthorLiked_removesAuthorWhenLikedIsFalse() {
        let sut = makeSUT()
        let author = makeAuthor(userName: "user1", name: "Author 1")
        sut.setAuthorLiked(true, author: author)

        sut.setAuthorLiked(false, author: author)

        #expect(sut.getLikedAuthors().isEmpty)
        #expect(sut.isAuthorLiked(userName: author.userName) == false)
    }

    @MainActor @Test func setAuthorLiked_doesNotAddDuplicateWhenAlreadyLiked() {
        let sut = makeSUT()
        let author = makeAuthor(userName: "user1", name: "Author 1")

        sut.setAuthorLiked(true, author: author)
        sut.setAuthorLiked(true, author: author)

        let authors = sut.getLikedAuthors()
        #expect(authors.count == 1)
        #expect(authors == [author])
    }

    @Test func setAuthorLiked_doesNothingWhenRemovingUnlikedAuthor() {
        let sut = makeSUT()
        let author = makeAuthor(userName: "user1", name: "Author 1")

        sut.setAuthorLiked(false, author: author)

        #expect(sut.getLikedAuthors().isEmpty)
        #expect(sut.isAuthorLiked(userName: author.userName) == false)
    }

    @Test func setAuthorLiked_canLikeAndUnlikeMultipleAuthors() {
        let sut = makeSUT()
        let author1 = makeAuthor(userName: "user1", name: "Author 1")
        let author2 = makeAuthor(userName: "user2", name: "Author 2")
        let author3 = makeAuthor(userName: "user3", name: "Author 3")

        sut.setAuthorLiked(true, author: author1)
        sut.setAuthorLiked(true, author: author2)
        sut.setAuthorLiked(true, author: author3)

        #expect(sut.getLikedAuthors().count == 3)

        sut.setAuthorLiked(false, author: author2)

        let remainingAuthors = sut.getLikedAuthors()
        #expect(remainingAuthors.count == 2)
        #expect(remainingAuthors.contains(author1))
        #expect(remainingAuthors.contains(author3))
        #expect(!remainingAuthors.contains(author2))
    }

    @Test func isAuthorLiked_checksUserNameNotFullAuthorObject() {
        let sut = makeSUT()
        let author1 = makeAuthor(userName: "user1", name: "Author 1")
        let author2 = makeAuthor(userName: "user1", name: "Different Name")

        sut.setAuthorLiked(true, author: author1)

        #expect(sut.isAuthorLiked(userName: author2.userName) == true)
    }

    // MARK: - Helpers

    private func makeSUT() -> AuthorLikesInMemoryStore {
        AuthorLikesInMemoryStore()
    }

    private func makeAuthor(userName: String, name: String) -> Author {
        Author(userName: userName, name: name)
    }
}
