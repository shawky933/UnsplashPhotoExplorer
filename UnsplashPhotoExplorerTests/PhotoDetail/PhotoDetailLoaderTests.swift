//
//  PhotoDetailLoaderTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation
import Testing
@testable import UnsplashPhotoExplorer

struct PhotoDetailLoaderTests {

    @Test func init_doesNotCallClient() {
        let client = HTTPClientSpy()
        _ = RemotePhotoDetailLoader(url: { _ in URL(string: "https://a-url.com")! }, client: client)

        #expect(client.receivedCalls.isEmpty)
    }

    @Test func loadPhotoDetails_callsClientWithCorrectURL() async throws {
        let photoId = "photo123"
        let expectedURL = URL(string: "https://a-url.com/photos/photo123")!
        let client = HTTPClientSpy()
        let item = makeItem(
            id: photoId,
            url: "https://image-url.com",
            description: nil,
            userName: "user",
            authorName: "Author"
        )
        client.itemToReturn = item.json
        let loader = await RemotePhotoDetailLoader(url: { id in
            URL(string: "https://a-url.com/photos/\(id)")!
        }, client: client)

        _ = try await loader.loadPhotoDetails(id: photoId)

        #expect(client.receivedCalls == [expectedURL])
    }

    @Test func loadPhotoDetails_throwsErrorOnClientError() async {
        let client = HTTPClientSpy()
        client.errorToThrow = NSError(domain: "Test", code: 0)
        let loader = await RemotePhotoDetailLoader(url: { _ in URL(string: "https://a-url.com")! }, client: client)

        await #expect(throws: NSError(domain: "Test", code: 0)) {
            _ = try await loader.loadPhotoDetails(id: "any-id")
        }
    }

    @Test func loadPhotoDetails_returnsPhotoDetailOnValidResponse() async throws {
        let client = HTTPClientSpy()
        let item = makeItem(
            id: "photo123",
            url: "https://image-url.com",
            description: "Beautiful sunset",
            userName: "shawky_dev",
            authorName: "Shawky Elhanak"
        )
        client.itemToReturn = item.json
        let loader = await RemotePhotoDetailLoader(url: { _ in URL(string: "https://a-url.com")! }, client: client)

        let result = try await loader.loadPhotoDetails(id: "photo123")

        #expect(result == item.model)
    }

    @Test func loadPhotoDetails_returnsPhotoDetailWithNilDescription() async throws {
        let client = HTTPClientSpy()
        let item = makeItem(
            id: "photo456",
            url: "https://another-url.com",
            description: nil,
            userName: "john_doe",
            authorName: "John Doe"
        )
        client.itemToReturn = item.json
        let loader = await RemotePhotoDetailLoader(url: { _ in URL(string: "https://a-url.com")! }, client: client)

        let result = try await loader.loadPhotoDetails(id: "photo456")

        #expect(result == item.model)
    }

    // MARK: - Helpers

    private func makeItem(
        id: String,
        url: String,
        description: String?,
        userName: String,
        authorName: String
    ) -> (model: PhotoDetail, json: [String: Any]) {
        let model = PhotoDetail(
            url: URL(string: url)!,
            thumbUrl: URL(string: url)!,
            description: description,
            userName: userName,
            authorName: authorName
        )
        let json: [String: Any] = [
            "id": id,
            "description": description as Any,
            "urls": [
                "raw": url,
                "thumb": url
            ],
            "user": [
                "username": userName,
                "name": authorName
            ]
        ]

        return (model, json)
    }

    private class HTTPClientSpy: HTTPClient {
        var receivedCalls: [URL] = []
        var errorToThrow: Error?
        var itemToReturn: [String: Any]?

        func get(from url: URL) async throws -> (Data, URLResponse) {
            if let error = errorToThrow {
                throw error
            }
            receivedCalls.append(url)
            return (
                try makeJSON(itemToReturn ?? [:]),
                HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil)!
            )
        }

        private func makeJSON(_ item: [String: Any]) throws -> Data {
            return try JSONSerialization.data(withJSONObject: item)
        }
    }
}

extension PhotoDetail: @retroactive Equatable {
    public static func == (lhs: PhotoDetail, rhs: PhotoDetail) -> Bool {
        lhs.url == rhs.url &&
        lhs.thumbUrl == rhs.thumbUrl &&
        lhs.description == rhs.description &&
        lhs.userName == rhs.userName &&
        lhs.authorName == rhs.authorName
    }
}
