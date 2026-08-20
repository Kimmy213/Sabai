//  StartScreen.swift
//
//  Title card. Deliberately sparse so the drawn room behind it is what the
//  player notices first.

import SwiftUI

struct StartScreen: View {
    let gameState: GameState

    var body: some View {
        VStack(spacing: 26) {
            VStack(spacing: 6) {
                Text("Sabai")
                    .font(.system(.largeTitle, design: .serif).weight(.bold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Palette.amber, Palette.clayLight],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .shadow(color: Palette.amberDeep.opacity(0.55), radius: 16)

                Text("The Village Herbal Healer")
                    .font(.system(.title3, design: .serif))
                    .foregroundStyle(Palette.parchment.opacity(0.78))
                    .tracking(1.5)
            }

            Button {
                gameState.startGame()
            } label: {
                Text("Open Shop")
                    .font(.system(.title3, design: .serif).weight(.semibold))
                    .padding(.horizontal, 46)
                    .padding(.vertical, 15)
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [Palette.clayLight, Palette.clay],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .overlay(Capsule().stroke(Palette.amber.opacity(0.55), lineWidth: 1.5))
                            .shadow(color: Palette.amberDeep.opacity(0.45), radius: 14, y: 4)
                    )
                    .foregroundStyle(Palette.parchment)
            }
            .accessibilityLabel("Start game, open the herbal medicine shop")
        }
    }
}
