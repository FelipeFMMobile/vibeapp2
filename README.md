# vibeapp2 — Movie Trailers

An iOS app that displays the latest now-playing movie trailers using SwiftUI and the MVVM architecture pattern.

## Features

- Browse currently playing movies with poster art, ratings, and release dates
- Search/filter movies by title
- Tap a movie to watch its YouTube trailer inline
- Read the full synopsis on the detail screen
- Infinite scroll pagination for loading more movies
- Pull-to-refresh support

## Architecture

The project follows the **MVVM (Model-View-ViewModel)** pattern with modern Swift techniques:

| Layer | Description |
|---|---|
| **Models** | `Movie`, `MovieVideo` — `Codable`, `Sendable`, value types |
| **Networking** | `TMDBService` (Swift `actor`) with `async/await` |
| **ViewModels** | `@Observable` classes (`MovieListViewModel`, `MovieDetailViewModel`) |
| **Views** | SwiftUI views with `NavigationStack`, `AsyncImage`, `WKWebView` for YouTube |

### Key Technologies

- **iOS 17+** / **Swift 5.9+**
- `@Observable` macro (Observation framework)
- Swift structured concurrency (`async/await`, `actor`)
- `NavigationStack` with type-safe `navigationDestination`
- `AsyncImage` for remote image loading
- `WKWebView` via `UIViewRepresentable` for YouTube embeds
- Strict concurrency checking enabled

## Setup

1. Clone the repository
2. Open `vibeapp2.xcodeproj` in Xcode 15+
3. Get a free API key from [TMDB](https://www.themoviedb.org/settings/api)
4. Replace `YOUR_TMDB_API_KEY` in `vibeapp2/Networking/APIConfig.swift` with your key
5. Build and run on a simulator or device (iOS 17+)

## Project Structure

```
vibeapp2/
├── vibeapp2App.swift              # App entry point
├── Models/
│   ├── Movie.swift                # Movie data model
│   └── MovieVideo.swift           # Video/trailer data model
├── Networking/
│   ├── APIConfig.swift            # API configuration
│   └── TMDBService.swift          # TMDB API service (actor)
├── ViewModels/
│   ├── MovieListViewModel.swift   # List screen logic
│   └── MovieDetailViewModel.swift # Detail screen logic
├── Views/
│   ├── MovieListView.swift        # Main movie list
│   ├── MovieRowView.swift         # Movie row component
│   ├── MovieDetailView.swift      # Detail with player + synopsis
│   └── YouTubePlayerView.swift    # YouTube embed (WKWebView)
├── Assets.xcassets/               # Asset catalog
└── Preview Content/               # SwiftUI preview assets
```

## License

See [LICENSE](LICENSE) for details.
