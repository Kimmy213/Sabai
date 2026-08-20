//  Recipe.swift
//
//  A remedy: the condition it treats, the clues that point to it, and the herbs
//  in the order they must be added. The sequence is an ordered array rather than
//  a set because adding the right herbs in the wrong order is a mistake.

import Foundation

struct Recipe: Identifiable {
    let symptom: Symptom
    let label: String
    let clues: [String]
    let sequence: [String]

    var id: String { symptom.rawValue }
}

let allRecipes: [Recipe] = [
    Recipe(
        symptom: .fever,
        label: "Fever",
        clues: ["heavyHotHead", "achingBody"],
        sequence: ["ginger", "lemongrass", "kaffirlime"]
    ),
    Recipe(
        symptom: .headache,
        label: "Headache",
        clues: ["heavyHotHead", "nauseaWaves"],
        sequence: ["turmeric", "pandan"]
    ),
    Recipe(
        symptom: .stomachache,
        label: "Stomachache",
        clues: ["achingBody", "nauseaWaves"],
        sequence: ["andrographis", "fingerroot", "lime"]
    )
]
