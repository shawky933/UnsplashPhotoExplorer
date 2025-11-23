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
        List {

        }
        .searchable(text: $viewModel.query)
    }
}

#Preview {
    SearchView(viewModel: SearchViewModel())
}
