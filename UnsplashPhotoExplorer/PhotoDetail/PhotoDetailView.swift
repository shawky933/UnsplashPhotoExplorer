//
//  PhotoDetailView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Kingfisher
import SwiftUI

struct PhotoDetailView: View {

    @Binding var photoID: String?
    @State var viewModel: PhotoDetailViewModel

    var body: some View {
        Group {
            switch viewModel.state {
            case .initial:
                EmptyView()
            case .loading:
                ProgressView()
            case .loaded:
                VStack(alignment: .leading) {
                    photo(url: viewModel.url)
                    Spacer()
                    details(
                        description: viewModel.description,
                        authorName: viewModel.authorName,
                        isFavorite: viewModel.isFavorite
                    )
                }
            case .error(let message):
                Text("Error: \(message)")
                    .foregroundStyle(.red)
            }
        }
        .onChange(of: photoID) {
            Task {
                await viewModel.loadPhotoDetails(id: photoID)
            }
        }
    }

    // MARK: - Helpers
    private func photo(url: URL?) -> some View {
        GeometryReader { proxy in
            KFImage(url)
                .placeholder {
                    Rectangle()
                        .fill(.gray.opacity(0.3))
                        .overlay {
                            ProgressView()
                        }
                }
                .resizable()
                .aspectRatio(contentMode: .fit)
                .modifier(ImageModifier(contentSize: .init(width: proxy.size.width, height: proxy.size.height)))
        }
    }

    private func details(description: String?, authorName: String, isFavorite: Bool) -> some View {
        VStack(alignment: .leading) {
            Text(description ?? "No Description")
            Button(authorName, systemImage: isFavorite ? "heart.fill" : "heart") {
                viewModel.toggleFavorite()
            }.tint(isFavorite ? .pink : .gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
}

// MARK: - Preview
#Preview {
    let authorLikesStore = AuthorLikesInMemoryStore()
    PhotoDetailView(
        photoID: .constant("xg8z_KhSorQ"),
        viewModel: PhotoDetailViewModel(
            loader: RemotePhotoDetailLoader(
                url: { id in
                    URL(string: "https://api.unsplash.com/photos/\(id)")!
                },
                client: URLSessionHTTPClient()
            ),
            authorLikesLoader: authorLikesStore,
            authorLikesSaver: authorLikesStore
        )
    )
}
