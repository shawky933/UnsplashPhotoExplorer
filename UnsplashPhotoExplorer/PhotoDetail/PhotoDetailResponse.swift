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
    }

    struct PhotoDetailUser: Decodable {
        let id: String
        let name: String
    }
}
