//
//  AlbumListViewModel.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import Foundation

@MainActor
final class AlbumListViewModel: ObservableObject {
    @Published var albums: [Album] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var showFavoritesOnly = false
    @Published var alert: AppAlert?

    let favorites: FavoritesStore
    private let network: NetworkServicing

    init(favorites: FavoritesStore, network: NetworkServicing = NetworkService()) {
        self.favorites = favorites
        self.network = network
    }

    var displayedAlbums: [Album] {
        showFavoritesOnly ? albums.filter { favorites.isFavorite($0.id) } : albums
    }

    func load() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let response: AlbumsFeedResponse = try await network.request(.topAlbumsUS)
            albums = response.feed.results
        } catch {
        
            self.errorMessage = (error as? LocalizedError)?.errorDescription ?? "Failed to load albums."
            self.alert = AppAlert.fromError(error) { [weak self] in
                Task { await self?.load() }
            }
        }
    }

    func toggleFavorite(_ album: Album) { favorites.toggle(album.id) }
}
