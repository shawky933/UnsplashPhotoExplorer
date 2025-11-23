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
                    AsyncImage(url: photo.url) { image in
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
                        Text(photo.description ?? "No description")
                            .lineLimit(1)
                            .truncationMode(.tail)
                        Text(photo.authorName)
                            .foregroundStyle(.gray)
                    }
                }

            }
            .navigationTitle("Search Photos")
            .searchable(text: $viewModel.query)
            .onSubmit(of: .search) {
                Task {
                    await viewModel.searchPhotos()
                    print("done")
                }
            }
        }
    }
}

#Preview {
    let urlFunction = { query in
        URL(string: "https://api.unsplash.com/search/photos")!
            .appending(queryItems: [.init(name: "query", value: query)])
    }
    SearchView(viewModel: SearchViewModel(loader: RemoteSearchLoader(url: urlFunction, client: URLSessionHTTPClient())))
}
