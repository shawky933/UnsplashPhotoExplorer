//
//  FavoriteAuthorsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct Author {
    let username: String
    let name: String
}

struct FavoriteAuthorsView: View {
    @State private var favoriteAuthors: [Author] = []

    var body: some View {
        List(favoriteAuthors, id: \.username) { author in
            
        }
    }
}

#Preview {
    FavoriteAuthorsView()
}
