//
//  SearchWithTermIntent.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 16.12.25.
//

import AppIntents

struct SearchWithTermIntent: AppIntent {
    static var title: LocalizedStringResource = "Search Unsplash Photos"

    func perform() async throws -> some IntentResult & ProvidesDialog {
        .result(dialog: "Ready to search photos!")
    }
}
