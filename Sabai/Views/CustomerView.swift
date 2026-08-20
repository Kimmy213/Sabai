//  CustomerView.swift
//
//  The patient and what they say. The face is deliberately neutral and carries
//  no illness cue: the clues in the speech bubble are the only evidence, which
//  is what makes the deduction worth doing.

import SwiftUI

struct CustomerView: View {
    let customer: Customer
    let width: CGFloat

    @ScaledMetric(relativeTo: .body) private var textScale: CGFloat = 1

    var body: some View {
        VStack(spacing: 8) {
            Text(customer.face)
                .font(.system(size: width * 0.24))

            VStack(alignment: .leading, spacing: 7) {
                ForEach(customer.spokenClues, id: \.self) { clue in
                    Text(clue)
                        .font(.system(size: max(11, width * 0.072) * textScale))
                        .minimumScaleFactor(0.6)
                        .foregroundStyle(Palette.ink)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 13)
                    .fill(Palette.parchment)
            )
        }
        .frame(width: width)
        .transition(.move(edge: .trailing).combined(with: .opacity))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Patient says: \(customer.spokenClues.joined(separator: " "))")
    }
}
