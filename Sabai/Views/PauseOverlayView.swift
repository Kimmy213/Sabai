//  PauseOverlayView.swift
//
//  Pause curtain. It covers the play area so the drag gesture underneath cannot
//  be started while the game is stopped.

import SwiftUI

struct PauseOverlayView: View {
    let gameState: GameState

    var body: some View {
        ZStack {
            Color.black.opacity(0.55)
                .ignoresSafeArea()

            VStack(spacing: 22) {
                Text("Paused")
                    .font(.system(.largeTitle, design: .serif).weight(.bold))
                    .foregroundStyle(Color(red: 0.95, green: 0.82, blue: 0.55))

                Text("The shop is resting")
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.75))

                Button {
                    gameState.togglePause()
                } label: {
                    Label("Resume", systemImage: "play.fill")
                        .font(.title2.bold())
                        .padding(.horizontal, 40)
                        .padding(.vertical, 14)
                        .background(Color(red: 0.72, green: 0.4, blue: 0.22))
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                }
                .accessibilityLabel("Resume game")
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.18, green: 0.13, blue: 0.09))
            )
        }
        .transition(.opacity)
    }
}
