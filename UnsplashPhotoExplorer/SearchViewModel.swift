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
    @Published var query: String = ""
    @Published private(set) var searchResults: [SearchPhoto] = []
}

struct SearchPhoto {
    let id: String
    let url: String
}
