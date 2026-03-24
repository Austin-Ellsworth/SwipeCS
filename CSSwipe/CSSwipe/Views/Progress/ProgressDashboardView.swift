//
//  ProgressDashboardView.swift
//  CSSwipe
//
//  Dashboard showing the user's XP, level, streak, daily goal,
//  and overall topic coverage stats.
//  Named ProgressDashboardView to avoid clash with SwiftUI's built-in ProgressView.
//

import SwiftUI

struct ProgressDashboardView: View {

    @EnvironmentObject var progressVM: ProgressViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    levelCard
                    statsRow
                    dailyGoalCard
                    topicBreakdown
                }
                .padding()
            }
            .navigationTitle("Your Progress")
        }
    }

    // MARK: - Level card

    private var levelCard: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(progressVM.levelDisplay)
                        .font(.title)
                        .fontWeight(.bold)
                    Text(progressVM.xpDisplay)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                ZStack {
                    Circle()
                        .stroke(Color.blue.opacity(0.2), lineWidth: 8)
                        .frame(width: 70, height: 70)
                    Circle()
                        .trim(from: 0, to: progressVM.xpFractionToNextLevel)
                        .stroke(Color.blue, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                        .frame(width: 70, height: 70)
                        .rotationEffect(.degrees(-90))
                    Text("\(Int(progressVM.xpFractionToNextLevel * 100))%")
                        .font(.caption)
                        .fontWeight(.bold)
                }
            }

            // XP bar
            ProgressBarView(fraction: progressVM.xpFractionToNextLevel, tint: .blue)
            Text("\(progressVM.xpToNextLevel) XP to Level \(progressVM.progress.level + 1)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Stats row

    private var statsRow: some View {
        HStack(spacing: 12) {
            StatCard(
                icon: "🔥",
                value: "\(progressVM.progress.currentStreak)",
                label: "Day Streak"
            )
            StatCard(
                icon: "📚",
                value: "\(progressVM.progress.seenCardIDs.count)",
                label: "Cards Seen"
            )
            StatCard(
                icon: "🏆",
                value: "\(progressVM.progress.longestStreak)",
                label: "Best Streak"
            )
        }
    }

    // MARK: - Daily goal card

    private var dailyGoalCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Today's Goal")
                    .font(.headline)
                Spacer()
                Text("\(progressVM.progress.cardsSwipedToday) / \(progressVM.progress.dailyCardGoal) cards")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            ProgressBarView(fraction: progressVM.dailyProgressFraction, tint: .green)

            if progressVM.progress.dailyGoalMet {
                HStack(spacing: 6) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.green)
                    Text("Daily goal complete! 🎉")
                        .fontWeight(.medium)
                }
                .font(.subheadline)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Topic breakdown

    private var topicBreakdown: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Topic Coverage")
                .font(.headline)

            ForEach(Topic.allCases) { topic in
                let total = ContentStore.shared.cards(for: topic).count
                let seen = ContentStore.shared.cards(for: topic)
                    .filter { progressVM.progress.seenCardIDs.contains($0.id) }.count
                let fraction = total > 0 ? Double(seen) / Double(total) : 0

                HStack(spacing: 10) {
                    Image(systemName: topic.icon)
                        .foregroundStyle(topic.color)
                        .frame(width: 22)
                    Text(topic.rawValue)
                        .font(.subheadline)
                        .lineLimit(1)
                        .frame(maxWidth: 140, alignment: .leading)
                    ProgressBarView(fraction: fraction, tint: topic.color)
                    Text("\(seen)/\(total)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .frame(width: 36, alignment: .trailing)
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
    }
}

// MARK: - Reusable sub-views

struct ProgressBarView: View {
    let fraction: Double
    let tint: Color

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(tint.opacity(0.2))
                Capsule().fill(tint)
                    .frame(width: geo.size.width * max(0, min(1, fraction)))
                    .animation(.easeInOut(duration: 0.4), value: fraction)
            }
        }
        .frame(height: 8)
    }
}

private struct StatCard: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 6) {
            Text(icon).font(.title2)
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    ProgressDashboardView()
        .environmentObject(ProgressViewModel())
}
