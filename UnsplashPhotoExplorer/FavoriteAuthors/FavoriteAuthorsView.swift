//
//  FavoriteAuthorsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct FavoriteAuthorsView: View {

    @State var viewModel: FavoriteAuthorsViewModel

    var body: some View {
        List(viewModel.likedAuthors, id: \.userName) { author in
            Text(author.name)
        }
        .onAppear {
            viewModel.loadLikedAuthors()
        }
    }
}

#Preview {
    FavoriteAuthorsView(viewModel: FavoriteAuthorsViewModel(authorLikesLoader: AuthorLikesInMemoryStore()))
}
