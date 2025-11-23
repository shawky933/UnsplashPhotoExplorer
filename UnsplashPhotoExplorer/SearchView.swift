//
//  SearchView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

struct SearchView: View {

    @State private var searchText: String = ""

    var body: some View {
        List {

        }
        .searchable(text: $searchText)
    }
}

#Preview {
    SearchView()
}
