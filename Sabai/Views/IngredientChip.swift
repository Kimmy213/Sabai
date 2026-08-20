//  IngredientChip.swift
//
//  One herb resting in a clay dish. Sized by its container rather than fixed
//  numbers so the same chip works at both layout sizes, and the label wraps and
//  shrinks rather than clipping when the reader enlarges text.

import SwiftUI

struct IngredientChip: View {
    let ingredient: Ingredient
    let size: CGFloat

    @ScaledMetric(relativeTo: .caption) private var textScale: CGFloat = 1

    var body: some View {
        VStack(spacing: size * 0.02) {
            ZStack {
                Ellipse()
                    .fill(
                        LinearGradient(
                            colors: [Palette.clayLight, Palette.clay],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: size * 0.82, height: size * 0.4)
                    .offset(y: size * 0.16)

                Ellipse()
                    .fill(Palette.clayDark.opacity(0.55))
                    .frame(width: size * 0.66, height: size * 0.22)
                    .offset(y: size * 0.09)

                Text(IngredientArt.emoji(for: ingredient.id))
                    .font(.system(size: size * 0.42))
                    .offset(y: -size * 0.02)
                    .shadow(color: .black.opacity(0.35), radius: 1, y: 1)
            }
            .frame(height: size * 0.62)

            Text(ingredient.name)
                .font(.system(size: size * 0.16 * textScale, weight: .medium, design: .serif))
                .foregroundStyle(Palette.parchment.opacity(0.92))
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
        }
        .frame(width: size, height: size)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(ingredient.accessibilityLabel)
    }
}
