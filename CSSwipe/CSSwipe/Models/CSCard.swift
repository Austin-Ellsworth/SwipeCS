//
//  CSCard.swift
//  CSSwipe
//
//  The core data model. Every card in the feed is a CSCard regardless
//  of its type — the `cardType` field drives which SwiftUI view renders it.
//

import Foundation

struct CSCard: Codable, Identifiable {

    // MARK: - Core fields (all card types)
    let id: UUID
    let topic: Topic
    let difficulty: Difficulty
    let cardType: CardType
    let title: String
    let body: String           // Main explanatory text

    // MARK: - Code card fields
    let codeSnippet: String?   // Raw code string (rendered with monospace + syntax color)
    let codeLanguage: String?  // "swift", "python", "pseudocode", etc.

    // MARK: - Quiz card fields
    let quizOptions: [QuizOption]?  // Answer choices; exactly one should have isCorrect = true

    // MARK: - Analogy / Trivia
    let analogyContext: String?     // "Think of it like..." text for analogy cards
    let triviaSource: String?       // Attribution for trivia facts

    // MARK: - Metadata
    let relatedTopics: [Topic]      // Topics to suggest after this card
    let nextCardHint: String?       // Teaser text shown at bottom edge ("Next: Big-O notation →")

    init(
        id: UUID = UUID(),
        topic: Topic,
        difficulty: Difficulty,
        cardType: CardType,
        title: String,
        body: String,
        codeSnippet: String? = nil,
        codeLanguage: String? = nil,
        quizOptions: [QuizOption]? = nil,
        analogyContext: String? = nil,
        triviaSource: String? = nil,
        relatedTopics: [Topic] = [],
        nextCardHint: String? = nil
    ) {
        self.id = id
        self.topic = topic
        self.difficulty = difficulty
        self.cardType = cardType
        self.title = title
        self.body = body
        self.codeSnippet = codeSnippet
        self.codeLanguage = codeLanguage
        self.quizOptions = quizOptions
        self.analogyContext = analogyContext
        self.triviaSource = triviaSource
        self.relatedTopics = relatedTopics
        self.nextCardHint = nextCardHint
    }
}
