//
//  GradientButtonStyle.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import SwiftUI

struct GradientButtonStyle: ButtonStyle {
    @Environment(\.colorScheme) private var scheme

    var colorsLight: [Color]
    var colorsDark:  [Color]

    init(colorsLight: [Color]? = nil, colorsDark: [Color]? = nil) {
        self.colorsLight = colorsLight ?? [
            Color(red: 1.0, green: 0.35, blue: 0.60),
            Color(red: 0.95, green: 0.20, blue: 0.50)
        ]
        self.colorsDark  = colorsDark  ?? [
            Color(red: 1.0, green: 0.45, blue: 0.70),
            Color(red: 1.00, green: 0.30, blue: 0.60)
        ]
    }

    init(colors: [Color]) {
        self.colorsLight = colors
        self.colorsDark = colors
    }

    func makeBody(configuration: Configuration) -> some View {
        let colors = scheme == .dark ? colorsDark : colorsLight

        return configuration.label
            .font(.headline)
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                LinearGradient(colors: colors,
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
            )
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .shadow(color: .black.opacity(scheme == .dark ? 0.35 : 0.15), radius: 6, x: 0, y: 3)
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}
