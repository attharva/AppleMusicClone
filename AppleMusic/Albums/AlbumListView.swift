//
//  AlbumListView.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import SwiftUI

struct AlbumListView: View {

    @StateObject private var favorites: FavoritesStore
    @StateObject private var vm: AlbumListViewModel
    @Environment(\.colorScheme) private var scheme

    init() {
        let fav = FavoritesStore()
        _favorites = StateObject(wrappedValue: fav)
       
        _vm = StateObject(wrappedValue: AlbumListViewModel(favorites: fav, network: NetworkService()))
    }

    private var favGrad: [Color] {
        scheme == .dark
        ? [Color(red: 1.0, green: 0.45, blue: 0.70),
           Color(red: 1.00, green: 0.30, blue: 0.60)]
        : [Color.pink, Color.red]
    }

    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoading {
                    ProgressView("Loading Albums…")
                } else if let error = vm.errorMessage {
                    VStack(spacing: 12) {
                        Text(error).multilineTextAlignment(.center)
                        Button("Retry") { Task { await vm.load() } }
                            .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else {
                    List {
                        if !vm.albums.isEmpty {
                            Section {
                                Button(action: { vm.showFavoritesOnly.toggle() }) {
                                    HStack(spacing: 10) {
                                        Image(systemName: vm.showFavoritesOnly ? "heart.fill" : "heart")
                                            .font(.title3)
                                            .foregroundStyle(
                                                LinearGradient(colors: favGrad,
                                                               startPoint: .topLeading,
                                                               endPoint: .bottomTrailing)
                                            )

                                        Text("Show favorites only")
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(.primary)

                                        Spacer()

                                        if vm.showFavoritesOnly {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundColor(.green)
                                        }
                                    }
                                    .padding(.vertical, 8)
                                }
                                .buttonStyle(.plain)
                                .listRowBackground(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .fill(Color(uiColor: .secondarySystemBackground))
                                )
                            }
                        }

                        ForEach(vm.displayedAlbums) { album in
                            NavigationLink(value: album) {
                                AlbumRowView(
                                    album: album,
                                    isFavorite: favorites.isFavorite(album.id),
                                    onToggleFavorite: { vm.toggleFavorite(album) }
                                )
                            }
                            .contextMenu {
                                if let url = album.appleMusicURL {
                                    Link(destination: url) {
                                        Label("Open in Music", systemImage: "music.note")
                                    }
                                    ShareLink(item: url) {
                                        Label("Share", systemImage: "square.and.arrow.up")
                                    }
                                }
                                Button {
                                    vm.toggleFavorite(album)
                                } label: {
                                    Label(
                                        favorites.isFavorite(album.id) ? "Unfavorite" : "Favorite",
                                        systemImage: favorites.isFavorite(album.id) ? "heart.slash" : "heart"
                                    )
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Most Played Albums")
            .navigationDestination(for: Album.self) { album in
                AlbumDetailView(
                    album: album,
                    isFavorite: favorites.isFavorite(album.id),
                    onToggleFavorite: { vm.toggleFavorite(album) }
                )
            }
        }
        .task { await vm.load() }
        
        .alert(item: $vm.alert) { alert in
            if let primary = alert.primary {
                return Alert(
                    title: Text(alert.title),
                    message: Text(alert.message),
                    primaryButton: .default(Text(primary.title), action: { primary.action?() }),
                    secondaryButton: .cancel()
                )
            } else {
                return Alert(
                    title: Text(alert.title),
                    message: Text(alert.message),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
}

struct AlbumRowView: View {
    let album: Album
    let isFavorite: Bool
    let onToggleFavorite: () -> Void
    @Environment(\.colorScheme) private var scheme

    private var rowFavGrad: [Color] {
        scheme == .dark
        ? [Color(red: 1.0, green: 0.45, blue: 0.70),
           Color(red: 1.00, green: 0.30, blue: 0.60)]
        : [Color.pink, Color.red]
    }

    var body: some View {
        HStack(spacing: 12) {
            CachedImageView(url: album.artworkURL(width: 200, height: 200))
                .frame(width: 56, height: 56)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(album.name)
                    .font(.headline)
                    .lineLimit(1)
                Text(album.artistName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                if !album.genreNames.isEmpty {
                    Text(album.genreNames)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }

            Spacer()

            Button(action: onToggleFavorite) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(
                        isFavorite
                        ? AnyShapeStyle(
                            LinearGradient(colors: rowFavGrad,
                                           startPoint: .topLeading,
                                           endPoint: .bottomTrailing)
                          )
                        : AnyShapeStyle(.secondary)
                    )
                    .font(.title3)
                    .accessibilityLabel(isFavorite ? "Unfavorite" : "Favorite")
            }
            .buttonStyle(.plain)
        }
        .contentShape(Rectangle())
    }
}

#Preview {
    AlbumListView()
}
