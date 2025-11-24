//
//  PhotoDetailViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

protocol PhotoDetailLoader {
    func loadPhotoDetails(id: String) async throws -> PhotoDetail
}

struct PhotoDetail {
    let url: URL
    let description: String?
    let authorName: String
}

@Observable
final class PhotoDetailViewModel {
    private let photoID: String
    private let loader: PhotoDetailLoader

    var photoDetail: PhotoDetail?

    init(photoID: String, loader: PhotoDetailLoader) {
        self.photoID = photoID
        self.loader = loader
    }

    func loadPhotoDetails() async {
        do {
            photoDetail = try await loader.loadPhotoDetails(id: photoID)
        } catch {
            print("ERROR! \(error.localizedDescription)")
        }
    }
}
