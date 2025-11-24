//
//  URLBuilderTests.swift
//  UnsplashPhotoExplorerTests
//
//  Created by Shawky Elhanak on 24.11.25.
//

import Foundation
import Testing
@testable import UnsplashPhotoExplorer

struct URLBuilderTests {

    @Test func search_buildsCorrectURLWithQueryAndPage() {
        let url = URLBuilder.search("nature", 1)

        #expect(url.scheme == "https")
        #expect(url.host() == "api.unsplash.com")
        #expect(url.path() == "/search/photos")
        #expect(url.query()?.contains("query=nature") == true)
        #expect(url.query()?.contains("page=1") == true)
    }

    @Test func search_encodesQueryParameterCorrectly() {
        let url = URLBuilder.search("beautiful sunset", 1)

        #expect(url.query()?.contains("query=beautiful%20sunset") == true)
    }

    @Test func search_handlesSpecialCharactersInQuery() {
        let url = URLBuilder.search("café & beach", 2)

        #expect(url.query()?.contains("query=caf") == true)
        #expect(url.query()?.contains("beach") == true)
        #expect(url.query()?.contains("page=2") == true)
    }

    @Test func search_buildsDifferentURLsForDifferentPages() {
        let url1 = URLBuilder.search("mountains", 1)
        let url2 = URLBuilder.search("mountains", 2)

        #expect(url1 != url2)
        #expect(url1.query()?.contains("page=1") == true)
        #expect(url2.query()?.contains("page=2") == true)
    }

    @Test func search_handlesEmptyQuery() {
        let url = URLBuilder.search("", 1)

        #expect(url.path() == "/search/photos")
        #expect(url.query()?.contains("query=") == true)
        #expect(url.query()?.contains("page=1") == true)
    }

    @Test func photo_buildsCorrectURLWithPhotoId() {
        let url = URLBuilder.photo("abc123")

        #expect(url.scheme == "https")
        #expect(url.host() == "api.unsplash.com")
        #expect(url.path() == "/photos/abc123")
    }

    @Test func photo_buildsDifferentURLsForDifferentIds() {
        let url1 = URLBuilder.photo("photo1")
        let url2 = URLBuilder.photo("photo2")

        #expect(url1 != url2)
        #expect(url1.path() == "/photos/photo1")
        #expect(url2.path() == "/photos/photo2")
    }

    @Test func photo_handlesIdWithSpecialCharacters() {
        let url = URLBuilder.photo("photo-id_123")

        #expect(url.path() == "/photos/photo-id_123")
    }

    @Test func photo_handlesEmptyId() {
        let url = URLBuilder.photo("")

        #expect(url.path() == "/photos/")
    }
}
