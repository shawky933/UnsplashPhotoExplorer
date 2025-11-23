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
        _ = SearchViewModel(loader: loader)

        #expect(loader.receivedQueries.isEmpty)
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

    // MARK: - Helpers
    private class SearchLoaderSpy: SearchLoader {
        var receivedQueries: [String] = []
        var errorToThrow: Error?

        func loadResults(for query: String) async throws -> [UnsplashPhotoExplorer.SearchPhoto] {
            if let error = errorToThrow {
                throw error
            }
            receivedQueries.append(query)
            return []
        }
    }
}
