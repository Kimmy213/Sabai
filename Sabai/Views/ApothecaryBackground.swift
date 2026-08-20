//  ApothecaryBackground.swift
//
//  The room, drawn rather than imported: a plank wall with seams and grain, an
//  amber pool over the workspace, a vignette, hanging herb bunches and the lit
//  counter everything stands on. Canvas is used for the repeated plank and leaf
//  work so hundreds of strokes cost one view rather than one view each.

import SwiftUI

struct ApothecaryBackground: View {
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size

            ZStack {
                Canvas { context, canvasSize in
                    let plankWidth: CGFloat = 54
                    var x: CGFloat = 0
                    var index = 0
                    while x < canvasSize.width {
                        let rect = CGRect(x: x, y: 0, width: plankWidth, height: canvasSize.height)
                        context.fill(
                            Path(rect),
                            with: .color(Palette.plankShades[index % Palette.plankShades.count])
                        )
                        var seam = Path()
                        seam.move(to: CGPoint(x: x, y: 0))
                        seam.addLine(to: CGPoint(x: x, y: canvasSize.height))
                        context.stroke(seam, with: .color(.black.opacity(0.28)), lineWidth: 1.5)

                        var grain = Path()
                        grain.move(to: CGPoint(x: x + plankWidth * 0.42, y: 0))
                        grain.addLine(to: CGPoint(x: x + plankWidth * 0.5, y: canvasSize.height))
                        context.stroke(grain, with: .color(.black.opacity(0.07)), lineWidth: 1)

                        x += plankWidth
                        index += 1
                    }
                }

                RadialGradient(
                    colors: [Palette.amberDeep.opacity(0.32), .clear],
                    center: .center,
                    startRadius: 0,
                    endRadius: max(size.width, size.height) * 0.46
                )
                .blendMode(.plusLighter)

                RadialGradient(
                    colors: [.clear, Palette.wallDeep.opacity(0.86)],
                    center: .center,
                    startRadius: min(size.width, size.height) * 0.28,
                    endRadius: max(size.width, size.height) * 0.78
                )

                HangingHerbs()
                    .frame(height: size.height * LayoutMetrics.hangingHerbFraction(height: size.height))
                    .frame(maxHeight: .infinity, alignment: .top)
                    .opacity(0.72)

                Counter()
                    .frame(height: size.height * LayoutMetrics.counterFraction(height: size.height))
                    .frame(maxHeight: .infinity, alignment: .bottom)
            }
        }
        .ignoresSafeArea()
    }
}

private struct Counter: View {
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let surfaceHeight = size.height * 0.22

            VStack(spacing: 0) {
                LinearGradient(
                    colors: [Palette.woodLight, Palette.wood],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: surfaceHeight)
                .overlay(
                    RadialGradient(
                        colors: [Palette.amber.opacity(0.55), .clear],
                        center: .center,
                        startRadius: 0,
                        endRadius: size.width * 0.38
                    )
                    .blendMode(.plusLighter)
                )
                .overlay(alignment: .top) {
                    Rectangle()
                        .fill(Palette.amber.opacity(0.45))
                        .frame(height: 2)
                }

                Canvas { context, canvasSize in
                    context.fill(
                        Path(CGRect(origin: .zero, size: canvasSize)),
                        with: .linearGradient(
                            Gradient(colors: [Palette.wood, Palette.woodDark]),
                            startPoint: .zero,
                            endPoint: CGPoint(x: 0, y: canvasSize.height)
                        )
                    )
                    var x: CGFloat = 0
                    while x < canvasSize.width {
                        var seam = Path()
                        seam.move(to: CGPoint(x: x, y: 0))
                        seam.addLine(to: CGPoint(x: x, y: canvasSize.height))
                        context.stroke(seam, with: .color(.black.opacity(0.3)), lineWidth: 1.2)
                        x += 78
                    }
                }
                .overlay(
                    RadialGradient(
                        colors: [Palette.amberDeep.opacity(0.4), .clear],
                        center: .top,
                        startRadius: 0,
                        endRadius: size.width * 0.42
                    )
                    .blendMode(.plusLighter)
                )
            }
            .shadow(color: .black.opacity(0.7), radius: 12, y: -6)
        }
    }
}

private struct HangingHerbs: View {
    var body: some View {
        Canvas { context, size in
            let count = max(5, Int(size.width / 108))
            for index in 0..<count {
                let stemX = size.width * (CGFloat(index) + 0.5) / CGFloat(count)
                let drop = size.height * (index % 2 == 0 ? 0.86 : 0.62)

                var cord = Path()
                cord.move(to: CGPoint(x: stemX, y: 0))
                cord.addLine(to: CGPoint(x: stemX, y: drop * 0.42))
                context.stroke(cord, with: .color(Palette.woodDark.opacity(0.9)), lineWidth: 1.6)

                for side in [-1.0, 1.0] {
                    for leafIndex in 0..<4 {
                        let alongStem = CGFloat(leafIndex) / 3
                        let originY = drop * (0.42 + alongStem * 0.5)
                        var leaf = Path()
                        leaf.move(to: CGPoint(x: stemX, y: originY))
                        leaf.addQuadCurve(
                            to: CGPoint(x: stemX + CGFloat(side) * 16, y: originY + 20),
                            control: CGPoint(x: stemX + CGFloat(side) * 20, y: originY + 2)
                        )
                        leaf.addQuadCurve(
                            to: CGPoint(x: stemX, y: originY),
                            control: CGPoint(x: stemX + CGFloat(side) * 5, y: originY + 11)
                        )
                        context.fill(leaf, with: .color(leafIndex % 2 == 0 ? Palette.leafDeep : Palette.leaf))
                    }
                }
            }
        }
    }
}
