//
//  GameState.swift
//  Sabai
//
//  The single source of truth for a play session. Every rule the game has lives
//  here, so the views stay purely presentational: they read this state and call
//  these methods, and hold no game logic of their own.
//

import Foundation
import Observation

enum GamePhase: Equatable {
    case start
    case playing
    case success
    case fail
    case gameOver
    case dayComplete
}

/// Drives one day in the shop.
///
/// Marked `@MainActor` because the repeating timer fires on a background queue
/// and every property here feeds SwiftUI, so all mutation is funnelled onto the
/// main actor rather than guarded case by case.
@Observable
@MainActor
final class GameState {
    var phase: GamePhase = .start
    var timeLeft: Double = 180
    var fails: Int = 0
    var tokensServed: Int = 0
    var score: Int = 0
    var currentCustomer: Customer?
    var cauldronContents: [String] = []
    var isPaused: Bool = false

    private var masterTimer: Timer?
    private var lastSymptom: Symptom?

    func startGame() {
        masterTimer?.invalidate()
        phase = .playing
        timeLeft = 180
        fails = 0
        tokensServed = 0
        score = 0
        cauldronContents = []
        isPaused = false
        lastSymptom = nil
        startMasterTimer()
        spawnCustomer()
    }

    func togglePause() {
        guard phase == .playing else { return }
        isPaused.toggle()
    }

    /// Adds a herb to the pot, or fails the patient.
    ///
    /// Order is part of the puzzle, so this compares the dropped herb against
    /// the single next step of the recipe rather than testing membership of the
    /// whole set. Anything out of sequence is a mistake, which is what makes the
    /// recipe book worth reading.
    func dropIngredient(_ ingredientID: String) {
        guard phase == .playing, !isPaused, let recipe = currentCustomer?.recipe else { return }
        let step = cauldronContents.count
        guard step < recipe.sequence.count, recipe.sequence[step] == ingredientID else {
            handleFail()
            return
        }
        cauldronContents.append(ingredientID)
        if cauldronContents.count == recipe.sequence.count {
            handleSuccess()
        }
    }

    private func startMasterTimer() {
        masterTimer?.invalidate()
        masterTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                self.tickMaster()
            }
        }
    }

    private func tickMaster() {
        guard !isPaused else { return }
        guard phase == .playing || phase == .success || phase == .fail else { return }
        timeLeft = max(0, timeLeft - 0.1)
        if timeLeft <= 0 {
            endDay(win: true)
        }
    }

    /// Brings in the next patient, never repeating the previous ailment twice in
    /// a row, and picks one random phrasing per clue so the same condition reads
    /// differently from patient to patient.
    private func spawnCustomer() {
        guard phase != .gameOver, phase != .dayComplete else { return }
        cauldronContents = []
        let candidates = lastSymptom.map { symptom in allRecipes.filter { $0.symptom != symptom } } ?? allRecipes
        let recipe = candidates.randomElement() ?? allRecipes[0]
        lastSymptom = recipe.symptom
        currentCustomer = Customer(
            id: UUID(),
            recipe: recipe,
            face: neutralFaces.randomElement() ?? "🧑",
            spokenClues: recipe.clues.compactMap { cluesByID[$0]?.phrasings.randomElement() }.shuffled()
        )
        phase = .playing
    }

    private func handleSuccess() {
        phase = .success
        tokensServed += 1
        score += 10
        advance(after: 1.2)
    }

    private func handleFail() {
        fails += 1
        phase = .fail
        advance(after: 1.2, isThirdFail: fails >= 3)
    }

    private func advance(after delay: Double, isThirdFail: Bool = false) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            guard let self else { return }
            if isThirdFail {
                self.endDay(win: false)
            } else {
                self.spawnCustomer()
            }
        }
    }

    private func endDay(win: Bool) {
        guard phase != .gameOver, phase != .dayComplete else { return }
        masterTimer?.invalidate()
        isPaused = false
        currentCustomer = nil
        phase = win ? .dayComplete : .gameOver
    }
}
