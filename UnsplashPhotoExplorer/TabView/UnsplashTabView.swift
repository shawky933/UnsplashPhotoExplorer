//
//  UnsplashTabView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct UnsplashTabView: View {

    @Environment(UnsplashTabViewModel.self) private var viewModel

    var body: some View {
        TabView {
            Tab("Search", systemImage: "magnifyingglass") {
                SearchWithDetailsView(
                    searchViewModel: viewModel.searchViewModel,
                    photoDetailViewModel: viewModel.photoDetailViewModel
                )
                .toolbarVisibility(viewModel.isFavoriteAuthorsTabVisible ? .visible : .hidden, for: .tabBar)
            }

            if viewModel.isFavoriteAuthorsTabVisible {
                Tab("Liked Authors", systemImage: "heart.fill") {
                    FavoriteAuthorsView(viewModel: viewModel.favoriteAuthorsViewModel)
                }
            }
        }
    }
}
