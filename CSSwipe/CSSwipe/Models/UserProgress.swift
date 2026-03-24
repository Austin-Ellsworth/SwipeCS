//
//  UserProgress.swift
//  CSSwipe
//
//  Tracks everything related to the learner's journey — XP, streaks,
//  bookmarks, and which cards have been seen.
//

import Foundation

struct UserProgress: Codable {

    // MARK: - XP & Level
    var totalXP: Int = 0
    var level: Int { max(1, totalXP / 100) }   // Simple formula: level up every 100 XP

    // MARK: - Streak
    var currentStreak: Int = 0
    var longestStreak: Int = 0
    var lastStudyDate: Date?

    // MARK: - Daily Goal
    var dailyCardGoal: Int = 10
    var cardsSwipedToday: Int = 0

    // MARK: - Cards
    var seenCardIDs: Set<UUID> = []
    var bookmarkedCardIDs: Set<UUID> = []
    var correctQuizIDs: Set<UUID> = []

    // MARK: - Computed helpers
    var dailyGoalMet: Bool { cardsSwipedToday >= dailyCardGoal }
    var bookmarkedCount: Int { bookmarkedCardIDs.count }

    // MARK: - Mutations

    mutating func markSeen(_ card: CSCard) {
        guard !seenCardIDs.contains(card.id) else { return }
        seenCardIDs.insert(card.id)
        totalXP += card.difficulty.xpValue
        cardsSwipedToday += 1
    }

    mutating func toggleBookmark(_ card: CSCard) {
        if bookmarkedCardIDs.contains(card.id) {
            bookmarkedCardIDs.remove(card.id)
        } else {
            bookmarkedCardIDs.insert(card.id)
        }
    }

    mutating func markQuizCorrect(_ card: CSCard) {
        guard !correctQuizIDs.contains(card.id) else { return }
        correctQuizIDs.insert(card.id)
        totalXP += card.difficulty.xpValue  // Bonus XP for correct quiz answers
    }

    mutating func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let last = lastStudyDate {
            let lastDay = calendar.startOfDay(for: last)
            let diff = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0
            if diff == 1 {
                currentStreak += 1
            } else if diff > 1 {
                currentStreak = 1
            }
            // diff == 0 means already studied today; streak unchanged
        } else {
            currentStreak = 1
        }

        longestStreak = max(longestStreak, currentStreak)
        lastStudyDate = today
    }

    mutating func resetDailyCount() {
        cardsSwipedToday = 0
    }
}
