//
//  URLBuilder.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

nonisolated final class URLBuilder {

    private static let baseURL = URL(string: "https://api.unsplash.com/")!

    static func search(_ query: String) -> URL {
        baseURL
            .appending(path: "search")
            .appending(path: "photos")
            .appending(queryItems: [.init(name: "query", value: query)])
    }

    static func photo(_ id: String) -> URL {
        baseURL
            .appending(path: "photos")
            .appending(path: id)
    }
}
