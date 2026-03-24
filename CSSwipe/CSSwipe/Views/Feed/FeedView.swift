//
//  FeedView.swift
//  CSSwipe
//
//  The core swipe feed. Uses a vertical TabView in page style to create
//  the TikTok-like full-screen swipe-up experience.
//

import SwiftUI

struct FeedView: View {

    @EnvironmentObject var progressVM: ProgressViewModel

    // Lazily populated on first appear so it uses the real shared progressVM
    @State private var feedVM: FeedViewModel? = nil

    @State private var showFilter     = false
    @State private var scrollPosition: Int? = 0

    // Convenience — safe unwrap so subviews always have a vm to work with
    private var vm: FeedViewModel { feedVM ?? FeedViewModel(progressVM: progressVM) }

    var body: some View {
        ZStack(alignment: .top) {
            Color.black.ignoresSafeArea()

            if vm.cards.isEmpty {
                emptyState
            } else {
                cardPager
            }

            topOverlay
        }
        .sheet(isPresented: $showFilter) {
            FilterSheet(feedVM: vm)
        }
        .task {
            if feedVM == nil {
                let newVM = FeedViewModel(progressVM: progressVM)
                feedVM = newVM
            }
        }
    }

    // MARK: - Card pager

    private var cardPager: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 0) {
                ForEach(Array(vm.cards.enumerated()), id: \.element.id) { index, card in
                    CardContainerView(card: card, feedVM: vm)
                        .containerRelativeFrame([.horizontal, .vertical])
                        .id(index)
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollPosition(id: $scrollPosition)
        .ignoresSafeArea()
        .onChange(of: scrollPosition) { _, newIndex in
            if let i = newIndex { vm.currentIndex = i }
        }
    }

    // MARK: - Top overlay (streak + filter button)

    private var topOverlay: some View {
        HStack {
            Spacer()

            Button {
                showFilter = true
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(.title3)
                    .foregroundStyle(.white)
                    .padding(10)
                    .background(.ultraThinMaterial, in: Circle())
            }
        }
        .padding(.horizontal)
        .padding(.top, 8)
        .background(
            // Soft gradient so the button is always readable
            // regardless of the card's background color
            LinearGradient(
                colors: [Color.black.opacity(0.45), Color.clear],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            .allowsHitTesting(false)
        )
    }

    // MARK: - Empty state

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 60))
                .foregroundStyle(.green)
            Text("You've seen all cards!")
                .font(.title2).bold()
                .foregroundStyle(.white)
            Text("Change your filter or check back later for new content.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.gray)
                .padding(.horizontal, 40)
            Button("Reset Filter") {
                vm.applyFilter(topic: nil, difficulty: nil)
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    FeedView()
        .environmentObject(ProgressViewModel())
}
