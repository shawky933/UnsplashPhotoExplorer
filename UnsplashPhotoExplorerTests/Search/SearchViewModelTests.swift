//
//  SearchViewModelTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Testing
@testable import UnsplashPhotoExplorer
import Foundation

struct SearchViewModelTests {

    @Test func init_doesNotCallLoader() {
        let loader = SearchLoaderSpy()
        let sut = SearchViewModel(loader: loader)

        let isInitial = if case .initial = sut.state { true } else { false }
        #expect(isInitial)
        #expect(loader.receivedQueries.isEmpty)
    }

    @MainActor @Test func searchPhotos_callsLoaderWithRightQuery() async {
        let loader = SearchLoaderSpy()
        let sut = SearchViewModel(loader: loader)
        sut.query = "Nature"

        await sut.searchPhotos()

        #expect(loader.receivedQueries == ["Nature"])
    }

    @Test func searchPhotos_stateChangeToErrorOnLoaderError() async {
        let loader = SearchLoaderSpy()
        loader.errorToThrow = NSError(domain: "Test", code: 0)
        let sut = await SearchViewModel(loader: loader)

        await sut.searchPhotos()

        var isError = false
        if case let .error(message) = await sut.state {
            isError = true
            #expect(message == "The operation couldn’t be completed. (Test error 0.)")
        }
        #expect(isError, "Expected state to be error")
    }

    @Test func searchPhotos_stateChangesToEmptyOnEmptyResult() async {
        let loader = SearchLoaderSpy()
        loader.resultsToLoad = []
        let sut = await SearchViewModel(loader: loader)

        await sut.searchPhotos()

        let isEmpty = if case .empty = await sut.state { true } else { false }
        #expect(isEmpty, "Expected state to be empty")
    }

    @MainActor @Test func searchPhotos_stateChangesToResultsOnNonEmptyResult() async {
        let loader = SearchLoaderSpy()
        let expectedResults = [
            UnsplashPhotoExplorer.SearchPhoto(id: "1", url: URL(string: "https://example.com/1")!, description: "A photo", authorName: "Author 1")
        ]
        loader.resultsToLoad = expectedResults
        let sut = SearchViewModel(loader: loader)

        await sut.searchPhotos()

        let isResults = if case .results = sut.state { true } else { false }
        #expect(isResults, "Expected state to be results")
        #expect(sut.searchResults == expectedResults)
    }

    // MARK: - Helpers
    private class SearchLoaderSpy: SearchLoader {
        var receivedQueries: [String] = []
        var errorToThrow: Error?
        var resultsToLoad: [UnsplashPhotoExplorer.SearchPhoto] = []

        func loadResults(for query: String, page: Int) async throws -> [UnsplashPhotoExplorer.SearchPhoto] {
            if let error = errorToThrow {
                throw error
            }
            receivedQueries.append(query)
            return resultsToLoad
        }
    }
}

extension SearchPhoto: @retroactive Equatable {
    public static func == (lhs: SearchPhoto, rhs: SearchPhoto) -> Bool {
        return lhs.id == rhs.id &&
               lhs.url == rhs.url &&
               lhs.description == rhs.description &&
               lhs.authorName == rhs.authorName
    }
}
