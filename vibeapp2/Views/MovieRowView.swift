import SwiftUI

struct MovieRowView: View {
    let movie: Movie

    var body: some View {
        HStack(spacing: 12) {
            posterImage
            movieInfo
        }
        .padding(.vertical, 4)
    }

    private var posterImage: some View {
        AsyncImage(url: movie.posterURL) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: 80, height: 120)
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 80, height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            case .failure:
                Image(systemName: "film")
                    .font(.largeTitle)
                    .foregroundStyle(.secondary)
                    .frame(width: 80, height: 120)
                    .background(Color(.systemGray5))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            @unknown default:
                EmptyView()
            }
        }
    }

    private var movieInfo: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(movie.title)
                .font(.headline)
                .lineLimit(2)

            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                    .font(.caption)
                Text(movie.ratingText)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Text(movie.formattedReleaseDate)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(movie.overview)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
    }
}

#Preview {
    MovieRowView(movie: Movie(
        id: 1,
        title: "Sample Movie",
        overview: "A great movie about great things happening to great people.",
        posterPath: nil,
        backdropPath: nil,
        releaseDate: "2025-01-15",
        voteAverage: 8.5
    ))
    .padding()
}
