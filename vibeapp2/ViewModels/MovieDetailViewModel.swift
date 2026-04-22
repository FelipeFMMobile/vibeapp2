import Foundation
import Observation

@Observable
final class MovieDetailViewModel {
    let movie: Movie
    private(set) var trailers: [MovieVideo] = []
    private(set) var selectedTrailer: MovieVideo?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let service = TMDBService.shared

    init(movie: Movie) {
        self.movie = movie
    }

    func loadTrailers() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil

        do {
            let videos = try await service.fetchMovieVideos(movieId: movie.id)
            trailers = videos.filter { $0.site == "YouTube" }
            selectedTrailer = trailers.first(where: { $0.isYouTubeTrailer }) ?? trailers.first
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func selectTrailer(_ trailer: MovieVideo) {
        selectedTrailer = trailer
    }
}
