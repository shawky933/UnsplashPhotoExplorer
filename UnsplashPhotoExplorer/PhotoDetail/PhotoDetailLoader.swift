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

    private let url: (String) -> URL
    private let client: HTTPClient

    init(url: @escaping (String) -> URL, client: HTTPClient) {
        self.url = url
        self.client = client
    }

    func loadPhotoDetails(id: String) async throws -> PhotoDetail {
        let (data, response) = try await client.get(from: url(id))
        return try PhotoDetailMapper.map(data: data, from: response)
    }
}
