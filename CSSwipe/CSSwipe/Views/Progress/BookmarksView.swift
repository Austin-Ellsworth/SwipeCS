//
//  BookmarksView.swift
//  CSSwipe
//
//  Displays all cards the user has saved. Grouped by topic.
//

import SwiftUI

struct BookmarksView: View {

    @EnvironmentObject var progressVM: ProgressViewModel

    private var bookmarkedCards: [CSCard] {
        let ids = progressVM.progress.bookmarkedCardIDs
        return ContentStore.shared.allCards.filter { ids.contains($0.id) }
    }

    private var groupedByTopic: [(Topic, [CSCard])] {
        let grouped = Dictionary(grouping: bookmarkedCards, by: { $0.topic })
        return grouped.sorted { $0.key.rawValue < $1.key.rawValue }
    }

    var body: some View {
        NavigationStack {
            Group {
                if bookmarkedCards.isEmpty {
                    emptyState
                } else {
                    list
                }
            }
            .navigationTitle("Saved Cards")
        }
    }

    // MARK: - List

    private var list: some View {
        List {
            ForEach(groupedByTopic, id: \.0) { topic, cards in
                Section {
                    ForEach(cards) { card in
                        BookmarkRow(card: card)
                    }
                } header: {
                    HStack(spacing: 6) {
                        Image(systemName: topic.icon)
                            .foregroundStyle(topic.color)
                        Text(topic.rawValue)
                    }
                }
            }
        }
    }

    // MARK: - Empty state

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "bookmark")
                .font(.system(size: 60))
                .foregroundStyle(.gray)
            Text("No saved cards yet")
                .font(.title3)
                .fontWeight(.semibold)
            Text("Tap the bookmark icon on any card to save it for later.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Bookmark row

private struct BookmarkRow: View {
    let card: CSCard

    var body: some View {
        HStack(spacing: 12) {
            // Card type icon
            Image(systemName: typeIcon)
                .foregroundStyle(card.topic.color)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: 2) {
                Text(card.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(1)
                HStack(spacing: 6) {
                    Text(card.difficulty.rawValue)
                        .font(.caption2)
                        .foregroundStyle(card.difficulty.color)
                    Text("·")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    Text(card.cardType.rawValue.capitalized)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }

    private var typeIcon: String {
        switch card.cardType {
        case .concept:  return "doc.text"
        case .code:     return "chevron.left.forwardslash.chevron.right"
        case .quiz:     return "questionmark.circle"
        case .analogy:  return "lightbulb"
        case .trivia:   return "brain.head.profile"
        }
    }
}

#Preview {
    BookmarksView()
        .environmentObject(ProgressViewModel())
}
