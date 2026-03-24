//
//  QuizViewModel.swift
//  CSSwipe
//
//  Manages the interactive state of a single quiz card:
//  which option the user tapped and whether to show feedback.
//

import SwiftUI
import Combine

@MainActor
final class QuizViewModel: ObservableObject {


    // MARK: - Published state
    @Published var selectedOptionID: UUID? = nil
    @Published var showFeedback: Bool = false

    // MARK: - Derived

    var hasAnswered: Bool { selectedOptionID != nil }

    func isSelected(_ option: QuizOption) -> Bool {
        selectedOptionID == option.id
    }

    func optionState(_ option: QuizOption) -> OptionState {
        guard showFeedback else {
            return isSelected(option) ? .selected : .idle
        }
        if option.isCorrect { return .correct }
        if isSelected(option) && !option.isCorrect { return .wrong }
        return .idle
    }

    // MARK: - Actions

    func select(_ option: QuizOption) {
        guard !hasAnswered else { return }
        selectedOptionID = option.id
        option.isCorrect ? HapticManager.success() : HapticManager.error()
        withAnimation(.easeInOut(duration: 0.3)) {
            showFeedback = true
        }
    }

    func reset() {
        selectedOptionID = nil
        showFeedback = false
    }

    // MARK: - Supporting types

    enum OptionState {
        case idle, selected, correct, wrong

        var background: Color {
            switch self {
            case .idle:     return Color(.secondarySystemBackground)
            case .selected: return .blue.opacity(0.3)
            case .correct:  return .green.opacity(0.4)
            case .wrong:    return .red.opacity(0.4)
            }
        }

        var borderColor: Color {
            switch self {
            case .idle:     return .clear
            case .selected: return .blue
            case .correct:  return .green
            case .wrong:    return .red
            }
        }
    }
}
