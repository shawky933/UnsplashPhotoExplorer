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
    @Environment(SearchViewModel.self) private var viewModel

    var body: some View {
        @Bindable var viewModel = viewModel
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
            Group {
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
            .onAppear {
                Task {
                    await viewModel.loadMore()
                }
            }
        }
    }
}

#Preview {
    SearchView(selectedPhotoID: .constant(nil))
}

