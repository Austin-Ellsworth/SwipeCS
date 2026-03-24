//
//  ProgressViewModel.swift
//  CSSwipe
//
//  Owns all user progress state and persists it to UserDefaults.
//  Shared across the app via the environment.
//

import SwiftUI
import Combine

@MainActor
final class ProgressViewModel: ObservableObject {

    // MARK: - Published state
    @Published var progress: UserProgress {
        didSet { save() }
    }

    // MARK: - Persistence key
    private let storageKey = "csswipe.userProgress"

    // MARK: - Init
    init() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let saved = try? JSONDecoder().decode(UserProgress.self, from: data) {
            progress = saved
        } else {
            progress = UserProgress()
        }
    }

    // MARK: - Actions

    func markSeen(_ card: CSCard) {
        progress.markSeen(card)
        progress.updateStreak()
    }

    func toggleBookmark(_ card: CSCard) {
        progress.toggleBookmark(card)
    }

    func markQuizCorrect(_ card: CSCard) {
        progress.markQuizCorrect(card)
    }

    func resetDailyCount() {
        progress.resetDailyCount()
    }

    // MARK: - Computed helpers for Views

    var xpDisplay: String { "\(progress.totalXP) XP" }
    var levelDisplay: String { "Level \(progress.level)" }
    var streakDisplay: String { "\(progress.currentStreak) day streak 🔥" }

    var dailyProgressFraction: Double {
        guard progress.dailyCardGoal > 0 else { return 0 }
        return min(1.0, Double(progress.cardsSwipedToday) / Double(progress.dailyCardGoal))
    }

    var xpToNextLevel: Int {
        let nextLevelXP = progress.level * 100
        return max(0, nextLevelXP - progress.totalXP)
    }

    var xpFractionToNextLevel: Double {
        let base = (progress.level - 1) * 100
        let cap  = progress.level * 100
        let range = Double(cap - base)
        let current = Double(progress.totalXP - base)
        return range > 0 ? min(1.0, current / range) : 1.0
    }

    // MARK: - Persistence

    private func save() {
        guard let data = try? JSONEncoder().encode(progress) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
