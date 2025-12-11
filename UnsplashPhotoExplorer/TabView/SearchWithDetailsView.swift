//
//  SearchWithDetailsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct SearchWithDetailsView: View {

    @State private var selectedPhotoID: String?
    let searchViewModel: SearchViewModel
    let photoDetailViewModel: PhotoDetailViewModel

    var body: some View {
        NavigationSplitView {
            SearchView(selectedPhotoID: $selectedPhotoID, viewModel: searchViewModel)
        } detail: {
            PhotoDetailView(photoID: $selectedPhotoID, viewModel: photoDetailViewModel)
        }
    }
}
