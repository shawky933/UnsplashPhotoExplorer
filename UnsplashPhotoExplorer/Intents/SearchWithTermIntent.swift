//
//  SearchWithTermIntent.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 16.12.25.
//

import AppIntents

struct SearchWithTermIntent: AppIntent {
    static var title: LocalizedStringResource = "Search Unsplash Photos"

    static let description = IntentDescription("Opens the app to the search screen.")
    static let openAppWhenRun: Bool = true

    @Dependency private var searchViewModel: SearchViewModel

    @MainActor
    func perform() async throws -> some IntentResult {
        searchViewModel.query = "Hello"
        await searchViewModel.searchPhotos()
        return .result()
    }
}
