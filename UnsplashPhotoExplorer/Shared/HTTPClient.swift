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
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func get(from url: URL) async throws -> (Data, URLResponse) {
        var request = URLRequest(url: url)
        // Normally, auth header should be set in a more secure way.
        // For example by using environment variables or storing it in the backend.
        request.setValue("Client-ID YOUR_UNSPLASH_API_KEY", forHTTPHeaderField: "Authorization")
        return try await session.data(for: request)
    }
}
