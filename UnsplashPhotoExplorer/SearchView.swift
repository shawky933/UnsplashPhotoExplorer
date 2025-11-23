//
//  SearchView.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import SwiftUI

struct SearchView: View {

    @State var viewModel: SearchViewModel

    var body: some View {
        NavigationStack {
            List {
                
            }
            .searchable(text: $viewModel.query)
            .navigationTitle("Search Photos")
        }
    }
}

#Preview {
    SearchView(viewModel: SearchViewModel())
}
