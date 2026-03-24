//
//  OnboardingView.swift
//  CSSwipe
//
//  Three-page onboarding shown on first launch.
//  Page 1: Welcome + name
//  Page 2: Pick starting level
//  Page 3: Pick topics of interest + set daily goal
//

import SwiftUI

struct OnboardingView: View {

    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @EnvironmentObject var progressVM: ProgressViewModel

    @State private var page = 0

    // User selections
    @State private var selectedLevel: Difficulty = .beginner
    @State private var selectedTopics: Set<Topic> = []
    @State private var dailyGoal: Int = 10

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $page) {
                WelcomePage()
                    .tag(0)
                LevelPage(selectedLevel: $selectedLevel)
                    .tag(1)
                TopicsPage(
                    selectedTopics: $selectedTopics,
                    dailyGoal: $dailyGoal
                )
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()

            bottomBar
        }
        .background(Color.black.ignoresSafeArea())
    }

    // MARK: - Bottom navigation bar

    private var bottomBar: some View {
        VStack(spacing: 16) {
            // Page dots
            HStack(spacing: 8) {
                ForEach(0..<3) { i in
                    Circle()
                        .fill(page == i ? Color.white : Color.white.opacity(0.3))
                        .frame(width: 8, height: 8)
                        .animation(.easeInOut, value: page)
                }
            }

            // Action button
            Button(action: advance) {
                Text(page < 2 ? "Continue" : "Start Learning")
                    .font(.headline)
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.white, in: RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal, 24)
            .disabled(page == 2 && selectedTopics.isEmpty)
            .opacity(page == 2 && selectedTopics.isEmpty ? 0.4 : 1)
        }
        .padding(.bottom, 44)
        .padding(.top, 12)
        .background(.ultraThinMaterial)
    }

    // MARK: - Navigation

    private func advance() {
        if page < 2 {
            withAnimation { page += 1 }
            HapticManager.light()
        } else {
            finishOnboarding()
        }
    }

    private func finishOnboarding() {
        // Store preferences
        progressVM.progress.dailyCardGoal = dailyGoal
        HapticManager.success()
        hasCompletedOnboarding = true
    }
}

// MARK: - Page 1: Welcome

fileprivate struct WelcomePage: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // App icon stand-in
            ZStack {
                Circle()
                    .fill(LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 110, height: 110)
                Text("⬆️")
                    .font(.system(size: 50))
            }

            VStack(spacing: 12) {
                Text("CSSwipe")
                    .font(.system(size: 44, weight: .bold))
                    .foregroundStyle(.white)

                Text("Learn computer science one\nswipe at a time.")
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
            }

            VStack(spacing: 14) {
                FeaturePill(icon: "play.rectangle.on.rectangle", text: "Swipe through bite-sized concepts")
                FeaturePill(icon: "chevron.left.forwardslash.chevron.right", text: "Real code examples in every language")
                FeaturePill(icon: "questionmark.circle", text: "Quizzes with instant feedback")
                FeaturePill(icon: "chart.bar.fill", text: "Track your streak and XP")
            }
            .padding(.horizontal, 32)

            Spacer()
            Spacer()
        }
    }
}

fileprivate struct FeaturePill: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.blue)
                .frame(width: 28)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))
            Spacer()
        }
        .padding(14)
        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - Page 2: Level selection

fileprivate struct LevelPage: View {
    @Binding var selectedLevel: Difficulty

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            VStack(spacing: 10) {
                Text("Where do you start?")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.white)
                Text("Pick the level that matches your current knowledge.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }

            VStack(spacing: 14) {
                ForEach(Difficulty.allCases, id: \.self) { level in
                    LevelCard(level: level, isSelected: selectedLevel == level) {
                        selectedLevel = level
                        HapticManager.light()
                    }
                }
            }
            .padding(.horizontal, 24)

            Spacer()
            Spacer()
        }
    }
}

fileprivate struct LevelCard: View {
    let level: Difficulty
    let isSelected: Bool
    let action: () -> Void

    var descriptions: [Difficulty: String] = [
        .beginner:     "New to programming or CS concepts",
        .intermediate: "Comfortable with basics, ready to go deeper",
        .advanced:     "Strong foundation, want advanced topics"
    ]

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Text(level.icon)
                    .font(.title2)
                VStack(alignment: .leading, spacing: 4) {
                    Text(level.rawValue)
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text(descriptions[level] ?? "")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.65))
                }
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.blue)
                        .font(.title3)
                }
            }
            .padding(16)
            .background(
                isSelected ? Color.blue.opacity(0.25) : Color.white.opacity(0.08),
                in: RoundedRectangle(cornerRadius: 14)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 1.5)
            )
        }
    }
}

// MARK: - Page 3: Topics + daily goal

fileprivate struct TopicsPage: View {
    @Binding var selectedTopics: Set<Topic>
    @Binding var dailyGoal: Int

    private let goalOptions = [5, 10, 15, 20]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 28) {
                Spacer(minLength: 60)

                VStack(spacing: 10) {
                    Text("What interests you?")
                        .font(.largeTitle).bold()
                        .foregroundStyle(.white)
                    Text("Pick at least one topic to personalize your feed.")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.6))
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 24)

                // Topic grid
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                    ForEach(Topic.allCases) { topic in
                        TopicToggleCell(
                            topic: topic,
                            isSelected: selectedTopics.contains(topic)
                        ) {
                            if selectedTopics.contains(topic) {
                                selectedTopics.remove(topic)
                            } else {
                                selectedTopics.insert(topic)
                            }
                            HapticManager.light()
                        }
                    }
                }
                .padding(.horizontal, 20)

                // Daily goal picker
                VStack(alignment: .leading, spacing: 14) {
                    Text("Daily card goal")
                        .font(.headline)
                        .foregroundStyle(.white)
                    HStack(spacing: 10) {
                        ForEach(goalOptions, id: \.self) { goal in
                            Button {
                                dailyGoal = goal
                                HapticManager.light()
                            } label: {
                                Text("\(goal)")
                                    .font(.headline)
                                    .foregroundStyle(dailyGoal == goal ? .black : .white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(
                                        dailyGoal == goal ? Color.white : Color.white.opacity(0.12),
                                        in: RoundedRectangle(cornerRadius: 10)
                                    )
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)

                Spacer(minLength: 120)
            }
        }
    }
}

fileprivate struct TopicToggleCell: View {
    let topic: Topic
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: topic.icon)
                    .foregroundStyle(topic.color)
                    .font(.subheadline)
                Text(topic.rawValue)
                    .font(.caption)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.caption2)
                        .foregroundStyle(.blue)
                }
            }
            .padding(10)
            .background(
                isSelected ? Color.blue.opacity(0.25) : Color.white.opacity(0.08),
                in: RoundedRectangle(cornerRadius: 10)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.blue.opacity(0.8) : Color.clear, lineWidth: 1)
            )
        }
    }
}

#Preview {
    OnboardingView()
        .environmentObject(ProgressViewModel())
}
