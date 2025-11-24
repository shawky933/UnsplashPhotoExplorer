//
//  PhotoDetailLoader.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

protocol PhotoDetailLoader {
    func loadPhotoDetails(id: String) async throws -> PhotoDetail
}

final class RemotePhotoDetailLoader: PhotoDetailLoader {

    private let client: HTTPClient

    init(client: HTTPClient) {
        self.client = client
    }

    func loadPhotoDetails(id: String) async throws -> PhotoDetail {
        let (data, response) = try await client.get(from: URL(string: "https://api.unsplash.com/photos/\(id)")!)
        let responseObject = try JSONDecoder().decode(PhotoDetailResponse.self, from: data)
        return PhotoDetail(
            url: responseObject.urls.raw,
            description: responseObject.description,
            authorName: responseObject.user.name
        )
    }
}

struct PhotoDetailResponse: Decodable {
    let id: String
    let description: String?
    let urls: PhotoDetailURLs
    let user: PhotoDetailUser

    struct PhotoDetailURLs: Decodable {
        let raw: URL
    }

    struct PhotoDetailUser: Decodable {
        let name: String
    }
}
