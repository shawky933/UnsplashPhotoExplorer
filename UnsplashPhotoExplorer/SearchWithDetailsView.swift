//
//  SearchWithDetailsView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 24.11.25.
//

import SwiftUI

struct SearchWithDetailsView: View {

    @State private var selectedPhotoID: String?

    var body: some View {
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
