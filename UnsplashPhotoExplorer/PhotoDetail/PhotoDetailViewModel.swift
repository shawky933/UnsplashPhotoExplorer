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

    var state: State = .initial
    var url: URL?
    var description: String?
    var authorName: String = ""
    var isFavorite = false

    init(loader: PhotoDetailLoader) {
        self.loader = loader
    }

    func loadPhotoDetails(id: String?) async {
        do {
            guard let id else {
                state = .error("No ID passed")
                return
            }

            state = .loading
            let photoDetails = try await loader.loadPhotoDetails(id: id)
            url = photoDetails.url
            description = photoDetails.description
            authorName = photoDetails.authorName
            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    enum State {
        case initial
        case loading
        case loaded
        case error(String)
    }
}
