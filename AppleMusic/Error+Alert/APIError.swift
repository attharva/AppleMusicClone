//
//  APIError.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import Foundation

enum APIError: Error, LocalizedError, Equatable {
    case invalidURL
    case transport(URLError)
    case server(status: Int)
    case emptyData
    case decoding(Error)
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The request URL was invalid."
        case .transport(let err):
            return err.localizedDescription
        case .server(let status):
            return "Server returned status code \(status)."
        case .emptyData:
            return "No data was returned from the server."
        case .decoding:
            return "We couldn’t read the data returned by the server."
        case .unknown(let err):
            return err.localizedDescription
        }
    }

    static func == (lhs: APIError, rhs: APIError) -> Bool {
        switch (lhs, rhs) {
        case (.invalidURL, .invalidURL): return true
        case (.emptyData, .emptyData): return true
        case (.server(let a), .server(let b)): return a == b
        case (.transport(let a), .transport(let b)): return a.code == b.code
        case (.decoding, .decoding): return true
        default: return false
        }
    }
}

