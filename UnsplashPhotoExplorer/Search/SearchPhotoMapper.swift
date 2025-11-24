//
//  SearchPhotoMapper.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation

final class SearchPhotoMapper {
    static func map(data: Data, from response: URLResponse) throws -> [SearchPhoto] {
        if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 403 {
            throw Error.rateLimitExceeded
        }
        let responseObject = try JSONDecoder().decode(SearchResponse.self, from: data)
        return responseObject.results.map {
            SearchPhoto(id: $0.id, url: $0.urls.thumb, description: $0.description, authorName: $0.user.name)
        }
    }

    enum Error: Swift.Error {
        case rateLimitExceeded
    }
}

extension SearchPhotoMapper.Error: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .rateLimitExceeded:
            "Request Limit Exceeded! Please try again later"
        }
    }
}
