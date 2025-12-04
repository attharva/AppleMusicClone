//
//  AlbumsModel.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import Foundation

struct AlbumsFeedResponse: Decodable { let feed: Feed }
struct Feed: Decodable { let results: [Album] }

struct Album: Identifiable, Decodable, Hashable {
    let id: String
    let name: String
    let artistName: String
    let artworkUrl100: String

    let url: String?

    let releaseDate: String?
    let kind: String?
    let artistId: String?
    let artistUrl: String?
    let contentAdvisoryRating: String?
    let genres: [Genre]?

    func artworkURL(width: Int = 200, height: Int = 200) -> URL? {
        let sized = artworkUrl100
            .replacingOccurrences(of: "{w}x{h}", with: "\(width)x\(height)")
            .replacingOccurrences(of: "100x100", with: "\(width)x\(height)")
        return URL(string: sized)
    }

    var appleMusicURL: URL? {
        guard let url else { return nil }
        return URL(string: url)
    }

    var genreNames: String {
        (genres ?? []).map { $0.name }.joined(separator: " • ")
    }
}

struct Genre: Decodable, Hashable {
    let genreId: String
    let name: String
    let url: String
}
