//
//  AppleMusicApp.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import SwiftUI

@main
struct AppleMusicApp: App {
    init() {
       
        URLCache.shared = URLCache(
            memoryCapacity: 50 * 1024 * 1024,
            diskCapacity: 300 * 1024 * 1024,
            diskPath: "AppleTopAlbumsCache"
        )
    }

    var body: some Scene {
        WindowGroup {
            AlbumListView()
        }
    }
}
