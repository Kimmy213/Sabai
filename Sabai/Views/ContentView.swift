//  ContentView.swift
//
//  Root view. Owns the single GameState and swaps screens on its phase. The
//  apothecary background sits behind every phase so the room never flashes
//  between the start, play and result screens.

import SwiftUI

struct ContentView: View {
    @State private var gameState = GameState()

    var body: some View {
        ZStack {
            ApothecaryBackground()

            switch gameState.phase {
            case .start:
                StartScreen(gameState: gameState)
            case .playing, .success, .fail:
                GameplayScreen(gameState: gameState)
            case .gameOver:
                GameOverScreen(gameState: gameState)
            case .dayComplete:
                DayCompleteScreen(gameState: gameState)
            }
        }
        .persistentSystemOverlays(.hidden)
    }
}
