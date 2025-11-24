//
//  SearchWithDetailsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct SearchWithDetailsView: View {

    let searchViewModel: SearchViewModel
    let photoDetailViewModel: PhotoDetailViewModel
    @State private var selectedPhotoID: String?

    var body: some View {
        NavigationSplitView {
            SearchView(selectedPhotoID: $selectedPhotoID, viewModel: searchViewModel)
        } detail: {
            PhotoDetailView(photoID: $selectedPhotoID, viewModel: photoDetailViewModel)
        }
    }
}
