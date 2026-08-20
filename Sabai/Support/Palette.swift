//  Palette.swift
//
//  The whole colour scheme in one place. Every colour in the app comes from here
//  so the earthy green, terracotta and amber stay consistent, and so the scheme
//  can be retuned without hunting through views.

import SwiftUI

enum Palette {
    static let wallDeep = Color(red: 0.13, green: 0.09, blue: 0.06)
    static let wallWarm = Color(red: 0.27, green: 0.17, blue: 0.10)

    static let plankShades: [Color] = [
        Color(red: 0.25, green: 0.16, blue: 0.095),
        Color(red: 0.29, green: 0.19, blue: 0.115),
        Color(red: 0.22, green: 0.14, blue: 0.085),
        Color(red: 0.31, green: 0.20, blue: 0.12),
        Color(red: 0.26, green: 0.17, blue: 0.10)
    ]

    static let wood = Color(red: 0.42, green: 0.27, blue: 0.15)
    static let woodDark = Color(red: 0.26, green: 0.16, blue: 0.085)
    static let woodLight = Color(red: 0.56, green: 0.38, blue: 0.22)

    static let clay = Color(red: 0.60, green: 0.32, blue: 0.19)
    static let clayDark = Color(red: 0.34, green: 0.17, blue: 0.10)
    static let clayLight = Color(red: 0.78, green: 0.47, blue: 0.29)

    static let amber = Color(red: 1.0, green: 0.74, blue: 0.38)
    static let amberDeep = Color(red: 1.0, green: 0.52, blue: 0.16)

    static let parchment = Color(red: 0.93, green: 0.87, blue: 0.71)
    static let parchmentShade = Color(red: 0.84, green: 0.75, blue: 0.57)
    static let ink = Color(red: 0.25, green: 0.16, blue: 0.09)

    static let leaf = Color(red: 0.40, green: 0.50, blue: 0.25)
    static let leafDeep = Color(red: 0.22, green: 0.32, blue: 0.16)
}
