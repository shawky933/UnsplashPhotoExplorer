//
//  SearchWithDetailsViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 11.12.25.
//

import Observation

@Observable
final class SearchWithDetailsViewModel {
    var selectedPhotoID: String?

    let searchViewModel: SearchViewModel
    let photoDetailViewModel: PhotoDetailViewModel

    init(searchViewModel: SearchViewModel, photoDetailViewModel: PhotoDetailViewModel) {
        self.searchViewModel = searchViewModel
        self.photoDetailViewModel = photoDetailViewModel
    }
}
