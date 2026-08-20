//  Customer.swift
//
//  One patient visit. The face and the phrasing of the clues are chosen when the
//  patient is created rather than when drawn, so they stay fixed while the view
//  redraws. The identifier drives the arrival transition.

import Foundation

struct Customer: Identifiable {
    let id: UUID
    let recipe: Recipe
    let face: String
    let spokenClues: [String]
}
