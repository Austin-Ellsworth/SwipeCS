//
//  SwipeHintView.swift
//  CSSwipe
//
//  Animated "swipe up" prompt shown on the first card of a fresh install.
//  Auto-dismisses after 3 seconds. Stored in AppStorage so it never shows again.
//

import SwiftUI

struct SwipeHintView: View {

    @AppStorage("hasSeenSwipeHint") private var hasSeenSwipeHint = false
    @State private var opacity: Double  = 0
    @State private var bounceY: CGFloat = 0

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: "chevron.up")
                .font(.system(size: 22, weight: .semibold))
                .offset(y: bounceY)
            Image(systemName: "chevron.up")
                .font(.system(size: 16, weight: .regular))
                .opacity(0.5)
                .offset(y: bounceY * 0.6)
            Text("Swipe up")
                .font(.caption)
                .fontWeight(.medium)
        }
        .foregroundStyle(.white)
        .opacity(opacity)
        .onAppear {
            guard !hasSeenSwipeHint else { return }

            // Fade in
            withAnimation(.easeIn(duration: 0.4).delay(1.2)) {
                opacity = 1
            }

            // Bounce loop
            withAnimation(
                .easeInOut(duration: 0.6)
                .repeatForever(autoreverses: true)
                .delay(1.6)
            ) {
                bounceY = -8
            }

            // Fade out and mark as seen
            withAnimation(.easeOut(duration: 0.5).delay(3.5)) {
                opacity = 0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 4.2) {
                hasSeenSwipeHint = true
            }
        }
    }
}
