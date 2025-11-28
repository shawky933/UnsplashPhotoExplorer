//
//  PhotoDetailMapper.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

final class PhotoDetailMapper {
    static func map(data: Data, from response: URLResponse) throws -> PhotoDetail {
        let responseObject = try JSONDecoder().decode(PhotoDetailResponse.self, from: data)
        return PhotoDetail(
            url: responseObject.urls.raw,
            thumbUrl: responseObject.urls.thumb,
            description: responseObject.description,
            userName: responseObject.user.username,
            authorName: responseObject.user.name
        )
    }
}
