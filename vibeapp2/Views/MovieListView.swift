import SwiftUI

struct MovieListView: View {
    @State private var viewModel = MovieListViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.movies.isEmpty {
                    loadingView
                } else if let errorMessage = viewModel.errorMessage, viewModel.movies.isEmpty {
                    errorView(message: errorMessage)
                } else {
                    movieListContent
                }
            }
            .navigationTitle("Now Playing")
            .searchable(text: $viewModel.searchText, prompt: "Search movies")
            .refreshable {
                await viewModel.refresh()
            }
        }
        .task {
            await viewModel.loadMovies()
        }
    }

    private var movieListContent: some View {
        List(viewModel.filteredMovies) { movie in
            NavigationLink(value: movie) {
                MovieRowView(movie: movie)
            }
            .task {
                await viewModel.loadMoreIfNeeded(currentItem: movie)
            }
        }
        .listStyle(.plain)
        .navigationDestination(for: Movie.self) { movie in
            MovieDetailView(viewModel: MovieDetailViewModel(movie: movie))
        }
        .overlay {
            if viewModel.isLoading && !viewModel.movies.isEmpty {
                VStack {
                    Spacer()
                    ProgressView()
                        .padding()
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                    Spacer().frame(height: 20)
                }
            }
        }
    }

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            Text("Loading movies...")
                .foregroundStyle(.secondary)
        }
    }

    private func errorView(message: String) -> some View {
        ContentUnavailableView {
            Label("Unable to Load", systemImage: "exclamationmark.triangle")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again") {
                Task {
                    await viewModel.refresh()
                }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    MovieListView()
}
