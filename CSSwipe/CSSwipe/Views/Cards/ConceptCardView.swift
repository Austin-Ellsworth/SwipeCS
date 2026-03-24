//
//  ConceptCardView.swift
//  CSSwipe
//
//  Renders a concept/explanation card with a topic badge, title, and body.
//

import SwiftUI

struct ConceptCardView: View {

    let card: CSCard

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Topic badge
            TopicBadge(topic: card.topic)

            // Title
            Text(card.title)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            // Body (supports markdown via AttributedString)
            Text(LocalizedStringKey(card.body))
                .font(.body)
                .foregroundStyle(.white.opacity(0.9))
                .lineSpacing(6)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ConceptCardView(card: SampleCards.all[0])
            .padding()
    }
}
