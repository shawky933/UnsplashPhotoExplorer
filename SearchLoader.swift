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
    func loadResults(for query: String) async throws -> [SearchPhoto] {
        let url = URL(string: "https://api.unsplash.com/search/photos")!
            .appending(queryItems: [.init(name: "query", value: query)])
        var request = URLRequest(url: url)
        request.setValue("Client-ID YOUR_UNSPLASH_API_KEY", forHTTPHeaderField: "Authorization")
        let (data, response) = try await URLSession.shared.data(for: request)
        print(response.debugDescription)
        let responseObject = try JSONDecoder().decode(SearchResponse.self, from: data)
        return responseObject.results.map {
            SearchPhoto(id: $0.id, url: $0.urls.thumb, description: $0.description, authorName: $0.user.name)
        }
    }

    private struct SearchResponse: Decodable {
        let results: [SearchResult]

        struct SearchResult: Decodable {
            let id: String
            let description: String?
            let urls: SearchURLs
            let user: SearchUser
        }

        struct SearchURLs: Decodable {
            let thumb: URL
        }

        struct SearchUser: Decodable {
            let name: String
        }
    }
}
