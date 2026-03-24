//
//  Difficulty.swift
//  CSSwipe
//
//  Three-tier difficulty system that maps to the beginner-to-advanced
//  progression goal of the app.
//

import SwiftUI

enum Difficulty: String, CaseIterable, Codable {
    case beginner     = "Beginner"
    case intermediate = "Intermediate"
    case advanced     = "Advanced"

    var color: Color {
        switch self {
        case .beginner:     return .green
        case .intermediate: return .yellow
        case .advanced:     return .red
        }
    }

    var icon: String {
        switch self {
        case .beginner:     return "⭐"
        case .intermediate: return "⭐⭐"
        case .advanced:     return "⭐⭐⭐"
        }
    }

    /// XP awarded to the user for completing a card at this level
    var xpValue: Int {
        switch self {
        case .beginner:     return 10
        case .intermediate: return 20
        case .advanced:     return 35
        }
    }
}
