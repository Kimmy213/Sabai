//  DayCompleteScreen.swift
//
//  Shown when the day's timer runs out with mistakes to spare.

import SwiftUI

struct DayCompleteScreen: View {
    let gameState: GameState

    var body: some View {
        ResultScreen(
            title: "Shop closed, great work today",
            subtitle: "\(gameState.tokensServed) patients · \(gameState.score) points",
            buttonTitle: "Play Again",
            buttonAccessibilityLabel: "Play again, open the shop for a new day",
            backgroundColors: [Color(red: 0.55, green: 0.28, blue: 0.14), Color(red: 0.85, green: 0.55, blue: 0.28)],
            action: { gameState.startGame() }
        )
    }
}
