//
//  SearchShortcuts.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 16.12.25.
//

import AppIntents

struct SearchShortcuts: AppShortcutsProvider {

    static var shortcutTileColor = ShortcutTileColor.grayBlue

    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: SearchWithTermIntent(),
            phrases: [
                "Search for a photo on \(.applicationName)",
                "Find pictures using \(.applicationName)",
                "Browse photos with \(.applicationName)",
                "Open \(.applicationName) to search for photos",
            ],
            shortTitle: "Unsplash Search",
            systemImageName: "magnifyingglass"
        )
    }
}
