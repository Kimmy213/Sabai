//  HUDView.swift
//
//  Status, kept diegetic. Remaining mistakes are three incense sticks that gutter
//  out as they are spent, and takings are a stamped clay coin, rather than
//  symbols borrowed from outside the shop.

import SwiftUI

struct HUDView: View {
    let gameState: GameState
    let horizontalPadding: CGFloat

    @ScaledMetric(relativeTo: .body) private var control: CGFloat = 30

    var body: some View {
        HStack(alignment: .top) {
            HStack(spacing: 12) {
                ForEach(0..<3, id: \.self) { index in
                    IncenseStick(isLit: index < (3 - gameState.fails))
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(3 - gameState.fails) chances remaining")

            Spacer()

            Text(timeString(gameState.timeLeft))
                .font(.system(.title2, design: .serif).weight(.bold))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .foregroundStyle(Palette.parchment)
                .shadow(color: .black.opacity(0.6), radius: 3, y: 1)
                .accessibilityLabel("\(Int(gameState.timeLeft)) seconds remaining")

            Spacer()

            HStack(spacing: 8) {
                ClayCoin()
                Text("\(gameState.tokensServed)")
                    .font(.system(.title3, design: .serif).weight(.bold))
                    .foregroundStyle(Palette.parchment)
                Text("\(gameState.score) pts")
                    .font(.system(.subheadline, design: .serif))
                    .foregroundStyle(Palette.parchment.opacity(0.62))
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Served \(gameState.tokensServed) patients, \(gameState.score) points")

            Button {
                gameState.togglePause()
            } label: {
                Image(systemName: "pause.fill")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(Palette.parchment.opacity(0.9))
                    .frame(width: control, height: control)
                    .background(
                        Circle()
                            .fill(Palette.clay.opacity(0.85))
                            .overlay(Circle().stroke(Palette.clayLight.opacity(0.6), lineWidth: 1))
                    )
            }
            .padding(.leading, 14)
            .accessibilityLabel("Pause game")
        }
        .padding(.horizontal, horizontalPadding)
        .padding(.top, 12)
    }

    private func timeString(_ seconds: Double) -> String {
        let total = Int(seconds.rounded(.up))
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}

private struct IncenseStick: View {
    let isLit: Bool

    @State private var flicker = false

    var body: some View {
        ZStack(alignment: .top) {
            Capsule()
                .fill(isLit ? Palette.wood : Palette.woodDark.opacity(0.55))
                .frame(width: 3, height: 30)
                .offset(y: 6)

            if isLit {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Palette.amber, Palette.amberDeep, .clear],
                            center: .center,
                            startRadius: 0,
                            endRadius: 9
                        )
                    )
                    .frame(width: 16, height: 16)
                    .offset(y: -1)
                    .blendMode(.plusLighter)
                    .scaleEffect(flicker ? 1.15 : 0.9)

                Circle()
                    .fill(Palette.amber)
                    .frame(width: 4, height: 4)
                    .offset(y: 5)
            } else {
                Circle()
                    .fill(Palette.wallDeep)
                    .frame(width: 4, height: 4)
                    .offset(y: 5)
            }
        }
        .frame(width: 18, height: 38)
        .onAppear {
            guard isLit else { return }
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                flicker = true
            }
        }
    }
}

private struct ClayCoin: View {
    var body: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [Palette.clayLight, Palette.clay],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 17, height: 17)
            .overlay(Circle().stroke(Palette.clayDark.opacity(0.8), lineWidth: 1.5))
            .overlay(
                Circle()
                    .fill(Palette.clayDark.opacity(0.5))
                    .frame(width: 5, height: 5)
            )
    }
}
