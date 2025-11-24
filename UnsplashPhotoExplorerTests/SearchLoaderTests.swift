//
//  SearchLoaderTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation
import Testing
@testable import UnsplashPhotoExplorer

struct SearchLoaderTests {

    @Test func init_doesNotCallClient() {
        let client = HTTPClientSpy()
        _ = RemoteSearchLoader(url: { _, _ in URL(string: "https://a-url.com")! }, client: client)

        #expect(client.receivedCalls.isEmpty)
    }

    @Test func loadResults_callsClientWithCorrectURL() async throws {
        let query = "nature"
        let expectedURL = URL(string: "https://a-url.com/search/photos?pp=nature")!
        let client = HTTPClientSpy()
        let loader = await RemoteSearchLoader(url: { query, _ in
            URL(string: "https://a-url.com/search/photos")!
                .appending(queryItems: [.init(name: "pp", value: query)])
        }, client: client)

        _ = try await loader.loadResults(for: query, page: 1)

        #expect(client.receivedCalls == [expectedURL])
    }

    @Test func loadResults_deliversEmptyOnEmptyResponse() async throws {
        let client = HTTPClientSpy()
        let loader = await RemoteSearchLoader(url: { _, _ in URL(string: "https://a-url.com")! }, client: client)

        let results = try await loader.loadResults(for: "any query", page: 1)

        #expect(results.isEmpty)
    }

    @Test func loadResults_throwsErrorOnClientError() async {
        let client = HTTPClientSpy()
        client.errorToThrow = NSError(domain: "Test", code: 0)
        let loader = await RemoteSearchLoader(url: { _,_  in URL(string: "https://a-url.com")! }, client: client)

        await #expect(throws: NSError(domain: "Test", code: 0)) {
            _ = try await loader.loadResults(for: "any query", page: 1)
        }
    }

    @Test func loadResults_returnsPhotosOnValidResponse() async throws {
        let client = HTTPClientSpy()
        let item1 = makeItem(id: "123", url: "https://image-url.com", description: "Sunrise", authorName: "Shawky")
        let item2 = makeItem(id: "456", url: "https://another-url.com", description: nil, authorName: "Elhanak")
        client.itemsToReturn = [item1.json, item2.json]
        let loader = await RemoteSearchLoader(url: { _,_  in URL(string: "https://a-url.com")! }, client: client)

        let results = try await loader.loadResults(for: "any query", page: 1)

        #expect(results == [item1.model, item2.model])
    }

    // MARK: - Helpers

    private func makeItem(
        id: String,
        url: String,
        description: String?,
        authorName: String
    ) -> (model: SearchPhoto, json: [String: Any]) {
        let model = SearchPhoto(id: id, url: URL(string: url)!, description: description, authorName: authorName)
        let json: [String: Any] = [
            "id": id,
            "description": description as Any,
            "urls": [
                "thumb": url
            ],
            "user": [
                "name": authorName
            ]
        ]

        return (model, json)
    }

    private class HTTPClientSpy: HTTPClient {
        var receivedCalls: [URL] = []
        var errorToThrow: Error?
        var itemsToReturn: [[String: Any]] = []

        func get(from url: URL) async throws -> (Data, URLResponse) {
            if let error = errorToThrow {
                throw error
            }
            receivedCalls.append(url)
            return (
                try makeJSON(itemsToReturn),
                HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil)!
            )
        }

        private func makeJSON(_ items: [[String: Any]]) throws -> Data {
            let json = ["results": items]
            return try JSONSerialization.data(withJSONObject: json)
        }
    }
}
