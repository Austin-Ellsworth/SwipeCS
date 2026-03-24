//
//  GoalCelebrationView.swift
//  CSSwipe
//
//  Full-screen overlay shown when the user completes their daily card goal.
//  Dismisses automatically after 3 seconds or on tap.
//

import SwiftUI

struct GoalCelebrationView: View {

    @Binding var visible: Bool

    @State private var scale: CGFloat  = 0.3
    @State private var opacity: Double = 0

    var body: some View {
        ZStack {
            Color.black.opacity(0.75).ignoresSafeArea()

            VStack(spacing: 24) {
                // Animated trophy
                Text("🏆")
                    .font(.system(size: 80))
                    .scaleEffect(scale)

                VStack(spacing: 8) {
                    Text("Daily Goal Complete!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)

                    Text("You're building a great habit. See you tomorrow!")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }

                // Streak callout
                HStack(spacing: 10) {
                    Text("🔥")
                    Text("Keep the streak going!")
                        .fontWeight(.semibold)
                }
                .foregroundStyle(.orange)
                .font(.headline)

                Button("Continue") {
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.yellow)
                .foregroundStyle(.black)
                .fontWeight(.bold)
            }
        }
        .opacity(opacity)
        .onAppear {
            HapticManager.success()
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                scale   = 1.0
                opacity = 1.0
            }
            // Auto-dismiss after 4 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
                dismiss()
            }
        }
        .onTapGesture { dismiss() }
    }

    private func dismiss() {
        withAnimation(.easeOut(duration: 0.3)) {
            opacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            visible = false
        }
    }
}
