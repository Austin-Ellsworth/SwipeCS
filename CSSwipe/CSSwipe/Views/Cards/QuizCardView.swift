//
//  QuizCardView.swift
//  CSSwipe
//
//  Interactive multiple-choice quiz card. Tapping an option locks in
//  the answer, reveals correct/wrong states, and shows explanations.
//

import SwiftUI

struct QuizCardView: View {

    let card: CSCard
    @EnvironmentObject var progressVM: ProgressViewModel
    @StateObject private var quizVM = QuizViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {

            // Quiz badge
            HStack {
                TopicBadge(topic: card.topic)
                Spacer()
                Label("Quiz", systemImage: "questionmark.circle.fill")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.purple.opacity(0.6), in: Capsule())
            }

            Text(card.title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            Text(card.body)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))
                .lineSpacing(5)

            // Answer options
            if let options = card.quizOptions {
                VStack(spacing: 12) {
                    ForEach(options) { option in
                        OptionButton(option: option, quizVM: quizVM)
                    }
                }

                // Feedback explanation
                if quizVM.showFeedback, let selected = options.first(where: { $0.id == quizVM.selectedOptionID }) {
                    feedbackBanner(selected)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }

                // XP earned indicator
                if quizVM.showFeedback {
                    let isCorrect = options.first { $0.id == quizVM.selectedOptionID }?.isCorrect == true
                    if isCorrect {
                        HStack {
                            Image(systemName: "star.fill")
                                .foregroundStyle(.yellow)
                            Text("+\(card.difficulty.xpValue) XP earned!")
                                .fontWeight(.semibold)
                                .foregroundStyle(.yellow)
                        }
                        .font(.subheadline)
                        .padding(.top, 4)
                        .onAppear {
                            progressVM.markQuizCorrect(card)
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .animation(.easeInOut(duration: 0.3), value: quizVM.showFeedback)
        .onChange(of: quizVM.showFeedback) { _, answered in
            if answered { QuizAnsweredState.shared.markAnswered() }
        }
        .onAppear  { QuizAnsweredState.shared.reset() }
        .onDisappear { QuizAnsweredState.shared.reset() }
    }

    // MARK: - Feedback banner

    private func feedbackBanner(_ option: QuizOption) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: option.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                .foregroundStyle(option.isCorrect ? .green : .red)
                .font(.title3)
            Text(option.explanation)
                .font(.footnote)
                .foregroundStyle(.white.opacity(0.9))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .background(
            option.isCorrect ? Color.green.opacity(0.2) : Color.red.opacity(0.2),
            in: RoundedRectangle(cornerRadius: 10)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(option.isCorrect ? Color.green.opacity(0.5) : Color.red.opacity(0.5), lineWidth: 1)
        )
    }
}

// MARK: - Option button

private struct OptionButton: View {
    let option: QuizOption
    @ObservedObject var quizVM: QuizViewModel

    var body: some View {
        let state = quizVM.optionState(option)
        Button {
            quizVM.select(option)
        } label: {
            HStack {
                Text(option.text)
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.leading)
                Spacer()
                if quizVM.showFeedback {
                    Image(systemName: option.isCorrect ? "checkmark.circle.fill" : (quizVM.isSelected(option) ? "xmark.circle.fill" : ""))
                        .foregroundStyle(option.isCorrect ? .green : .red)
                        .opacity(option.isCorrect || quizVM.isSelected(option) ? 1 : 0)
                }
            }
            .padding(14)
            .background(state.background)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(state.borderColor, lineWidth: 1.5)
            )
        }
        .disabled(quizVM.hasAnswered)
        .animation(.easeInOut(duration: 0.25), value: quizVM.showFeedback)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ScrollView {
            QuizCardView(card: SampleCards.all[3])
                .padding()
        }
    }
    .environmentObject(ProgressViewModel())
}
