//
//  UnsplashPhotoExplorerApp.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

@main
struct UnsplashPhotoExplorerApp: App {

    @State private var selectedPhotoID: String?

    var body: some Scene {
        WindowGroup {
            NavigationSplitView {
                let urlFunction = { query in
                    URL(string: "https://api.unsplash.com/search/photos")!
                        .appending(queryItems: [.init(name: "query", value: query)])
                }
                SearchView(
                    selectedPhotoID: $selectedPhotoID,
                    viewModel: SearchViewModel(
                        loader: RemoteSearchLoader(url: urlFunction, client: URLSessionHTTPClient())
                    )
                )
            } detail: {
                let urlFunction: (String) -> URL = { id in
                    URL(string: "https://api.unsplash.com/photos/\(id)")!
                }
                PhotoDetailView(
                    photoID: $selectedPhotoID,
                    viewModel: PhotoDetailViewModel(
                        loader: RemotePhotoDetailLoader(url: urlFunction, client: URLSessionHTTPClient())
                    )
                )
            }
        }
    }
}
