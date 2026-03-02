# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build and Test Commands

```bash
# Build the project
xcodebuild -project UnsplashPhotoExplorer.xcodeproj -scheme UnsplashPhotoExplorer build

# Run all tests (iOS Simulator required)
xcodebuild -project UnsplashPhotoExplorer.xcodeproj -scheme UnsplashPhotoExplorer test -destination 'platform=iOS Simulator,name=iPhone 16' -quiet

# Run a single test
xcodebuild -project UnsplashPhotoExplorer.xcodeproj -scheme UnsplashPhotoExplorer test -destination 'platform=iOS Simulator,name=iPhone 16' -only-testing:UnsplashPhotoExplorerTests/SearchLoaderTests/loadResults_returnsPhotosOnValidResponse -quiet
```

## Architecture

The app follows a protocol-first, layered architecture. `UnsplashPhotoExplorerApp.swift` is the composition root where all dependencies are wired together and injected downward.

### Features

- **Search** (`Search/`): Paginated photo search. `SearchViewModel` owns state (`initial`, `loading`, `results`, `empty`, `error`) and pagination (`currentPage`, `currentQuery`). `loadMore()` appends results and sets `loadMoreState` to `.done` when fewer than 10 results return.
- **PhotoDetail** (`PhotoDetail/`): Loads full photo details by ID. `PhotoDetailViewModel` exposes `isFavorite` and calls `toggleFavorite()` to update `AuthorLikesInMemoryStore`.
- **FavoriteAuthors** (`FavoriteAuthors/`): Lists liked authors. The "Liked Authors" tab in `UnsplashTabView` is only shown when the store has entries — `UnsplashTabViewModel.isFavoriteAuthorsTabVisible` drives this.
- **Intents** (`Intents/`): `SearchWithTermIntent` is a Siri shortcut that accepts a query parameter, injects `SearchViewModel` via `AppDependencyManager.shared`, and triggers `searchPhotos()`.

### Data Flow

```
UnsplashPhotoExplorerApp (composition root)
    ↓
UnsplashTabView + UnsplashTabViewModel
    ├── SearchWithDetailsView + SearchWithDetailsViewModel
    │       ├── SearchView + SearchViewModel
    │       │       └── SearchLoader → RemoteSearchLoader → HTTPClient
    │       └── PhotoDetailView + PhotoDetailViewModel
    │               └── PhotoDetailLoader → RemotePhotoDetailLoader → HTTPClient
    └── FavoriteAuthorsView + FavoriteAuthorsViewModel
            └── AuthorLikesInMemoryStore (AuthorLikesLoader + AuthorLikesSaver)
```

### Key Patterns

**Protocol + Mapper per feature**: Each loader has a protocol (e.g., `SearchLoader`, `PhotoDetailLoader`) and a remote implementation that calls `HTTPClient` and delegates decoding to a `*Mapper` class. Mappers throw typed errors (e.g., `SearchPhotoMapper.Error.rateLimitExceeded` on HTTP 403).

**Shared `HTTPClient`**: `URLSessionHTTPClient` sets the `Authorization: Client-ID <key>` header on every request. The API key is read at runtime from `Bundle.main.object(forInfoDictionaryKey: "UnsplashAPIKey")`. The value flows from `Secrets.xcconfig` (gitignored, referenced as the base configuration for the app target) → `UNSPLASH_API_KEY` build setting → `UnsplashPhotoExplorer/Info.plist` (`$(UNSPLASH_API_KEY)`).

**`@Observable` view models**: All view models use the `@Observable` macro. `SearchViewModel` is intentionally a `class` (not `final`) to allow subclassing in tests.

**`AuthorLikesInMemoryStore`**: A single `@Observable` class that conforms to both `AuthorLikesLoader` and `AuthorLikesSaver`. It is passed as the concrete type in the composition root so mutations are observable across views. Liked authors are not persisted.

**App Intents + `AppDependencyManager`**: `SearchViewModel` is registered with `AppDependencyManager.shared.add(dependency:)` at app init so that `SearchWithTermIntent` can inject it via `@Dependency`.

### Testing

Uses Swift Testing framework (`import Testing`, `@Test` attributes). Each test file defines an `HTTPClientSpy` locally (or uses a protocol spy) and constructs the SUT via a `makeSUT()` helper. Tests inject controlled URLs as closures rather than using `URLBuilder`.

```swift
// Typical test structure
struct SearchLoaderTests {
    @Test func loadResults_returnsPhotosOnValidResponse() async throws { ... }

    private func makeSUT() -> (RemoteSearchLoader, HTTPClientSpy) { ... }
    private class HTTPClientSpy: HTTPClient { ... }
}
```

### API

- Base URL: `https://api.unsplash.com/`
- Search endpoint: `/search/photos?query=<q>&page=<n>`
- Photo detail endpoint: `/photos/<id>`
- Auth: `Authorization: Client-ID <key>` (set in `URLSessionHTTPClient`, key read from `Info.plist` → `Secrets.xcconfig` via build setting)
