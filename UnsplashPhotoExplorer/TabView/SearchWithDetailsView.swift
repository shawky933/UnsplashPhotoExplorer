//
//  SearchWithDetailsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct SearchWithDetailsView: View {

    @State var viewModel: SearchWithDetailsViewModel

    var body: some View {
        NavigationSplitView {
            SearchView(selectedPhotoID: $viewModel.selectedPhotoID, viewModel: viewModel.searchViewModel)
        } detail: {
            PhotoDetailView(photoID: $viewModel.selectedPhotoID, viewModel: viewModel.photoDetailViewModel)
        }
    }
}
