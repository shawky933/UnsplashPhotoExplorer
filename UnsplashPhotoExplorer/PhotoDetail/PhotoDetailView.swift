//
//  PhotoDetailView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct PhotoDetailView: View {
    var body: some View {
        VStack(alignment: .leading) {
            photo

            Spacer()

            VStack(alignment: .leading) {
                Text("Sunrise Over Mountains")
                Text("Photo by John Doe")
                    .foregroundStyle(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()

        }
    }

    // MARK: - Helpers
    private var photo: some View {
        AsyncImage(url: URL(string: "https://images.unsplash.com/photo-1514241516423-6c0a5e031aa2?ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHwxfHxzdW5yaXNlfGVufDB8fHx8MTc2MzkyMjk0MXww&ixlib=rb-4.1.0")) { image in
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
    PhotoDetailView()
}
