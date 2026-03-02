# Unsplash Photo Explorer

An iOS application for exploring and searching photos from Unsplash, with the ability to view photo details and manage favorite authors.

## Dependencies

The project uses Swift Package Manager (SPM) for dependency management:

- [Kingfisher](https://github.com/onevcat/Kingfisher) (v8.6.2) - For efficient image loading and caching

Dependencies are automatically resolved by Xcode when you open the project.

## Setup

### API Key (required before building)

The Unsplash API key is **not** included in this repository. You must provide your own:

1. Get a free key at [unsplash.com/developers](https://unsplash.com/developers).
2. Create `Secrets.xcconfig`:
   ```
   UNSPLASH_API_KEY = your_key_here
   ```

`Secrets.xcconfig` is gitignored and will never be committed. It is referenced as the base configuration for the app target, so the `UNSPLASH_API_KEY` build setting is injected into `Info.plist` at build time and read from the bundle at runtime.

## Build Instructions

### Using Xcode

1. **Complete the API key setup above** before opening the project.

2. **Open the project**:
   Simply double-click `UnsplashPhotoExplorer.xcodeproj` in Finder.

3. **Wait for dependencies to resolve**:
   Xcode will automatically fetch and resolve the Kingfisher dependency.

4. **Select a target device or simulator**:
   - From the Xcode toolbar, select your target device or simulator
   - Minimum iOS version required: 18.0

5. **Build the project**:
   - Press `⌘ + B` or select **Product > Build** from the menu

## Run Instructions

1. **Select a target**:
   - Choose an iOS simulator or connected device from the scheme selector

2. **Run the application**:
   - Press `⌘ + R` or select **Product > Run** from the menu
   - The app will build, install, and launch automatically

## Test Instructions

1. **Open the project** in Xcode

2. **Run all tests**:
   - Press `⌘ + U` or select **Product > Test** from the menu
   - Tests will run and results will appear in the Test Navigator (⌘ + 6)

3. **Run specific tests**:
   - Open the Test Navigator (⌘ + 6)
   - Click the play button next to any test class or individual test

## Additional Notes

### Architecture

The app follows a clean architecture pattern with:
- **View Models**: Managing UI state and business logic
- **Loaders**: Handling data fetching and mapping
- **In-Memory Store**: Managing favorite authors locally
- **Protocol-oriented design**: For testability and flexibility

### Known Limitations

- Author likes are stored in memory only (not persisted between app launches)

## Recent Changes

See git commit history for recent updates:
```bash
git log --oneline -5
```
