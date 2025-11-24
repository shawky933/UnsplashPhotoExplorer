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
            state = .loaded(try await loader.loadPhotoDetails(id: id))
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    enum State {
        case initial
        case loading
        case loaded(PhotoDetail)
        case error(String)
    }
}
