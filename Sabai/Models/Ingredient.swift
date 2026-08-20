//  Ingredient.swift
//
//  A herb on the shelf. The identifier is the stable key used by recipes, the
//  drag system and the emoji lookup; the name is display text only, so renaming
//  a herb for the player never breaks a recipe.

import Foundation

struct Ingredient: Identifiable, Hashable {
    let id: String
    let name: String
    let accessibilityLabel: String
}

let allIngredients: [Ingredient] = [
    Ingredient(id: "ginger", name: "Ginger", accessibilityLabel: "Ginger, used for fever"),
    Ingredient(id: "lemongrass", name: "Lemongrass", accessibilityLabel: "Lemongrass, used for fever"),
    Ingredient(id: "kaffirlime", name: "Kaffir Lime", accessibilityLabel: "Kaffir lime, used for fever"),
    Ingredient(id: "turmeric", name: "Turmeric", accessibilityLabel: "Turmeric, used for headache"),
    Ingredient(id: "pandan", name: "Pandan", accessibilityLabel: "Pandan, used for headache"),
    Ingredient(id: "andrographis", name: "Andrographis", accessibilityLabel: "Andrographis, used for stomachache"),
    Ingredient(id: "fingerroot", name: "Fingerroot", accessibilityLabel: "Fingerroot, used for stomachache"),
    Ingredient(id: "lime", name: "Lime", accessibilityLabel: "Lime, used for stomachache")
]

let ingredientsByID: [String: Ingredient] = Dictionary(uniqueKeysWithValues: allIngredients.map { ($0.id, $0) })
