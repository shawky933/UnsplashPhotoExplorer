//
//  SearchView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

struct SearchView: View {

    @State var viewModel: SearchViewModel

    var body: some View {
        NavigationStack {
            List(viewModel.searchResults, id: \.id) { photo in
                HStack {
                    AsyncImage(url: URL(string: photo.url)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 100, height: 100)
                            .clipped()
                    } placeholder: {
                        ProgressView()
                            .frame(width: 100, height: 100)
                    }

                    VStack(alignment: .leading) {
                        Text(photo.description)
                        Text(photo.authorName)
                            .foregroundStyle(.gray)
                    }
                }

            }
            .searchable(text: $viewModel.query)
            .navigationTitle("Search Photos")
        }
    }
}

#Preview {
    SearchView(viewModel: SearchViewModel())
}
