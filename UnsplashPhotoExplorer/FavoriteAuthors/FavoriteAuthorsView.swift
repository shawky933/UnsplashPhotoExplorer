//
//  FavoriteAuthorsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct FavoriteAuthorsView: View {
    @State private var favoriteAuthors: [Author] = []

    var body: some View {
        List(favoriteAuthors, id: \.userName) { author in
            
        }
    }
}

#Preview {
    FavoriteAuthorsView()
}
