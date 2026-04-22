import Foundation
import Observation

@Observable
final class MovieListViewModel {
    private(set) var movies: [Movie] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    var searchText = ""

    private let service = TMDBService.shared
    private var currentPage = 1
    private var totalPages = 1

    var filteredMovies: [Movie] {
        guard !searchText.isEmpty else { return movies }
        return movies.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    func loadMovies() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        do {
            let response = try await service.fetchNowPlayingMovies(page: currentPage)
            movies.append(contentsOf: response.results)
            totalPages = response.totalPages
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func loadMoreIfNeeded(currentItem: Movie) async {
        guard let lastItem = movies.last,
              lastItem.id == currentItem.id,
              currentPage < totalPages,
              !isLoading else { return }
        currentPage += 1
        await loadMovies()
    }

    func refresh() async {
        movies.removeAll()
        currentPage = 1
        totalPages = 1
        await loadMovies()
    }
}
