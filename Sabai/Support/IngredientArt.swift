//  IngredientArt.swift
//
//  Maps a herb identifier to its emoji. Emoji are font glyphs rather than image
//  files, so the app still bundles no bitmap assets. A drawn vector set was
//  tried and dropped: it read poorly at the size the shelf chips allow.

import Foundation

enum IngredientArt {
    static func emoji(for id: String) -> String {
        switch id {
        case "ginger": return "🫚"
        case "lemongrass": return "🌾"
        case "kaffirlime": return "🍋"
        case "turmeric": return "🟡"
        case "pandan": return "🌿"
        case "andrographis": return "🍃"
        case "fingerroot": return "🫛"
        case "lime": return "🍈"
        default: return "🌱"
        }
    }
}
