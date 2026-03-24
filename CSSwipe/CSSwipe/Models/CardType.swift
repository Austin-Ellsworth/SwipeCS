//
//  CardType.swift
//  CSSwipe
//
//  Defines the visual/interactive format each card takes in the feed.
//

enum CardType: String, Codable {
    case concept  = "concept"   // Text explanation + optional analogy
    case code     = "code"      // Syntax-highlighted code snippet + explanation
    case quiz     = "quiz"      // Multiple-choice question with feedback
    case analogy  = "analogy"   // Real-world metaphor for an abstract idea
    case trivia   = "trivia"    // Fun CS history / did-you-know fact
}
