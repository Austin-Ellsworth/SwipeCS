//
//  ContentStore.swift
//  CSSwipe
//
//  Single source of truth for all card content. Loads from the bundled
//  cards.json file. In a future version this could fetch from a remote API.
//

import Foundation

final class ContentStore {

    static let shared = ContentStore()

    private(set) var allCards: [CSCard] = []

    private init() {
        load()
    }

    private func load() {
        // Try to load from bundle JSON first
        if let url = Bundle.main.url(forResource: "cards", withExtension: "json"),
           let data = try? Data(contentsOf: url),
           let decoded = try? JSONDecoder().decode([CSCard].self, from: data) {
            allCards = decoded
            return
        }
        // Fall back to hardcoded sample cards during development
        allCards = SampleCards.all
    }

    // MARK: - Filtered accessors

    func cards(for topic: Topic) -> [CSCard] {
        allCards.filter { $0.topic == topic }
    }

    func cards(for difficulty: Difficulty) -> [CSCard] {
        allCards.filter { $0.difficulty == difficulty }
    }

    func card(by id: UUID) -> CSCard? {
        allCards.first { $0.id == id }
    }
}
