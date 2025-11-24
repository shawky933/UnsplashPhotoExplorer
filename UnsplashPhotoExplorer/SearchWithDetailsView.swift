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
            SearchView(selectedPhotoID: $selectedPhotoID)
        } detail: {
            PhotoDetailView(photoID: $selectedPhotoID)
        }
    }
}
