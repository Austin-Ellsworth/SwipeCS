//
//  CardContainerView.swift
//  CSSwipe
//
//  Wraps any card type in a full-screen container with the shared
//  sidebar actions (bookmark, difficulty badge) and a "next" hint.
//

import SwiftUI

struct CardContainerView: View {

    let card: CSCard
    @ObservedObject var feedVM: FeedViewModel
    @EnvironmentObject var progressVM: ProgressViewModel

    @State private var showXPPop       = false
    @State private var showCelebration = false
    @State private var contentOpacity: Double  = 0
    @State private var contentOffsetY: CGFloat = 24

    init(card: CSCard, feedVM: FeedViewModel) {
        self.card   = card
        self.feedVM = feedVM
    }

    var body: some View {
        ZStack {
            // Background gradient tinted by topic color
            LinearGradient(
                colors: [card.topic.color.opacity(0.4), Color.black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // Card content with entrance animation.
            // ScrollView allows long cards to scroll internally; when the inner
            // scroll reaches its end, iOS hands the gesture back to the outer
            // paging scroll so the user can swipe to the next card.
            ScrollView(.vertical, showsIndicators: false) {
                cardContent
                    .padding(.leading, 20)
                    .padding(.trailing, 80)   // right column reserved for sidebar
                    .padding(.top, 110)       // clears status bar + filter button on all devices
                    .padding(.bottom, 140)    // clears tab bar + floating chevron
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .opacity(contentOpacity)
            .offset(y: contentOffsetY)

            // Sidebar actions
            sidebarActions

            // Floating swipe chevron (always shown, no text)
            floatingChevron

            // Swipe hint — first card only, fresh install only
            if feedVM.currentIndex == 0 {
                SwipeHintView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                    .padding(.bottom, 60)
                    .allowsHitTesting(false)
            }

            // XP pop overlay
            if showXPPop {
                XPPopView(xp: card.difficulty.xpValue, visible: $showXPPop)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                    .allowsHitTesting(false)
            }

            // Goal celebration overlay
            if showCelebration {
                GoalCelebrationView(visible: $showCelebration)
                    .zIndex(10)
            }
        }
        .onAppear {
            // Entrance animation
            withAnimation(.easeOut(duration: 0.35)) {
                contentOpacity = 1
                contentOffsetY = 0
            }

            let alreadySeen = progressVM.progress.seenCardIDs.contains(card.id)
            progressVM.markSeen(card)
            HapticManager.light()

            if !alreadySeen {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    showXPPop = true
                }
            }

            if progressVM.progress.dailyGoalMet &&
               progressVM.progress.cardsSwipedToday == progressVM.progress.dailyCardGoal {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    showCelebration = true
                }
            }
        }
        .onDisappear {
            // Reset so next appearance animates in fresh
            contentOpacity = 0
            contentOffsetY = 24
        }
    }

    // MARK: - Card content router

    @ViewBuilder
    private var cardContent: some View {
        switch card.cardType {
        case .concept:  ConceptCardView(card: card)
        case .code:     CodeCardView(card: card)
        case .quiz:     QuizCardView(card: card)
        case .analogy:  AnalogyCardView(card: card)
        case .trivia:   TriviaCardView(card: card)
        }
    }

    // MARK: - Sidebar actions

    private var sidebarActions: some View {
        VStack(spacing: 20) {
            // Bookmark
            VStack(spacing: 4) {
                Button {
                    feedVM.toggleBookmark()
                    HapticManager.medium()
                } label: {
                    Image(systemName: feedVM.isCurrentBookmarked ? "bookmark.fill" : "bookmark")
                        .font(.title2)
                        .foregroundStyle(feedVM.isCurrentBookmarked ? .yellow : .white)
                        .scaleEffect(feedVM.isCurrentBookmarked ? 1.15 : 1.0)
                        .animation(.spring(response: 0.3), value: feedVM.isCurrentBookmarked)
                }
                Text(feedVM.isCurrentBookmarked ? "Saved" : "Save")
                    .font(.caption2)
                    .foregroundStyle(.white)
            }

            // Difficulty badge
            VStack(spacing: 4) {
                Text(card.difficulty.icon)
                    .font(.title2)
                Text(card.difficulty.rawValue)
                    .font(.caption2)
                    .foregroundStyle(.white)
            }

            // Topic icon
            VStack(spacing: 4) {
                Image(systemName: card.topic.icon)
                    .font(.title2)
                    .foregroundStyle(card.topic.color)
                Text(card.topic.rawValue)
                    .font(.caption2)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .frame(width: 52)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
        .padding(.trailing, 16)
        .padding(.bottom, 140)  // aligns with content bottom padding
    }

    // MARK: - Floating chevron (replaces old hint bar)

    private var floatingChevron: some View {
        FloatingChevronView(isQuiz: card.cardType == .quiz)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, 28)
            .allowsHitTesting(false)
    }
}
