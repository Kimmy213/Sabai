//  CauldronView.swift
//
//  The clay pot, its fire and hearth. The pot is a PotShape rather than an
//  image. Contents are drawn in the order they were added, numbered, because the
//  order is what the player is being judged on.
//
//  This view never measures itself. GameplayScreen measures the drop zone from a
//  separate empty view, because a view whose appearance depends on its own
//  measurement forms a cycle that SwiftUI drops silently.

import SwiftUI

struct CauldronView: View {
    let gameState: GameState
    let isHovering: Bool
    let size: CGFloat

    @State private var pulse = false
    @State private var shakeOffset: CGFloat = 0
    @State private var correctBounce = false
    @State private var showCorrectPop = false
    @State private var emberPhase: CGFloat = 0

    private var glowStrength: CGFloat {
        if pulse { return 1.0 }
        if isHovering { return 0.72 }
        return 0.42
    }

    var body: some View {
        ZStack {
            hearth
            fire

            PotShape()
                .fill(
                    LinearGradient(
                        colors: [Palette.clayLight, Palette.clay, Palette.clayDark],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    PotShape()
                        .stroke(Palette.clayDark.opacity(0.9), lineWidth: size * 0.012)
                )
                .overlay(bellyHighlight)
                .shadow(color: Palette.amberDeep.opacity(glowStrength * 0.8), radius: size * 0.14, y: size * 0.04)

            rim
            contents
        }
        .frame(width: size, height: size)
        .scaleEffect(correctBounce ? 1.06 : (isHovering ? 1.03 : 1))
        .offset(x: shakeOffset)
        .overlay(alignment: .top) {
            if showCorrectPop {
                Text("That's it!")
                    .font(.system(size: size * 0.085, weight: .bold, design: .rounded))
                    .foregroundStyle(Palette.parchment)
                    .padding(.horizontal, size * 0.06)
                    .padding(.vertical, size * 0.03)
                    .background(Capsule().fill(Palette.leafDeep))
                    .offset(y: -size * 0.06)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Clay cauldron, \(gameState.cauldronContents.count) ingredients added")
        .onAppear {
            withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) {
                emberPhase = 1
            }
        }
        .onChange(of: gameState.phase) { _, phase in
            if phase == .success {
                withAnimation(.easeOut(duration: 0.4)) { pulse = true }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    withAnimation { pulse = false }
                }
            } else if phase == .fail {
                runShake()
            }
        }
        .onChange(of: gameState.cauldronContents.count) { oldCount, newCount in
            guard newCount > oldCount, gameState.phase == .playing else { return }
            runCorrectPop()
        }
    }

    private var hearth: some View {
        ZStack {
            Ellipse()
                .fill(
                    LinearGradient(
                        colors: [Palette.woodDark, Palette.wallDeep],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: size * 0.88, height: size * 0.17)
                .offset(y: size * 0.43)

            Ellipse()
                .stroke(Palette.clayDark.opacity(0.7), lineWidth: size * 0.008)
                .frame(width: size * 0.88, height: size * 0.17)
                .offset(y: size * 0.43)
        }
        .shadow(color: .black.opacity(0.65), radius: size * 0.05, y: size * 0.02)
    }

    private var fire: some View {
        ZStack {
            Ellipse()
                .fill(
                    RadialGradient(
                        colors: [Palette.amber.opacity(glowStrength * 0.95), Palette.amberDeep.opacity(glowStrength * 0.45), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: size * 0.46
                    )
                )
                .frame(width: size * 1.05, height: size * 0.62)
                .offset(y: size * 0.3)
                .blendMode(.plusLighter)
                .blur(radius: size * 0.03)

            ForEach(0..<5, id: \.self) { index in
                let offsets: [CGFloat] = [-0.2, -0.1, 0, 0.1, 0.2]
                let heights: [CGFloat] = [0.1, 0.15, 0.17, 0.14, 0.095]
                Flame()
                    .fill(
                        LinearGradient(
                            colors: [Palette.amberDeep, Palette.amber],
                            startPoint: .bottom,
                            endPoint: .top
                        )
                    )
                    .frame(width: size * 0.085, height: size * heights[index])
                    .offset(x: size * offsets[index], y: size * 0.35)
                    .scaleEffect(y: 1 + emberPhase * (index % 2 == 0 ? 0.3 : 0.16), anchor: .bottom)
                    .opacity(0.85 * glowStrength + 0.15)
                    .blur(radius: size * 0.012)
                    .blendMode(.plusLighter)
            }
        }
    }

    private var rim: some View {
        ZStack {
            Ellipse()
                .fill(Palette.clayDark)
                .frame(width: size * 0.74, height: size * 0.19)
                .offset(y: -size * 0.29)

            Ellipse()
                .fill(
                    RadialGradient(
                        colors: [Color.black.opacity(0.95), Palette.clayDark],
                        center: .center,
                        startRadius: 0,
                        endRadius: size * 0.34
                    )
                )
                .frame(width: size * 0.64, height: size * 0.14)
                .offset(y: -size * 0.29)

            Ellipse()
                .stroke(Palette.clayLight.opacity(0.75), lineWidth: size * 0.012)
                .frame(width: size * 0.74, height: size * 0.19)
                .offset(y: -size * 0.29)
        }
    }

    private var bellyHighlight: some View {
        Ellipse()
            .fill(
                LinearGradient(
                    colors: [Palette.clayLight.opacity(0.5), .clear],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .frame(width: size * 0.26, height: size * 0.34)
            .offset(x: -size * 0.19, y: -size * 0.02)
            .blur(radius: size * 0.03)
    }

    private var contents: some View {
        HStack(spacing: size * 0.035) {
            ForEach(Array(gameState.cauldronContents.enumerated()), id: \.offset) { index, id in
                VStack(spacing: 0) {
                    Text(IngredientArt.emoji(for: id))
                        .font(.system(size: size * 0.1))
                    Text("\(index + 1)")
                        .font(.system(size: size * 0.045, weight: .bold))
                        .foregroundStyle(Palette.amber.opacity(0.8))
                }
                .transition(.scale.combined(with: .opacity))
            }
        }
        .offset(y: -size * 0.29)
    }

    private func runCorrectPop() {
        withAnimation(.spring(response: 0.25, dampingFraction: 0.5)) {
            correctBounce = true
            showCorrectPop = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeOut(duration: 0.25)) {
                correctBounce = false
                showCorrectPop = false
            }
        }
    }

    private func runShake() {
        let steps: [CGFloat] = [-10, 10, -8, 8, -4, 4, 0]
        var delay = 0.0
        for step in steps {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                withAnimation(.easeInOut(duration: 0.06)) {
                    shakeOffset = step
                }
            }
            delay += 0.06
        }
    }
}

private struct Flame: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addQuadCurve(
            to: CGPoint(x: rect.midX, y: rect.minY),
            control: CGPoint(x: rect.minX, y: rect.midY)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.midX, y: rect.maxY),
            control: CGPoint(x: rect.maxX, y: rect.midY)
        )
        path.closeSubpath()
        return path
    }
}
