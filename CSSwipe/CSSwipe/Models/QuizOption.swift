//
//  QuizOption.swift
//  CSSwipe
//
//  A single answer choice for a quiz card.
//

import Foundation

struct QuizOption: Codable, Identifiable {
    let id: UUID
    let text: String
    let isCorrect: Bool
    let explanation: String  // Shown after the user taps this option

    init(id: UUID = UUID(), text: String, isCorrect: Bool, explanation: String) {
        self.id = id
        self.text = text
        self.isCorrect = isCorrect
        self.explanation = explanation
    }
}
