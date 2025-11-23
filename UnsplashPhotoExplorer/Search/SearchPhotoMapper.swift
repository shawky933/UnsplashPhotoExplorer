//
//  SearchPhotoMapper.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

final class SearchPhotoMapper {
    static func toSearchPhotos(_ searchResponse: SearchResponse) -> [SearchPhoto] {
        searchResponse.results.map {
            SearchPhoto(id: $0.id, url: $0.urls.thumb, description: $0.description, authorName: $0.user.name)
        }
    }
}
