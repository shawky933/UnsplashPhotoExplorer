//
//  HTTPClient.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation

protocol HTTPClient {
    func get(from url: URL) async throws -> (Data, URLResponse)
}

final class URLSessionHTTPClient: HTTPClient {
    func get(from url: URL) async throws -> (Data, URLResponse) {
        var request = URLRequest(url: url)
        request.setValue("Client-ID YOUR_UNSPLASH_API_KEY", forHTTPHeaderField: "Authorization")
        return try await URLSession.shared.data(for: request)
    }
}
