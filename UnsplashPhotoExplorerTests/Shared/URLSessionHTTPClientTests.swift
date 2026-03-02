//
//  URLSessionHTTPClientTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation
import Testing
@testable import UnsplashPhotoExplorer

@Suite(.serialized)
struct URLSessionHTTPClientTests {

    @Test @MainActor func get_performsGETRequestWithURL() async throws {
        let url = URL(string: "https://test-url.com")!
        var receivedRequest: URLRequest?
        let sut = makeSUT()

        URLProtocolStub.observeRequests { request in
            receivedRequest = request
        }

        _ = try? await sut.get(from: url)

        #expect(receivedRequest?.url == url)
        #expect(receivedRequest?.httpMethod == "GET")
    }

    @Test @MainActor func get_setsAuthorizationHeader() async throws {
        let url = URL(string: "https://test-url.com")!
        var receivedRequest: URLRequest?
        let expectedKey = "A_KEY"
        let sut = makeSUT(apiKey: expectedKey)

        URLProtocolStub.observeRequests { request in
            receivedRequest = request
        }

        _ = try? await sut.get(from: url)

        #expect(receivedRequest?.value(forHTTPHeaderField: "Authorization") == "Client-ID \(expectedKey)")
    }

    @Test @MainActor func get_failsOnRequestError() async throws {
        let url = URL(string: "https://test-url.com")!
        let sut = makeSUT()
        let error = NSError(domain: "test", code: 1)

        URLProtocolStub.stub(error: error)

        await #expect(throws: NSError.self) {
            _ = try await sut.get(from: url)
        }
    }

    @Test @MainActor func get_succeedsOnHTTPResponseWithData() async throws {
        let url = URL(string: "https://test-url.com")!
        let sut = makeSUT()
        let data = Data("any data".utf8)
        let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil)!

        URLProtocolStub.stub(data: data, response: response)

        let (receivedData, receivedResponse) = try await sut.get(from: url)

        #expect(receivedData == data)
        #expect(receivedResponse.url == response.url)
        #expect((receivedResponse as? HTTPURLResponse)?.statusCode == 200)
    }

    @Test @MainActor func get_succeedsWithEmptyDataOnHTTPResponseWithNilData() async throws {
        let url = URL(string: "https://test-url.com")!
        let sut = makeSUT()
        let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil)!

        URLProtocolStub.stub(data: nil, response: response)

        let (receivedData, receivedResponse) = try await sut.get(from: url)

        #expect(receivedData.isEmpty)
        #expect(receivedResponse.url == response.url)
        #expect((receivedResponse as? HTTPURLResponse)?.statusCode == 200)
    }

    @Test @MainActor func get_succeedsOnAllHTTPStatusCodes() async throws {
        let url = URL(string: "https://test-url.com")!
        let sut = makeSUT()
        let samples: [Int] = [200, 201, 300, 400, 401, 404, 500]

        for statusCode in samples {
            let response = HTTPURLResponse(url: url, statusCode: statusCode, httpVersion: nil, headerFields: nil)!
            URLProtocolStub.stub(data: Data(), response: response)

            let (_, receivedResponse) = try await sut.get(from: url)

            #expect((receivedResponse as? HTTPURLResponse)?.statusCode == statusCode)
        }
    }

    // MARK: - Helpers

    @MainActor
    private func makeSUT(apiKey: String = "API_KEY", file: StaticString = #filePath, line: UInt = #line) -> HTTPClient {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [URLProtocolStub.self]
        let session = URLSession(configuration: configuration)

        let sut = URLSessionHTTPClient(session: session, apiKey: apiKey)
        return sut
    }

    private class URLProtocolStub: URLProtocol {
        private static let lock = NSLock()
        private static var _stub: Stub?
        private static var _requestObserver: ((URLRequest) -> Void)?

        private struct Stub {
            let data: Data?
            let response: URLResponse?
            let error: Error?
        }

        static func stub(data: Data?, response: URLResponse?, error: Error? = nil) {
            lock.lock()
            defer { lock.unlock() }
            _stub = Stub(data: data, response: response, error: error)
            _requestObserver = nil
        }

        static func stub(error: Error) {
            lock.lock()
            defer { lock.unlock() }
            _stub = Stub(data: nil, response: nil, error: error)
            _requestObserver = nil
        }

        static func observeRequests(observer: @escaping (URLRequest) -> Void) {
            lock.lock()
            defer { lock.unlock() }
            _requestObserver = observer
            _stub = nil
        }

        override class func canInit(with request: URLRequest) -> Bool {
            return true
        }

        override class func canonicalRequest(for request: URLRequest) -> URLRequest {
            return request
        }

        override func startLoading() {
            guard let client = client else { return }

            URLProtocolStub.lock.lock()
            let stub = URLProtocolStub._stub
            let observer = URLProtocolStub._requestObserver
            URLProtocolStub.lock.unlock()

            if let observer = observer {
                observer(request)
                let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
                client.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
                client.urlProtocolDidFinishLoading(self)
                return
            }

            if let error = stub?.error {
                client.urlProtocol(self, didFailWithError: error)
                return
            }

            if let response = stub?.response {
                client.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            }

            if let data = stub?.data {
                client.urlProtocol(self, didLoad: data)
            }

            client.urlProtocolDidFinishLoading(self)
        }

        override func stopLoading() {}
    }
}
