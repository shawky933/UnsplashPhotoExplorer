//
//  SearchViewModelTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Testing
@testable import UnsplashPhotoExplorer

struct SearchViewModelTests {

    @Test func init_doesNotCallLoader() async throws {
        let loader = SearchLoaderSpy()
        _ = await SearchViewModel(loader: loader)

        #expect(loader.receivedQueries.isEmpty)
    }

    private class SearchLoaderSpy: SearchLoader {
        var receivedQueries: [String] = []

        func loadResults(for query: String) async throws -> [UnsplashPhotoExplorer.SearchPhoto] {
            receivedQueries.append(query)
            return []
        }
    }
}
