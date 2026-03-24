//
//  TopicFeedView.swift
//  CSSwipe
//
//  A filtered feed showing only cards for one specific topic.
//  Launched from ExploreView when the user taps a topic cell.
//

import SwiftUI

struct TopicFeedView: View {

    let topic: Topic
    @EnvironmentObject var progressVM: ProgressViewModel

    var body: some View {
        ZStack(alignment: .top) {
            Color.black.ignoresSafeArea()

            feedContent
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.hidden, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(topic.rawValue)
                    .font(.headline)
                    .foregroundStyle(.white)
            }
        }
    }

    @ViewBuilder
    private var feedContent: some View {
        let vm = FeedViewModel(progressVM: progressVM)
        let _ = vm.applyFilter(topic: topic, difficulty: nil)

        if vm.cards.isEmpty {
            VStack(spacing: 16) {
                Image(systemName: topic.icon)
                    .font(.system(size: 60))
                    .foregroundStyle(topic.color)
                Text("No cards yet for \(topic.rawValue)")
                    .font(.headline)
                    .foregroundStyle(.white)
                Text("More content is on the way!")
                    .foregroundStyle(.gray)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 0) {
                    ForEach(vm.cards) { card in
                        CardContainerView(card: card, feedVM: vm)
                            .containerRelativeFrame([.horizontal, .vertical])
                    }
                }
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.paging)
            .ignoresSafeArea()
        }
    }
}
