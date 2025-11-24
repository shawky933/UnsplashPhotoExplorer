//
//  SearchView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Kingfisher
import SwiftUI

struct SearchView: View {

    @Binding var selectedPhotoID: String?
    @State var viewModel: SearchViewModel

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .initial:
                    Text("Start searching photos")
                        .foregroundStyle(.gray)
                case .loading:
                    ProgressView("Searching...")
                case .results:
                    list
                case .empty:
                    Text("No results found")
                        .foregroundStyle(.gray)
                case .error(let message):
                    Text("Error: \(message)")
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("Search Photos")
            .searchable(text: $viewModel.query)
            .onSubmit(of: .search) {
                Task {
                    await viewModel.searchPhotos()
                }
            }
        }
    }

    // MARK: - Helpers

    private var list: some View {
        List(selection: $selectedPhotoID) {
            ForEach(viewModel.searchResults, id: \.id) { photo in
                HStack {
                    KFImage(photo.url)
                        .placeholder {
                            ProgressView()
                                .frame(width: 100, height: 100)
                        }
                        .cancelOnDisappear(true)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 100)
                        .clipped()

                    VStack(alignment: .leading) {
                        Text(photo.description ?? "No description")
                            .lineLimit(1)
                            .truncationMode(.tail)
                        Text(photo.authorName)
                            .foregroundStyle(.gray)
                    }
                }
            }
            HStack {
                switch viewModel.loadMoreState {
                case .loading:
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .center)
                case .error(let string):
                    Text("Error: \(string)")
                        .foregroundStyle(.red)
                case .done:
                    EmptyView()
                }
            }
            .task {
                await viewModel.loadMore()
            }
        }
    }
}

#Preview {
    let urlFunction: (String, Int) -> URL = { _, _ in
        URL(string: "https://api.unsplash.com/search/photos?query=hello")!
    }
    SearchView(
        selectedPhotoID: .constant(nil),
        viewModel: SearchViewModel(loader: RemoteSearchLoader(url: urlFunction, client: URLSessionHTTPClient()))
    )
}

