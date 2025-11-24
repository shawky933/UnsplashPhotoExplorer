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
    var searchResults: [SearchPhoto] = []

    private let loader: SearchLoader

    init(loader: SearchLoader) {
        self.loader = loader
    }

    func searchPhotos() async {
        do {
            state = .loading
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

    enum State {
        case initial
        case loading
        case results
        case empty
        case error(String)
    }
}
