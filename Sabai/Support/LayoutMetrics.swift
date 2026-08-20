//
//  LayoutMetrics.swift
//
//  One place to size the play area, so the same scene fits every display.
//
//  Sizes are derived continuously from the width on offer rather than chosen
//  from a couple of fixed tiers. Two tiers sized the iPad from the same numbers
//  as a large iPhone, which left the shop marooned in the middle of a much
//  bigger screen; a formula also covers the iPad sizes in between without
//  anyone having to add a case for each one.
//
//  The counter's share of the height lives here too. The play row is padded to
//  land on the counter's top edge, so the two have to come from the same figure
//  or the shop's contents float above its own counter.
//

import CoreGraphics

struct LayoutMetrics {
    let chip: CGFloat
    let cauldron: CGFloat
    let customer: CGFloat
    let book: CGFloat
    let spacing: CGFloat
    let padding: CGFloat

    /// Width the row occupies when scale is 1, used to keep the scale honest.
    private static let referenceRowWidth: CGFloat = 1095

    /// Clamped so a very narrow screen cannot shrink the herbs past the point of
    /// being tappable, and a very wide one cannot inflate the shop into a poster.
    private static let scaleRange: ClosedRange<CGFloat> = 0.60...1.32

    static func fitting(width: CGFloat) -> LayoutMetrics {
        let scale = min(max(width / referenceRowWidth, scaleRange.lowerBound), scaleRange.upperBound)
        return LayoutMetrics(
            chip: 58 * scale,
            cauldron: 228 * scale,
            customer: 196 * scale,
            book: 342 * scale,
            spacing: max(12, 22 * scale),
            padding: max(12, 24 * scale)
        )
    }

    /// How much of the screen's height the counter occupies. Taller where there
    /// is height to spare, because a counter scaled for a phone leaves an
    /// expanse of bare wall above the shop on an iPad.
    static func counterFraction(height: CGFloat) -> CGFloat {
        height >= 700 ? 0.30 : 0.20
    }

    /// How far the drying herbs hang down the wall. On a tall screen they reach
    /// most of the way to the shelves, so the space above the counter reads as
    /// more of the shop rather than as an empty room.
    static func hangingHerbFraction(height: CGFloat) -> CGFloat {
        height >= 700 ? 0.36 : 0.20
    }

    /// Where the play row's feet sit: slightly above the counter's own share, so
    /// the shelf and pot rest on the surface rather than hovering over it.
    static func rowBottomFraction(height: CGFloat) -> CGFloat {
        counterFraction(height: height) - 0.03
    }
}
