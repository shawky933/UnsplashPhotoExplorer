//
//  PhotoDetailViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

struct PhotoDetail {
    let url: URL
    let description: String?
    let authorName: String
}

@Observable
final class PhotoDetailViewModel {
    private let loader: PhotoDetailLoader

    var photoDetail: PhotoDetail?

    init(loader: PhotoDetailLoader) {
        self.loader = loader
    }

    func loadPhotoDetails(id: String?) async {
        photoDetail = nil
        do {
            guard let id else {
                print("ERROR! NO ID PASSED!")
                return
            }
            photoDetail = try await loader.loadPhotoDetails(id: id)
        } catch {
            print("ERROR! \(error.localizedDescription)")
        }
    }
}
