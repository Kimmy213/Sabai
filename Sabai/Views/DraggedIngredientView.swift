//  DraggedIngredientView.swift
//
//  The herb that follows the finger during a drag. Hit testing is disabled where
//  it is placed, so it never intercepts the drop it is part of.

import SwiftUI

struct DraggedIngredientView: View {
    let ingredient: Ingredient

    var body: some View {
        Text(IngredientArt.emoji(for: ingredient.id))
            .font(.system(size: 40))
            .padding(11)
            .background(
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Palette.clayLight, Palette.clay],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(Circle().stroke(Palette.amber.opacity(0.65), lineWidth: 2))
            )
            .shadow(color: .black.opacity(0.6), radius: 10, y: 4)
    }
}
