//
//  FavoritesStore.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import Foundation

@MainActor
final class FavoritesStore: ObservableObject {
    @Published private(set) var ids: Set<String> = []

    private let key = "favoriteAlbumIDs"
    private let defaults = UserDefaults.standard

    init() {
        if let stored = defaults.array(forKey: key) as? [String] {
            ids = Set(stored)
        }
    }

    func isFavorite(_ id: String) -> Bool { ids.contains(id) }

    func toggle(_ id: String) {
        if ids.contains(id) { ids.remove(id) } else { ids.insert(id) }
        defaults.set(Array(ids), forKey: key)
    }

    func setFavorite(_ id: String, _ makeFavorite: Bool) {
        if makeFavorite { ids.insert(id) } else { ids.remove(id) }
        defaults.set(Array(ids), forKey: key)
    }
}
