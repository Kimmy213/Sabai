//  ShelfView.swift
//
//  The herb shelf. It carries no gesture of its own: it only reports where each
//  chip sits, through IngredientFramesKey, for the single drag gesture that
//  GameplayScreen owns. See that file for why the gesture lives there.

import SwiftUI

struct ShelfView: View {
    let draggingID: String?
    let chipSize: CGFloat

    private var rows: [[Ingredient]] {
        stride(from: 0, to: allIngredients.count, by: 2).map {
            Array(allIngredients[$0..<min($0 + 2, allIngredients.count)])
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                VStack(spacing: 0) {
                    HStack(spacing: chipSize * 0.16) {
                        ForEach(row) { ingredient in
                            IngredientChip(ingredient: ingredient, size: chipSize)
                                .opacity(draggingID == ingredient.id ? 0.25 : 1)
                                .background(
                                    GeometryReader { proxy in
                                        Color.clear
                                            .preference(
                                                key: IngredientFramesKey.self,
                                                value: [ingredient.id: proxy.frame(in: .global)]
                                            )
                                    }
                                )
                        }
                    }
                    .padding(.horizontal, chipSize * 0.18)

                    board
                }
            }
        }
        .padding(.top, chipSize * 0.16)
        .background(shelfBacking)
    }

    private var board: some View {
        ZStack(alignment: .top) {
            RoundedRectangle(cornerRadius: 2)
                .fill(
                    LinearGradient(
                        colors: [Palette.woodLight, Palette.wood, Palette.woodDark],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(height: chipSize * 0.13)

            Rectangle()
                .fill(Palette.parchment.opacity(0.18))
                .frame(height: 1)
        }
        .shadow(color: .black.opacity(0.5), radius: 3, y: 2)
        .padding(.bottom, chipSize * 0.1)
    }

    private var shelfBacking: some View {
        RoundedRectangle(cornerRadius: chipSize * 0.18)
            .fill(
                LinearGradient(
                    colors: [Palette.woodDark, Color(red: 0.19, green: 0.12, blue: 0.07)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: chipSize * 0.18)
                    .stroke(Palette.wood.opacity(0.8), lineWidth: 2)
            )
            .shadow(color: .black.opacity(0.6), radius: 10, y: 5)
    }
}
