//
//  SearchLoader.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation

protocol SearchLoader {
    func loadResults(for query: String) async throws -> [SearchPhoto]
}

final class RemoteSearchLoader: SearchLoader {

    private let url: (String) -> URL
    private let client: HTTPClient

    init(url: @escaping (String) -> URL, client: HTTPClient) {
        self.url = url
        self.client = client
    }

    func loadResults(for query: String) async throws -> [SearchPhoto] {
        let (data, response) = try await client.get(from: url(query))
        let responseObject = try JSONDecoder().decode(SearchResponse.self, from: data)
        return SearchPhotoMapper.toSearchPhotos(responseObject)
    }


}
