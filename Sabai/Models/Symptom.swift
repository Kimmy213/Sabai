//  Symptom.swift
//
//  Identifies a condition. Kept separate from Recipe so GameState can compare
//  conditions when avoiding two identical patients in a row, without reaching
//  into the recipe itself.

import Foundation

enum Symptom: String {
    case fever
    case headache
    case stomachache
}
