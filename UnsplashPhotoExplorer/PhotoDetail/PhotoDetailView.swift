//
//  PhotoDetailView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct PhotoDetailView: View {

    let viewModel: PhotoDetailViewModel

    var body: some View {
        Group {
            if let photoDetail = viewModel.photoDetail {
                VStack(alignment: .leading) {
                    photo(url: photoDetail.url)

                    Spacer()

                    VStack(alignment: .leading) {
                        Text(photoDetail.description ?? "No Description")
                        Text(photoDetail.authorName)
                            .foregroundStyle(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()

                }
            } else {
                ProgressView()
            }
        }
        .task {
            await viewModel.loadPhotoDetails()
        }
    }

    // MARK: - Helpers
    private func photo(url: URL) -> some View {
        AsyncImage(url: url) { image in
            GeometryReader { proxy in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .modifier(ImageModifier(contentSize: .init(width: proxy.size.width, height: proxy.size.height)))
            }
        } placeholder: {
            Rectangle()
                .fill(.gray.opacity(0.3))
                .overlay {
                    ProgressView()
                }
        }
    }
}

#Preview {
    PhotoDetailView(
        viewModel: PhotoDetailViewModel(
            photoID: "xg8z_KhSorQ",
            loader: RemotePhotoDetailLoader(url: { id in
                URL(string: "https://api.unsplash.com/photos/\(id)")!
            }, client: URLSessionHTTPClient())
        )
    )
}
