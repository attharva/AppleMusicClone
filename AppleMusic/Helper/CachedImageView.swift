//
//  CachedImageView.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import SwiftUI

struct CachedImageView: View {
    let url: URL?
    @StateObject private var loader = ImageLoader()

    var body: some View {
        ZStack {
            switch loader.state {
            case .idle, .loading:
                ProgressView()
                    .tint(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .transition(.opacity)

            case .success(let image):
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .transition(.opacity)

            case .failed:
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(uiColor: .tertiarySystemFill))
                    .overlay(
                        Image(systemName: "photo")
                            .imageScale(.large)
                            .foregroundStyle(.secondary)
                    )
            }
        }
        .onAppear { loader.load(from: url) }
        .onDisappear { loader.cancel() }
    }
}
