//
//  FeedViewModel.swift
//  CSSwipe
//
//  Drives the main swipe feed. Loads cards from the content store,
//  filters by topic/difficulty, and tracks the active index.
//

import SwiftUI
import Combine

@MainActor
final class FeedViewModel: ObservableObject {

    // MARK: - Published state
    @Published var cards: [CSCard] = []
    @Published var currentIndex: Int = 0
    @Published var selectedTopic: Topic? = nil         // nil = all topics
    @Published var selectedDifficulty: Difficulty? = nil

    // MARK: - Dependencies
    private let contentStore: ContentStore
    let progressVM: ProgressViewModel

    // MARK: - Init
    init(contentStore: ContentStore = ContentStore.shared,
         progressVM: ProgressViewModel) {
        self.contentStore = contentStore
        self.progressVM = progressVM
        loadFeed()
    }

    // MARK: - Feed loading

    func loadFeed() {
        var all = contentStore.allCards

        if let topic = selectedTopic {
            // Explicit topic selection: show that topic only (including language tracks)
            all = all.filter { $0.topic == topic }
        } else {
            // Default feed: exclude language-specific tracks so the main feed
            // stays language-agnostic. Users access language tracks via Explore.
            all = all.filter { !$0.topic.isLanguageTrack }
        }
        if let difficulty = selectedDifficulty {
            all = all.filter { $0.difficulty == difficulty }
        }

        // Unseen cards first, then already-seen ones (spaced repetition lite)
        let seen = progressVM.progress.seenCardIDs
        let unseen = all.filter { !seen.contains($0.id) }
        let reviewed = all.filter { seen.contains($0.id) }
        cards = unseen + reviewed
        currentIndex = 0
    }

    func applyFilter(topic: Topic?, difficulty: Difficulty?) {
        selectedTopic = topic
        selectedDifficulty = difficulty
        loadFeed()
    }

    // MARK: - Navigation

    var currentCard: CSCard? {
        guard cards.indices.contains(currentIndex) else { return nil }
        return cards[currentIndex]
    }

    func advance() {
        if let card = currentCard {
            progressVM.markSeen(card)
        }
        if currentIndex < cards.count - 1 {
            currentIndex += 1
        }
    }

    func goBack() {
        if currentIndex > 0 {
            currentIndex -= 1
        }
    }

    // MARK: - Bookmarking

    func toggleBookmark() {
        guard let card = currentCard else { return }
        progressVM.toggleBookmark(card)
    }

    var isCurrentBookmarked: Bool {
        guard let card = currentCard else { return false }
        return progressVM.progress.bookmarkedCardIDs.contains(card.id)
    }

    // MARK: - Bookmarked feed

    func bookmarkedCards() -> [CSCard] {
        let ids = progressVM.progress.bookmarkedCardIDs
        return contentStore.allCards.filter { ids.contains($0.id) }
    }
}
