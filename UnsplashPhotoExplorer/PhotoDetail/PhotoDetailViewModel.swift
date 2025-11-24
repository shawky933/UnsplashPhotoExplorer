//
//  PhotoDetailViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

@Observable
final class PhotoDetailViewModel {
    private let photoID: String

    var url: URL = URL(string: "https://images.unsplash.com/photo-1514241516423-6c0a5e031aa2?ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHwxfHxzdW5yaXNlfGVufDB8fHx8MTc2MzkyMjk0MXww&ixlib=rb-4.1.0")!
    var description: String = "Sunrise Over Mountains"
    var authorName: String = "Photo by John Doe"

    init(photoID: String) {
        self.photoID = photoID
    }
}
