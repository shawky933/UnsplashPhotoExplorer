//
//  PhotoDetailViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

@Observable
final class PhotoDetailViewModel {
    private let loader: PhotoDetailLoader
    private let authorLikesLoader: AuthorLikesLoader
    private let authorLikesSaver: AuthorLikesSaver
    private var userName: String = ""

    var state: State = .initial
    var url: URL?
    var placeholderUrl: URL?
    var description: String?
    var authorName: String = ""
    var isFavorite = false

    init(loader: PhotoDetailLoader, authorLikesLoader: AuthorLikesLoader, authorLikesSaver: AuthorLikesSaver) {
        self.loader = loader
        self.authorLikesLoader = authorLikesLoader
        self.authorLikesSaver = authorLikesSaver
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
            placeholderUrl = photoDetails.thumbUrl
            description = photoDetails.description
            authorName = photoDetails.authorName
            userName = photoDetails.userName
            isFavorite = authorLikesLoader.isAuthorLiked(userName: userName)
            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func toggleFavorite() {
        isFavorite.toggle()
        authorLikesSaver.setAuthorLiked(isFavorite, author: Author(userName: userName, name: authorName))
    }

    enum State {
        case initial
        case loading
        case loaded
        case error(String)
    }
}
