//
//  TopicBadge.swift
//  CSSwipe
//
//  Reusable pill badge showing a topic's icon and name, tinted by topic color.
//

import SwiftUI

struct TopicBadge: View {

    let topic: Topic

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: topic.icon)
            Text(topic.rawValue)
                .fontWeight(.medium)
        }
        .font(.caption)
        .foregroundStyle(topic.color)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(topic.color.opacity(0.2), in: Capsule())
        .overlay(
            Capsule()
                .stroke(topic.color.opacity(0.4), lineWidth: 1)
        )
    }
}

#Preview {
    VStack(spacing: 10) {
        TopicBadge(topic: .arrays)
        TopicBadge(topic: .complexity)
        TopicBadge(topic: .databases)
    }
    .padding()
    .background(Color.black)
}
