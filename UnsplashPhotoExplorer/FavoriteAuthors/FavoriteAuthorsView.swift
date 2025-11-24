//
//  FavoriteAuthorsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct FavoriteAuthorsView: View {

    @Environment(FavoriteAuthorsViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List(viewModel.likedAuthors, id: \.userName) { author in
                Text(author.name)
            }
            .navigationTitle("Liked Authors")
        }
        .onAppear {
            viewModel.loadLikedAuthors()
        }
    }
}

#Preview {
    FavoriteAuthorsView()
}
