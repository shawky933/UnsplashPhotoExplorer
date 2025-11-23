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
            SearchView(viewModel: SearchViewModel(loader: RemoteSearchLoader(client: URLSessionHTTPClient())))
        }
    }
}
