//
//  SearchWithTermIntent.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 16.12.25.
//

import AppIntents

struct SearchWithTermIntent: AppIntent {
    static var title: LocalizedStringResource = "Search Unsplash Photos"

    static let description = IntentDescription("Opens the app and searches for query.")
    static let openAppWhenRun: Bool = true

    static var parameterSummary: some ParameterSummary {
        Summary("Search Unsplash for \(\.$query)")
    }

    @Dependency private var searchViewModel: SearchViewModel
    @Parameter(title: "Search") var query: String

    @MainActor
    func perform() async throws -> some IntentResult {
        searchViewModel.query = query
        await searchViewModel.searchPhotos()
        return .result()
    }
}
