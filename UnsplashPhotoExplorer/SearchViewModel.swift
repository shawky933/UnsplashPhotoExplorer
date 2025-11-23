//
//  SearchViewModel.swift
//  UnsplashPhotoExplorer
//
//  Created by Shawky Elhanak on 23.11.25.
//

import Foundation
import Combine

@Observable
class SearchViewModel {
    var query: String = ""
    var searchResults: [SearchPhoto] = [
        SearchPhoto(id: "-IMlv9Jlb24", url: "https://images.unsplash.com/photo-1503803548695-c2a7b4a5b875?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHwxfHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "ESEnXckWlLY", url: "https://images.unsplash.com/photo-1512641406448-6574e777bec6?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHwyfHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "GPPAjJicemU", url: "https://images.unsplash.com/photo-1495567720989-cebdbdd97913?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHwzfHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "qkfxBc2NQ18", url: "https://images.unsplash.com/photo-1495616811223-4d98c6e9c869?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHw0fHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "lsoogGC_5dg", url: "https://images.unsplash.com/photo-1586348943529-beaae6c28db9?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHw1fHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "JE01L3hB0GQ", url: "https://images.unsplash.com/photo-1481988535861-271139e06469?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHw2fHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "-G3rw6Y02D0", url: "https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHw3fHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "iW1WzbuWMcA", url: "https://images.unsplash.com/photo-1490735891913-40897cdaafd1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHw4fHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "xP_AGmeEa6s", url: "https://images.unsplash.com/photo-1494548162494-384bba4ab999?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHw5fHxzdW5zZXR8ZW58MHx8fHwxNzYzODg0MTg2fDA&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
        SearchPhoto(id: "tNDvFkxkBHo", url: "https://images.unsplash.com/photo-1422493757035-1e5e03968f95?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w4MzMzNDl8MHwxfHNlYXJjaHwxMHx8c3Vuc2V0fGVufDB8fHx8MTc2Mzg4NDE4Nnww&ixlib=rb-4.1.0&q=80&w=200", description: "A Beautiful Sunset", authorName: "Shawky Elhanak"),
    ]
}

struct SearchPhoto {
    let id: String
    let url: String
    let description: String
    let authorName: String
}
