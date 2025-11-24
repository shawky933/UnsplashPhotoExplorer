//
//  UnsplashPhotoExplorerApp.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

@main
struct UnsplashPhotoExplorerApp: App {

    private var client: HTTPClient = URLSessionHTTPClient()

    var body: some Scene {
        WindowGroup {
            SearchWithDetailsView(
                searchViewModel: SearchViewModel(
                    loader: RemoteSearchLoader(url: URLBuilder.search(_:_:), client: client)
                ),
                photoDetailViewModel: PhotoDetailViewModel(
                    loader: RemotePhotoDetailLoader(url: URLBuilder.photo(_:), client: client)
                )
            )
        }
    }
}
