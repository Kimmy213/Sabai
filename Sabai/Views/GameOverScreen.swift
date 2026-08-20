//  GameOverScreen.swift
//
//  Shown when the third mistake is made. Worded gently on purpose: the game is
//  about care, so failure should not read as punishment.

import SwiftUI

struct GameOverScreen: View {
    let gameState: GameState

    var body: some View {
        ResultScreen(
            title: "Tomorrow is a new day",
            subtitle: "\(gameState.tokensServed) patients · \(gameState.score) points",
            buttonTitle: "Try Again",
            buttonAccessibilityLabel: "Try again, open the shop for a new day",
            backgroundColors: [Color(red: 0.1, green: 0.08, blue: 0.08), Color(red: 0.22, green: 0.14, blue: 0.12)],
            action: { gameState.startGame() }
        )
    }
}
