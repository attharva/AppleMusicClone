//
//  AlbumDetailView.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import SwiftUI

struct AlbumDetailView: View {
    let album: Album
    let isFavorite: Bool
    let onToggleFavorite: () -> Void

    @Environment(\.openURL) private var openURL

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                CachedImageView(url: album.artworkURL(width: 1000, height: 1000))
                    .frame(maxWidth: .infinity)
                    .aspectRatio(1, contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                VStack(alignment: .leading, spacing: 8) {
                    Text(album.name).font(.title.bold()).fixedSize(horizontal: false, vertical: true)
                    Text(album.artistName).font(.title3).foregroundStyle(.secondary)

                    if !album.genreNames.isEmpty {
                        Label(album.genreNames, systemImage: "tag").font(.subheadline).foregroundStyle(.secondary)
                    }
                    if let date = album.releaseDate, !date.isEmpty {
                        Label("Released \(date)", systemImage: "calendar").font(.subheadline).foregroundStyle(.secondary)
                    }
                    if let rating = album.contentAdvisoryRating, !rating.isEmpty {
                        Label(rating, systemImage: "hand.raised").font(.subheadline).foregroundStyle(.secondary)
                    }
                    if let kind = album.kind, !kind.isEmpty {
                        Label(kind.capitalized, systemImage: "info.circle").font(.subheadline).foregroundStyle(.secondary)
                    }
                }

                HStack(spacing: 12) {
                    Button(action: onToggleFavorite) {
                        Label(isFavorite ? "Favorited" : "Favorite",
                              systemImage: isFavorite ? "heart.fill" : "heart")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(GradientButtonStyle(colors: [Color.pink, Color.red]))

                    if let url = album.appleMusicURL {
                        Button(action: { openURL(url) }) {
                            Label("Open in Music", systemImage: "arrow.up.right.square")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(GradientButtonStyle(colors: [Color.blue, Color.purple]))
                    }
                }

                if let url = album.appleMusicURL {
                    ShareLink(item: url) {
                        Label("Share", systemImage: "square.and.arrow.up")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(GradientButtonStyle(colors: [Color.orange, Color.pink]))
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                if let url = album.appleMusicURL {
                    ShareLink(item: url) { Image(systemName: "square.and.arrow.up").imageScale(.medium) }
                        .labelStyle(.iconOnly)
                }
                Button(action: onToggleFavorite) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundStyle(isFavorite ? .red : .primary)
                        .imageScale(.medium)
                }
                if let url = album.appleMusicURL {
                    Button(action: { openURL(url) }) {
                        Image(systemName: "arrow.up.right.square").imageScale(.medium)
                    }
                }
            }
        }
    }
}
