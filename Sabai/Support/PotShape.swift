//
//  PotShape.swift
//
//  The clay pot silhouette, drawn as two mirrored cubic curves so it bellies out
//  below the rim and draws in again at the base. It is a Shape rather than an
//  image so the app ships no bitmap assets and stays crisp at any size.
//

import SwiftUI

struct PotShape: Shape {
    func path(in rect: CGRect) -> Path {
        let width = rect.width
        let height = rect.height
        let rimY = height * 0.20
        let baseY = height * 0.94
        let rimInset = width * 0.14
        let baseInset = width * 0.29

        var path = Path()
        path.move(to: CGPoint(x: rimInset, y: rimY))
        path.addCurve(
            to: CGPoint(x: baseInset, y: baseY),
            control1: CGPoint(x: -width * 0.03, y: height * 0.56),
            control2: CGPoint(x: baseInset * 0.52, y: height * 0.89)
        )
        path.addLine(to: CGPoint(x: width - baseInset, y: baseY))
        path.addCurve(
            to: CGPoint(x: width - rimInset, y: rimY),
            control1: CGPoint(x: width - baseInset * 0.52, y: height * 0.89),
            control2: CGPoint(x: width + width * 0.03, y: height * 0.56)
        )
        path.closeSubpath()
        return path
    }
}
