//
//  HapticManager.swift
//  CSSwipe
//
//  Centralizes all haptic feedback so it's easy to tune or disable.
//

import UIKit

enum HapticManager {

    // Light tap — card swipe, bookmark
    static func light() {
        let gen = UIImpactFeedbackGenerator(style: .light)
        gen.prepare()
        gen.impactOccurred()
    }

    // Medium tap — quiz answer selected
    static func medium() {
        let gen = UIImpactFeedbackGenerator(style: .medium)
        gen.prepare()
        gen.impactOccurred()
    }

    // Success pattern — correct quiz answer, daily goal met
    static func success() {
        let gen = UINotificationFeedbackGenerator()
        gen.prepare()
        gen.notificationOccurred(.success)
    }

    // Error pattern — wrong quiz answer
    static func error() {
        let gen = UINotificationFeedbackGenerator()
        gen.prepare()
        gen.notificationOccurred(.error)
    }

    // Warning — e.g. reaching end of feed
    static func warning() {
        let gen = UINotificationFeedbackGenerator()
        gen.prepare()
        gen.notificationOccurred(.warning)
    }
}
