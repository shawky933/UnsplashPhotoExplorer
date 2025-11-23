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
    var searchResults: [SearchPhoto] = []

    private let loader: SearchLoader

    init(loader: SearchLoader) {
        self.loader = loader
    }

    func searchPhotos() async {
        do {
            searchResults = try await loader.loadResults(for: query)
        } catch {
            print("ERROR!", error)
        }
    }
}
