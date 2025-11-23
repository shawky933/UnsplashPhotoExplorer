//
//  SearchResponse.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation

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
