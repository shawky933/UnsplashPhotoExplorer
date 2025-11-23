//
//  UnsplashPhotoExplorerApp.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

@main
struct UnsplashPhotoExplorerApp: App {
    var body: some Scene {
        WindowGroup {
            let urlFunction = { query in
                URL(string: "https://api.unsplash.com/search/photos")!
                    .appending(queryItems: [.init(name: "query", value: query)])
            }
            SearchView(
                viewModel: SearchViewModel(loader: RemoteSearchLoader(url: urlFunction, client: URLSessionHTTPClient()))
            )
        }
    }
}
