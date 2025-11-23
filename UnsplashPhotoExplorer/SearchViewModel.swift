//
//  SearchViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation
import Combine

@Observable
class SearchViewModel {
    var query: String = ""
    var searchResults: [SearchPhoto] = []

    func searchPhotos() async {
        let url = URL(string: "https://api.unsplash.com/search/photos")!
            .appending(queryItems: [.init(name: "query", value: query)])
        var request = URLRequest(url: url)
        request.setValue("Client-ID YOUR_UNSPLASH_API_KEY", forHTTPHeaderField: "Authorization")
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            print(response.debugDescription)
            let responseObject = try JSONDecoder().decode(SearchResponse.self, from: data)
            searchResults = responseObject.results.map {
                SearchPhoto(id: $0.id, url: $0.urls.thumb, description: $0.description, authorName: $0.user.name)
            }
        } catch {
            print("ERROR!", error)
        }
    }
}

struct SearchResponse: Decodable {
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

struct SearchPhoto {
    let id: String
    let url: URL
    let description: String?
    let authorName: String
}
