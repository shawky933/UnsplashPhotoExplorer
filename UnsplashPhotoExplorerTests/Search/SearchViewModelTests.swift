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

    @MainActor @Test func loadMore_incrementsPageAndCallsLoaderWithCorrectPage() async {
        let loader = SearchLoaderSpy()
        loader.resultsToLoad = [
            SearchPhoto(id: "1", url: URL(string: "https://example.com/1")!, description: "Photo 1", authorName: "Author 1")
        ]
        let sut = SearchViewModel(loader: loader)
        sut.query = "Nature"

        await sut.searchPhotos()
        await sut.loadMore()

        #expect(loader.receivedPages == [1, 2])
    }

    @MainActor @Test func loadMore_appendsResultsToExistingSearchResults() async {
        let loader = SearchLoaderSpy()
        let firstPageResults = [
            SearchPhoto(id: "1", url: URL(string: "https://example.com/1")!, description: "Photo 1", authorName: "Author 1")
        ]
        let secondPageResults = [
            SearchPhoto(id: "2", url: URL(string: "https://example.com/2")!, description: "Photo 2", authorName: "Author 2")
        ]
        loader.resultsToLoad = firstPageResults
        let sut = SearchViewModel(loader: loader)
        sut.query = "Nature"

        await sut.searchPhotos()
        loader.resultsToLoad = secondPageResults
        await sut.loadMore()

        #expect(sut.searchResults == firstPageResults + secondPageResults)
    }

    @MainActor @Test func loadMore_setsLoadMoreStateToDoneWhenResultsLessThan10() async {
        let loader = SearchLoaderSpy()
        loader.resultsToLoad = [
            SearchPhoto(id: "1", url: URL(string: "https://example.com/1")!, description: "Photo 1", authorName: "Author 1")
        ]
        let sut = SearchViewModel(loader: loader)
        sut.query = "Nature"

        await sut.searchPhotos()
        loader.resultsToLoad = Array(1...5).map {
            SearchPhoto(id: "\($0)", url: URL(string: "https://example.com/\($0)")!, description: "Photo \($0)", authorName: "Author")
        }
        await sut.loadMore()

        let isDone = if case .done = sut.loadMoreState { true } else { false }
        #expect(isDone, "Expected loadMoreState to be done")
    }

    @MainActor @Test func loadMore_keepsLoadMoreStateAsLoadingWhenResults10OrMore() async {
        let loader = SearchLoaderSpy()
        loader.resultsToLoad = [
            SearchPhoto(id: "1", url: URL(string: "https://example.com/1")!, description: "Photo 1", authorName: "Author 1")
        ]
        let sut = SearchViewModel(loader: loader)
        sut.query = "Nature"

        await sut.searchPhotos()
        loader.resultsToLoad = Array(1...10).map {
            SearchPhoto(id: "\($0)", url: URL(string: "https://example.com/\($0)")!, description: "Photo \($0)", authorName: "Author")
        }
        await sut.loadMore()

        let isLoading = if case .loading = sut.loadMoreState { true } else { false }
        #expect(isLoading, "Expected loadMoreState to be loading")
    }

    @MainActor @Test func loadMore_usesCurrentQueryNotQueryProperty() async {
        let loader = SearchLoaderSpy()
        loader.resultsToLoad = [
            SearchPhoto(id: "1", url: URL(string: "https://example.com/1")!, description: "Photo 1", authorName: "Author 1")
        ]
        let sut = SearchViewModel(loader: loader)
        sut.query = "Nature"

        await sut.searchPhotos()
        sut.query = "Different Query"
        await sut.loadMore()

        #expect(loader.receivedQueries == ["Nature", "Nature"])
    }

    // MARK: - Helpers
    private class SearchLoaderSpy: SearchLoader {
        var receivedQueries: [String] = []
        var receivedPages: [Int] = []
        var errorToThrow: Error?
        var resultsToLoad: [UnsplashPhotoExplorer.SearchPhoto] = []

        func loadResults(for query: String, page: Int) async throws -> [UnsplashPhotoExplorer.SearchPhoto] {
            if let error = errorToThrow {
                throw error
            }
            receivedQueries.append(query)
            receivedPages.append(page)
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
