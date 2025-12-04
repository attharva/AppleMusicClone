//
//  NetworkService.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import Foundation

protocol NetworkServicing {
    func request<T: Decodable>(_ endpoint: Endpoint<T>) async throws -> T
}

struct NetworkService: NetworkServicing {
    private let session: URLSession
    private let decoder: JSONDecoder

    init(session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
    }

    func request<T: Decodable>(_ endpoint: Endpoint<T>) async throws -> T {
        let request = endpoint.urlRequest()

        do {
            let (data, response) = try await session.data(for: request)
            guard let http = response as? HTTPURLResponse else {
                throw APIError.emptyData
            }
            guard (200..<300).contains(http.statusCode) else {
                throw APIError.server(status: http.statusCode)
            }
            guard !data.isEmpty else { throw APIError.emptyData }

            do {
                return try decoder.decode(T.self, from: data)
            } catch {
                throw APIError.decoding(error)
            }
        } catch let urlErr as URLError {
            throw APIError.transport(urlErr)
        } catch {
            throw APIError.unknown(error)
        }
    }
}

