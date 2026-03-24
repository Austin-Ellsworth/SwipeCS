//
//  XPPopView.swift
//  CSSwipe
//
//  Floating "+XP" label that animates upward and fades out when a card is completed.
//  Shown as an overlay on CardContainerView.
//

import SwiftUI

struct XPPopView: View {

    let xp: Int
    @Binding var visible: Bool

    @State private var offsetY: CGFloat = 0
    @State private var opacity: Double  = 0

    var body: some View {
        Text("+\(xp) XP")
            .font(.system(.title3, weight: .bold))
            .foregroundStyle(.yellow)
            .shadow(color: .black.opacity(0.6), radius: 4, x: 0, y: 2)
            .offset(y: offsetY)
            .opacity(opacity)
            .onChange(of: visible) { _, isVisible in
                if isVisible { animate() }
            }
    }

    private func animate() {
        offsetY = 0
        opacity = 1
        withAnimation(.easeOut(duration: 1.0)) {
            offsetY = -80
            opacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.1) {
            visible = false
        }
    }
}
