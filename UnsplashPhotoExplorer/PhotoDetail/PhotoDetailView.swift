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
            if case let .loaded(photoDetail) = viewModel.state {
                VStack(alignment: .leading) {
                    photo(url: photoDetail.url)
                    Spacer()
                    details(description: photoDetail.description, authorName: photoDetail.authorName)
                }
            } else if case let .error(message) = viewModel.state {
                Text("Error: \(message)")
                    .foregroundStyle(.red)
            } else if case .loading = viewModel.state {
                ProgressView()
            }
        }
        .onChange(of: photoID) {
            Task {
                await viewModel.loadPhotoDetails(id: photoID)
            }
        }
    }

    // MARK: - Helpers
    private func photo(url: URL) -> some View {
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

    private func details(description: String?, authorName: String) -> some View {
        VStack(alignment: .leading) {
            Text(description ?? "No Description")
            Text(authorName)
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
}

// MARK: - Preview
#Preview {
    PhotoDetailView(
        photoID: .constant("xg8z_KhSorQ"),
        viewModel: PhotoDetailViewModel(
            loader: RemotePhotoDetailLoader(
                url: { id in
                    URL(string: "https://api.unsplash.com/photos/\(id)")!
                },
                client: URLSessionHTTPClient()
            )
        )
    )
}
