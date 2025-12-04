//
//  ImageLoader.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import Foundation
import UIKit

@MainActor
final class ImageLoader: ObservableObject {
    enum State { case idle, loading, success(UIImage), failed }

    @Published private(set) var state: State = .idle
    private var task: Task<Void, Never>?

    func load(from url: URL?) {
        guard let url else { state = .failed; return }
        task?.cancel()
        state = .loading

        task = Task {
            let request = URLRequest(url: url, cachePolicy: .returnCacheDataElseLoad, timeoutInterval: 30)

            if let cached = URLCache.shared.cachedResponse(for: request),
               let image = UIImage(data: cached.data) {
                state = .success(image)
                return
            }

            do {
                let (data, response) = try await URLSession.shared.data(for: request)
                guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode),
                      let image = UIImage(data: data) else {
                    state = .failed
                    return
                }
                let cached = CachedURLResponse(response: response, data: data)
                URLCache.shared.storeCachedResponse(cached, for: request)
                state = .success(image)
            } catch {
                state = .failed
            }
        }
    }

    func cancel() { task?.cancel() }
}

