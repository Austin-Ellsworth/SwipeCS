//
//  ExploreView.swift
//  CSSwipe
//
//  Browse all topics organized by group. Tapping a topic launches
//  a filtered feed for that topic.
//

import SwiftUI

struct ExploreView: View {

    @EnvironmentObject var progressVM: ProgressViewModel

    // Group topics by their group label
    private var groups: [(String, [Topic])] {
        let allGroups = Dictionary(grouping: Topic.allCases, by: { $0.group })
        // Desired order
        let order = ["Foundations", "Data Structures", "Algorithms", "Concepts", "Systems", "Language Tracks"]
        return order.compactMap { g in
            guard let topics = allGroups[g] else { return nil }
            return (g, topics)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 28) {
                    ForEach(groups, id: \.0) { group, topics in
                        groupSection(group: group, topics: topics)
                    }
                }
                .padding()
            }
            .navigationTitle("Explore")
        }
    }

    // MARK: - Group section

    private func groupSection(group: String, topics: [Topic]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(group)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundStyle(.primary)

            LazyVGrid(columns: [GridItem(.flexible())], spacing: 12) {
                ForEach(topics) { topic in
                    NavigationLink {
                        TopicFeedView(topic: topic)
                    } label: {
                        TopicCell(topic: topic)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

// MARK: - Topic cell

private struct TopicCell: View {
    let topic: Topic

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: topic.icon)
                .font(.title3)
                .foregroundStyle(topic.color)
                .frame(width: 36, height: 36)
                .background(topic.color.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))

            Text(topic.rawValue)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    ExploreView()
        .environmentObject(ProgressViewModel())
}
