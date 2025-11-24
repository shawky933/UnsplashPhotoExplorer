//
//  PhotoDetailLoader.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

final class RemotePhotoDetailLoader: PhotoDetailLoader {
    func loadPhotoDetails(id: String) async throws -> PhotoDetail {
        PhotoDetail(url: URL(string: "https://images.unsplash.com/photo-1514241516423-6c0a5e031aa2?ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHwxfHxzdW5yaXNlfGVufDB8fHx8MTc2MzkyMjk0MXww&ixlib=rb-4.1.0")!, description: "Sunrise Over Mountains", authorName: "Shawky Elhanak")
    }
}
