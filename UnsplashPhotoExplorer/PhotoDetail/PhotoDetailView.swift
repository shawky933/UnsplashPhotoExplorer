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
        VStack(alignment: .leading) {
            photo

            Spacer()

            VStack(alignment: .leading) {
                Text(viewModel.description)
                Text(viewModel.authorName)
                    .foregroundStyle(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()

        }
    }

    // MARK: - Helpers
    private var photo: some View {
        AsyncImage(url: viewModel.url) { image in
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
    PhotoDetailView(viewModel: PhotoDetailViewModel(photoID: "hNv5s6NEYig"))
}
