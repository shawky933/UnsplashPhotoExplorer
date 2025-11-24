//
//  SearchViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation
import Combine

@Observable
class SearchViewModel {
    var query: String = ""
    var state: State = .initial
    var loadMoreState: LoadMoreState = .loading
    var searchResults: [SearchPhoto] = []

    private let loader: SearchLoader
    private var currentQuery = ""
    private var currentPage = 1

    init(loader: SearchLoader) {
        self.loader = loader
    }

    func searchPhotos() async {
        do {
            state = .loading
            currentQuery = query
            currentPage = 1
            searchResults = try await loader.loadResults(for: query, page: 1)
            guard !searchResults.isEmpty else {
                state = .empty
                return
            }

            state = .results
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func loadMore() async {
        do {
            currentPage += 1
            loadMoreState = .loading
            let moreResults = try await loader.loadResults(for: currentQuery, page: currentPage)
            searchResults.append(contentsOf: moreResults)
            loadMoreState = moreResults.count < 10 ? .done : .loading
        } catch {
            loadMoreState = .error(error.localizedDescription)
        }
    }

    enum State {
        case initial
        case loading
        case results
        case empty
        case error(String)
    }

    enum LoadMoreState {
        case loading
        case done
        case error(String)
    }
}
