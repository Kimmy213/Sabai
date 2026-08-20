//
//  IngredientFramesKey.swift
//  Sabai
//
//  Carries each herb's on-screen position up to GameplayScreen, which owns the
//  only drag gesture in the app.
//
//  `reduce` merges rather than assigns on purpose. An earlier version overwrote
//  unconditionally, which let sibling views push empty dictionaries over real
//  measurements and left the drag unable to find anything.
//

import SwiftUI

struct IngredientFramesKey: PreferenceKey {
    static var defaultValue: [String: CGRect] { [:] }

    static func reduce(value: inout [String: CGRect], nextValue: () -> [String: CGRect]) {
        value.merge(nextValue()) { _, new in new }
    }
}
