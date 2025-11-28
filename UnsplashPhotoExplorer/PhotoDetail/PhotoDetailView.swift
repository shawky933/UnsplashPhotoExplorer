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
    @Environment(PhotoDetailViewModel.self) private var viewModel

    var body: some View {
        Group {
            switch viewModel.state {
            case .initial:
                EmptyView()
            case .loading:
                ProgressView()
            case .loaded:
                VStack(alignment: .leading) {
                    photo(url: viewModel.url, placeholderUrl: viewModel.placeholderUrl)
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
    private func photo(url: URL?, placeholderUrl: URL?) -> some View {
        GeometryReader { proxy in
            KFImage(url)
                .placeholder { progress in
                    KFImage(placeholderUrl)
                        .placeholder {
                            Rectangle()
                                .fill(.gray.opacity(0.3))
                                .overlay {
                                    ProgressView()
                                }
                        }
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .blur(radius: 5)
                        .overlay {
                            ProgressView(value: progress.fractionCompleted)
                                .tint(.gray)
                                .frame(width: proxy.size.width * 0.8)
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
    PhotoDetailView(photoID: .constant("xg8z_KhSorQ"))
}
