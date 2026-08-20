//  ResultScreen.swift
//
//  Shared end-of-day screen. Game over and day complete differ only in wording
//  and colour, so both configure this one view rather than duplicating it.

import SwiftUI

struct ResultScreen: View {
    let title: String
    let subtitle: String
    let buttonTitle: String
    let buttonAccessibilityLabel: String
    let backgroundColors: [Color]
    let action: () -> Void

    var body: some View {
        ZStack {
            LinearGradient(colors: backgroundColors, startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text(title)
                    .font(.system(.largeTitle, design: .serif).weight(.bold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                Text(subtitle)
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.85))
                Button(action: action) {
                    Text(buttonTitle)
                        .font(.title2.bold())
                        .padding(.horizontal, 40)
                        .padding(.vertical, 16)
                        .background(Color.white.opacity(0.2))
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                }
                .accessibilityLabel(buttonAccessibilityLabel)
            }
            .padding()
        }
    }
}
