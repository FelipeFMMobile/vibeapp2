import Foundation

actor TMDBService {
    static let shared = TMDBService()

    private let session: URLSession
    private let decoder: JSONDecoder

    private init() {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        self.session = URLSession(configuration: configuration)
        self.decoder = JSONDecoder()
    }

    func fetchNowPlayingMovies(page: Int = 1) async throws -> MovieResponse {
        guard let url = URL(string: "\(APIConfig.baseURL)/movie/now_playing?api_key=\(APIConfig.apiKey)&page=\(page)&language=en-US") else {
            throw TMDBError.invalidURL
        }
        let (data, response) = try await session.data(from: url)
        try validateResponse(response)
        return try decoder.decode(MovieResponse.self, from: data)
    }

    func fetchMovieVideos(movieId: Int) async throws -> [MovieVideo] {
        guard let url = URL(string: "\(APIConfig.baseURL)/movie/\(movieId)/videos?api_key=\(APIConfig.apiKey)&language=en-US") else {
            throw TMDBError.invalidURL
        }
        let (data, response) = try await session.data(from: url)
        try validateResponse(response)
        let videoResponse = try decoder.decode(MovieVideoResponse.self, from: data)
        return videoResponse.results
    }

    private func validateResponse(_ response: URLResponse) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw TMDBError.invalidResponse
        }
        guard (200...299).contains(httpResponse.statusCode) else {
            throw TMDBError.httpError(statusCode: httpResponse.statusCode)
        }
    }
}

enum TMDBError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingError
    case networkError(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            "Invalid URL"
        case .invalidResponse:
            "Invalid server response"
        case .httpError(let statusCode):
            "Server error (HTTP \(statusCode))"
        case .decodingError:
            "Failed to decode data"
        case .networkError(let error):
            error.localizedDescription
        }
    }
}
