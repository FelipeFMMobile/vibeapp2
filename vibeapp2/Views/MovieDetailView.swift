import SwiftUI

struct MovieDetailView: View {
    @State var viewModel: MovieDetailViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                trailerPlayer
                movieHeader
                synopsisSection
                trailersListSection
            }
        }
        .navigationTitle(viewModel.movie.title)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadTrailers()
        }
    }

    @ViewBuilder
    private var trailerPlayer: some View {
        if viewModel.isLoading {
            playerPlaceholder {
                ProgressView()
                    .scaleEffect(1.2)
            }
        } else if let trailer = viewModel.selectedTrailer {
            YouTubePlayerView(videoURL: trailer.youtubeEmbedURL)
                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)
        } else if viewModel.errorMessage != nil {
            playerPlaceholder {
                VStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.title)
                    Text("Failed to load trailer")
                        .font(.caption)
                }
                .foregroundStyle(.secondary)
            }
        } else {
            playerPlaceholder {
                VStack(spacing: 8) {
                    Image(systemName: "play.slash")
                        .font(.title)
                    Text("No trailer available")
                        .font(.caption)
                }
                .foregroundStyle(.secondary)
            }
        }
    }

    private func playerPlaceholder<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .frame(maxWidth: .infinity)
            .frame(height: 220)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal)
    }

    private var movieHeader: some View {
        HStack(alignment: .top, spacing: 16) {
            AsyncImage(url: viewModel.movie.posterURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 100, height: 150)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .shadow(radius: 4)
                default:
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(.systemGray5))
                        .frame(width: 100, height: 150)
                        .overlay {
                            Image(systemName: "film")
                                .font(.title)
                                .foregroundStyle(.secondary)
                        }
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(viewModel.movie.title)
                    .font(.title2)
                    .fontWeight(.bold)

                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    Text(viewModel.movie.ratingText)
                        .fontWeight(.semibold)
                    Text("/ 10")
                        .foregroundStyle(.secondary)
                }
                .font(.subheadline)

                Label(viewModel.movie.formattedReleaseDate, systemImage: "calendar")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.horizontal)
    }

    private var synopsisSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Synopsis")
                .font(.title3)
                .fontWeight(.bold)

            Text(viewModel.movie.overview)
                .font(.body)
                .foregroundStyle(.secondary)
                .lineSpacing(4)
        }
        .padding(.horizontal)
    }

    @ViewBuilder
    private var trailersListSection: some View {
        if viewModel.trailers.count > 1 {
            VStack(alignment: .leading, spacing: 12) {
                Text("More Trailers")
                    .font(.title3)
                    .fontWeight(.bold)
                    .padding(.horizontal)

                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 12) {
                        ForEach(viewModel.trailers) { trailer in
                            trailerCard(trailer)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }

    private func trailerCard(_ trailer: MovieVideo) -> some View {
        Button {
            viewModel.selectTrailer(trailer)
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                AsyncImage(url: trailer.thumbnailURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(16 / 9, contentMode: .fill)
                            .frame(width: 200, height: 112)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    default:
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(.systemGray5))
                            .frame(width: 200, height: 112)
                            .overlay {
                                Image(systemName: "play.circle")
                                    .font(.title)
                                    .foregroundStyle(.secondary)
                            }
                    }
                }
                .overlay {
                    if viewModel.selectedTrailer?.id == trailer.id {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.blue, lineWidth: 3)
                            .frame(width: 200, height: 112)
                    }
                }

                Text(trailer.name)
                    .font(.caption)
                    .lineLimit(1)
                    .foregroundStyle(.primary)
                    .frame(width: 200, alignment: .leading)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        MovieDetailView(viewModel: MovieDetailViewModel(movie: Movie(
            id: 1,
            title: "Sample Movie",
            overview: "A great movie about great things happening to great people in a great world.",
            posterPath: nil,
            backdropPath: nil,
            releaseDate: "2025-01-15",
            voteAverage: 8.5
        )))
    }
}
