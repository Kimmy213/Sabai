//
//  SymptomClue.swift
//  Sabai
//
//  The deduction puzzle. Each clue below is deliberately shared by exactly two
//  remedies, so no single clue can ever identify one on its own. A patient
//  states two, and only their intersection resolves to a single remedy:
//
//      head heavy and hot  -> fever, headache
//      aching whole body   -> fever, stomachache
//      nausea in waves     -> headache, stomachache
//
//  That is why the player has to cross-reference the book instead of pattern
//  matching a single phrase. Changing these pairings can make a patient
//  ambiguous or unsolvable, so re-check the intersections before editing.
//

import Foundation

struct SymptomClue: Identifiable {
    let id: String
    let bookText: String
    let phrasings: [String]
}

let allClues: [SymptomClue] = [
    SymptomClue(
        id: "heavyHotHead",
        bookText: "Head heavy and hot",
        phrasings: [
            "My head feels heavy, and hot to the touch.",
            "There's a thick, warm pressure behind my forehead.",
            "My head is heavy, and it burns."
        ]
    ),
    SymptomClue(
        id: "achingBody",
        bookText: "Aching through the whole body",
        phrasings: [
            "Every part of me aches.",
            "My whole body is sore, right down to my legs.",
            "I ache all over. I can barely stand."
        ]
    ),
    SymptomClue(
        id: "nauseaWaves",
        bookText: "Nausea arriving in waves",
        phrasings: [
            "Sickness keeps rising in waves.",
            "I feel I'll be sick, then it passes, then it returns.",
            "Waves of nausea keep coming over me."
        ]
    )
]

let cluesByID: [String: SymptomClue] = Dictionary(uniqueKeysWithValues: allClues.map { ($0.id, $0) })

let neutralFaces = ["🧑", "👩", "👨", "👵", "👴", "🧒"]
