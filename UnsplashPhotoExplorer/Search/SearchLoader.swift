//
//  SearchLoader.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation

protocol SearchLoader {
    func loadResults(for query: String, page: Int) async throws -> [SearchPhoto]
}

final class RemoteSearchLoader: SearchLoader {

    private let url: (String, Int) -> URL
    private let client: HTTPClient

    init(url: @escaping (String, Int) -> URL, client: HTTPClient) {
        self.url = url
        self.client = client
    }

    func loadResults(for query: String, page: Int) async throws -> [SearchPhoto] {
        let (data, response) = try await client.get(from: url(query, page))
        return try SearchPhotoMapper.map(data: data, from: response)
    }
}
