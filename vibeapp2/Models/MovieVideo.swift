import Foundation

struct MovieVideoResponse: Codable, Sendable {
    let results: [MovieVideo]
}

struct MovieVideo: Codable, Identifiable, Sendable {
    let id: String
    let key: String
    let name: String
    let site: String
    let type: String

    var isYouTubeTrailer: Bool {
        site == "YouTube" && type == "Trailer"
    }

    var youtubeEmbedURL: URL? {
        guard site == "YouTube" else { return nil }
        return URL(string: "https://www.youtube.com/embed/\(key)?playsinline=1&autoplay=1")
    }

    var thumbnailURL: URL? {
        guard site == "YouTube" else { return nil }
        return URL(string: "https://img.youtube.com/vi/\(key)/hqdefault.jpg")
    }
}
