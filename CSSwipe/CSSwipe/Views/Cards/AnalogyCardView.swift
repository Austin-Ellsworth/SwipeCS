//
//  AnalogyCardView.swift
//  CSSwipe
//
//  Presents a real-world analogy for an abstract CS concept.
//  Uses a large illustrative icon and a highlighted "think of it like" block.
//

import SwiftUI

struct AnalogyCardView: View {

    let card: CSCard

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {

            TopicBadge(topic: card.topic)

            // Illustrative icon
            HStack {
                Spacer()
                Image(systemName: card.topic.icon)
                    .font(.system(size: 72))
                    .foregroundStyle(card.topic.color.gradient)
                    .padding(.bottom, 8)
                Spacer()
            }

            Text(card.title)
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            // "Think of it like..." callout
            if let context = card.analogyContext {
                HStack(alignment: .top, spacing: 10) {
                    Text("💡")
                        .font(.title2)
                    Text(context)
                        .font(.subheadline)
                        .italic()
                        .foregroundStyle(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(14)
                .background(Color.yellow.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.yellow.opacity(0.3), lineWidth: 1)
                )
            }

            Text(LocalizedStringKey(card.body))
                .font(.body)
                .foregroundStyle(.white.opacity(0.9))
                .lineSpacing(6)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ScrollView {
            AnalogyCardView(card: SampleCards.all[2])
                .padding()
        }
    }
}
