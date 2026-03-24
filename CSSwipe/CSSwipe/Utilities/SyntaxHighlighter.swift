//
//  SyntaxHighlighter.swift
//  CSSwipe
//
//  Lightweight regex-based syntax highlighter.
//  Produces an AttributedString with token colors for Swift, Python, and SQL.
//  No external dependencies — pure Swift.
//

import SwiftUI

// MARK: - Token types

enum SyntaxToken {
    case keyword, string, comment, number, typeName, function, plain

    var color: Color {
        switch self {
        case .keyword:  return Color(red: 0.80, green: 0.50, blue: 0.95)  // purple
        case .string:   return Color(red: 0.90, green: 0.55, blue: 0.40)  // orange-red
        case .comment:  return Color(red: 0.45, green: 0.65, blue: 0.45)  // muted green
        case .number:   return Color(red: 0.55, green: 0.85, blue: 0.85)  // cyan
        case .typeName: return Color(red: 0.40, green: 0.85, blue: 0.75)  // teal
        case .function: return Color(red: 0.95, green: 0.85, blue: 0.45)  // yellow
        case .plain:    return Color(red: 0.85, green: 0.90, blue: 1.00)  // light blue-white
        }
    }
}

// MARK: - Highlighter

struct SyntaxHighlighter {

    // MARK: - Language keyword sets

    private static let swiftKeywords: Set<String> = [
        "let", "var", "func", "struct", "class", "enum", "protocol", "extension",
        "if", "else", "guard", "for", "while", "repeat", "switch", "case", "default",
        "return", "break", "continue", "fallthrough", "where",
        "import", "init", "deinit", "self", "super", "static", "final", "override",
        "private", "public", "internal", "fileprivate", "open",
        "true", "false", "nil", "in",
        "throws", "throw", "try", "catch", "rethrows",
        "async", "await", "actor", "nonisolated",
        "lazy", "weak", "unowned", "mutating", "nonmutating",
        "typealias", "associatedtype", "some", "any", "inout",
        "@discardableResult", "@escaping", "@MainActor", "@Published", "@State",
        "@ObservedObject", "@StateObject", "@EnvironmentObject", "@Environment"
    ]

    private static let pythonKeywords: Set<String> = [
        "def", "class", "if", "elif", "else", "for", "while", "return",
        "import", "from", "as", "with", "pass", "break", "continue",
        "True", "False", "None", "and", "or", "not", "in", "is",
        "lambda", "yield", "try", "except", "finally", "raise",
        "global", "nonlocal", "del", "assert", "async", "await"
    ]

    private static let sqlKeywords: Set<String> = [
        "SELECT", "FROM", "WHERE", "INSERT", "INTO", "VALUES", "UPDATE", "SET",
        "DELETE", "CREATE", "TABLE", "DROP", "ALTER", "ADD", "INDEX", "PRIMARY",
        "KEY", "FOREIGN", "REFERENCES", "JOIN", "INNER", "LEFT", "RIGHT", "OUTER",
        "ON", "GROUP", "BY", "ORDER", "HAVING", "LIMIT", "OFFSET", "DISTINCT",
        "AS", "AND", "OR", "NOT", "NULL", "DEFAULT", "UNIQUE", "AUTO_INCREMENT",
        "INTEGER", "TEXT", "REAL", "BLOB", "BOOLEAN"
    ]

    // MARK: - Public API

    static func highlight(_ code: String, language: String) -> AttributedString {
        let keywords: Set<String>
        switch language.lowercased() {
        case "python": keywords = pythonKeywords
        case "sql":    keywords = sqlKeywords
        default:       keywords = swiftKeywords  // default to Swift
        }

        var result = AttributedString()
        let lines = code.components(separatedBy: "\n")

        for (lineIndex, line) in lines.enumerated() {
            let tokens = tokenize(line, keywords: keywords, language: language)
            for token in tokens {
                var attr = AttributedString(token.text)
                attr.foregroundColor = token.type.color
                result.append(attr)
            }
            if lineIndex < lines.count - 1 {
                result.append(AttributedString("\n"))
            }
        }
        return result
    }

    // MARK: - Tokenizer

    private static func tokenize(_ line: String,
                                  keywords: Set<String>,
                                  language: String) -> [(text: String, type: SyntaxToken)] {
        var tokens: [(text: String, type: SyntaxToken)] = []
        var remaining = line

        // Comment prefix per language
        let commentPrefix = language.lowercased() == "python" ? "#"
                          : language.lowercased() == "sql"    ? "--"
                          : "//"

        // Full-line comment
        let trimmed = remaining.trimmingCharacters(in: .whitespaces)
        if trimmed.hasPrefix(commentPrefix) {
            return [(line, .comment)]
        }

        // Inline comment detection (find first // or # not inside a string)
        var inString = false
        var stringChar: Character = "\""
        var commentStart: String.Index? = nil
        var idx = remaining.startIndex

        // Simple scan to find comment start outside strings
        while idx < remaining.endIndex {
            let c = remaining[idx]
            if inString {
                if c == stringChar { inString = false }
            } else {
                if c == "\"" || c == "'" { inString = true; stringChar = c }
                else {
                    let rest = String(remaining[idx...])
                    if rest.hasPrefix(commentPrefix) {
                        commentStart = idx
                        break
                    }
                }
            }
            idx = remaining.index(after: idx)
        }

        var codepart = remaining
        var commentpart: String? = nil
        if let cs = commentStart {
            codepart   = String(remaining[..<cs])
            commentpart = String(remaining[cs...])
        }

        // Tokenize code part
        tokens.append(contentsOf: tokenizeCode(codepart, keywords: keywords))

        // Append comment
        if let cp = commentpart {
            tokens.append((cp, .comment))
        }

        return tokens
    }

    private static func tokenizeCode(_ code: String,
                                      keywords: Set<String>) -> [(text: String, type: SyntaxToken)] {
        guard !code.isEmpty else { return [] }

        var tokens: [(text: String, type: SyntaxToken)] = []
        var current = ""

        func flush() {
            guard !current.isEmpty else { return }
            tokens.append((current, .plain))
            current = ""
        }

        var chars = Array(code)
        var i = 0

        while i < chars.count {
            let c = chars[i]

            // String literal
            if c == "\"" || c == "'" {
                flush()
                let quote = c
                var str = String(c)
                i += 1
                // Handle triple-quoted strings
                if i + 1 < chars.count && chars[i] == quote && chars[i+1] == quote {
                    str += String(chars[i]) + String(chars[i+1])
                    i += 2
                    while i < chars.count {
                        str.append(chars[i])
                        if i + 2 < chars.count && chars[i] == quote && chars[i+1] == quote && chars[i+2] == quote {
                            str += String(chars[i+1]) + String(chars[i+2])
                            i += 3
                            break
                        }
                        i += 1
                    }
                } else {
                    while i < chars.count {
                        let sc = chars[i]
                        str.append(sc)
                        if sc == quote { i += 1; break }
                        i += 1
                    }
                }
                tokens.append((str, .string))
                continue
            }

            // Number
            if c.isNumber || (c == "-" && i + 1 < chars.count && chars[i+1].isNumber && (current.isEmpty || current.last?.isWhitespace == true)) {
                flush()
                var num = String(c)
                i += 1
                while i < chars.count && (chars[i].isNumber || chars[i] == "." || chars[i] == "_") {
                    num.append(chars[i])
                    i += 1
                }
                tokens.append((num, .number))
                continue
            }

            // Word (keyword / type / function / identifier)
            if c.isLetter || c == "_" || c == "@" {
                flush()
                var word = String(c)
                i += 1
                while i < chars.count && (chars[i].isLetter || chars[i].isNumber || chars[i] == "_") {
                    word.append(chars[i])
                    i += 1
                }

                // Peek: if followed by '(' it's a function call
                let peekIsCall = i < chars.count && chars[i] == "("
                let firstChar  = word.first(where: { $0.isLetter })

                if keywords.contains(word) {
                    tokens.append((word, .keyword))
                } else if peekIsCall {
                    tokens.append((word, .function))
                } else if let fc = firstChar, fc.isUppercase {
                    tokens.append((word, .typeName))
                } else {
                    tokens.append((word, .plain))
                }
                continue
            }

            // Everything else — punctuation, operators, whitespace
            current.append(c)
            i += 1
        }

        flush()
        return tokens
    }
}
