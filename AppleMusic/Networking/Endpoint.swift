//
//  Endpoint.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import Foundation

enum HTTPMethod: String { case GET, POST, PUT, PATCH, DELETE }

struct Endpoint<Response: Decodable> {
    let url: URL
    var method: HTTPMethod = .GET
    var headers: [String: String] = [:]
    var cachePolicy: URLRequest.CachePolicy = .returnCacheDataElseLoad
    var timeout: TimeInterval = 30

    init(url: URL,
         method: HTTPMethod = .GET,
         headers: [String: String] = [:],
         cachePolicy: URLRequest.CachePolicy = .returnCacheDataElseLoad,
         timeout: TimeInterval = 30) {
        self.url = url
        self.method = method
        self.headers = headers
        self.cachePolicy = cachePolicy
        self.timeout = timeout
    }

    func urlRequest() -> URLRequest {
        var req = URLRequest(url: url, cachePolicy: cachePolicy, timeoutInterval: timeout)
        req.httpMethod = method.rawValue
        headers.forEach { req.setValue($0.value, forHTTPHeaderField: $0.key) }
        return req
    }
}

// MARK: - Endpoints

extension Endpoint where Response == AlbumsFeedResponse {
    static var topAlbumsUS: Endpoint {
        guard let url = URL(string: "https://rss.marketingtools.apple.com/api/v2/us/music/most-played/100/albums.json") else {
            preconditionFailure("Invalid URL literal")
        }
        return Endpoint(url: url)
    }
}
