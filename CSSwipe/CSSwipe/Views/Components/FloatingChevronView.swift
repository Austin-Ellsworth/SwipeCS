//
//  FloatingChevronView.swift
//  CSSwipe
//
//  Replaces the old fixed "next hint" bar with a lightweight floating chevron.
//  On quiz cards it shows a "Swipe up to continue" label after answering.
//

import SwiftUI
import Combine

struct FloatingChevronView: View {

    let isQuiz: Bool

    // Observed so quiz cards can react when the user answers
    @StateObject private var quizState = QuizAnsweredState.shared

    @State private var bounce: CGFloat = 0

    var showContinueNudge: Bool {
        isQuiz && quizState.hasAnswered
    }

    var body: some View {
        VStack(spacing: 4) {
            if showContinueNudge {
                Text("Swipe up to continue")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.white.opacity(0.8))
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            }

            Image(systemName: "chevron.up")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white.opacity(showContinueNudge ? 0.9 : 0.4))
                .offset(y: bounce)
        }
        .animation(.easeInOut(duration: 0.3), value: showContinueNudge)
        .onAppear {
            withAnimation(
                .easeInOut(duration: 0.9)
                .repeatForever(autoreverses: true)
            ) {
                bounce = -6
            }
        }
    }
}

// MARK: - Shared quiz answered state

/// Lightweight observable that QuizCardView writes to when the user taps an answer,
/// so FloatingChevronView (a sibling in the ZStack) can react without prop-drilling.
@MainActor
final class QuizAnsweredState: ObservableObject {
    static let shared = QuizAnsweredState()
    @Published var hasAnswered = false

    func markAnswered() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation { self.hasAnswered = true }
        }
    }

    func reset() {
        hasAnswered = false
    }
}
