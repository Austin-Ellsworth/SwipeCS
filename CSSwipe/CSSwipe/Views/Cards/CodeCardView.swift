//
//  CodeCardView.swift
//  CSSwipe
//
//  Displays a concept explanation alongside a syntax-highlighted
//  code block in a dark monospace style.
//

import SwiftUI

struct CodeCardView: View {

    let card: CSCard
    @State private var copied = false

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {

            TopicBadge(topic: card.topic)

            Text(card.title)
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            Text(LocalizedStringKey(card.body))
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))
                .lineSpacing(5)

            // Code block
            if let snippet = card.codeSnippet {
                codeBlock(snippet, language: card.codeLanguage ?? "code")
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Code block

    private func codeBlock(_ snippet: String, language: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // Title bar
            HStack {
                Circle().fill(.red).frame(width: 10, height: 10)
                Circle().fill(.yellow).frame(width: 10, height: 10)
                Circle().fill(.green).frame(width: 10, height: 10)
                Spacer()
                Text(language)
                    .font(.caption2)
                    .foregroundStyle(.gray)
                Spacer()
                // Copy button
                Button {
                    UIPasteboard.general.string = snippet
                    HapticManager.light()
                    withAnimation { copied = true }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        withAnimation { copied = false }
                    }
                } label: {
                    Label(copied ? "Copied!" : "Copy",
                          systemImage: copied ? "checkmark" : "doc.on.doc")
                        .font(.caption2)
                        .foregroundStyle(copied ? .green : .gray)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(white: 0.12))

            Divider().background(Color.gray.opacity(0.3))

            // Syntax-highlighted code text — vertical height capped so the
            // block never pushes off screen and breaks the paging swipe.
            ScrollView(.horizontal, showsIndicators: false) {
                Text(SyntaxHighlighter.highlight(snippet, language: language))
                    .font(.system(.footnote, design: .monospaced))
                    .padding(14)
            }
            .frame(maxHeight: 260)
        }
        .background(Color(white: 0.08))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ScrollView {
            CodeCardView(card: SampleCards.all[1])
                .padding()
        }
    }
}
