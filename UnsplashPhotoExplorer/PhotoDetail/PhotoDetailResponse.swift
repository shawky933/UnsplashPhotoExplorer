//
//  PhotoDetailResponse.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation

struct PhotoDetailResponse: Decodable {
    let id: String
    let description: String?
    let urls: PhotoDetailURLs
    let user: PhotoDetailUser

    struct PhotoDetailURLs: Decodable {
        let raw: URL
        let thumb: URL
    }

    struct PhotoDetailUser: Decodable {
        let username: String
        let name: String
    }
}
