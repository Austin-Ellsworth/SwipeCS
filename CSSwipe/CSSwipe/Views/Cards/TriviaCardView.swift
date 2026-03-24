//
//  TriviaCardView.swift
//  CSSwipe
//
//  "Did You Know?" trivia card. Light and fun — great palette cleanser
//  between heavier concept or code cards.
//

import SwiftUI

struct TriviaCardView: View {

    let card: CSCard

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {

            // "Did You Know?" header
            HStack {
                TopicBadge(topic: card.topic)
                Spacer()
                Text("🧠 Did You Know?")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.indigo.opacity(0.6), in: Capsule())
            }

            Text(card.title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            Text(card.body)
                .font(.body)
                .foregroundStyle(.white.opacity(0.9))
                .lineSpacing(6)

            // Source attribution
            if let source = card.triviaSource {
                HStack(spacing: 6) {
                    Image(systemName: "book.closed")
                        .font(.caption)
                    Text(source)
                        .font(.caption)
                        .italic()
                }
                .foregroundStyle(.white.opacity(0.45))
                .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        TriviaCardView(card: SampleCards.all.last!)
            .padding()
    }
}
