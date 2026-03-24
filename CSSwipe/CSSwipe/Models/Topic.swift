//
//  Topic.swift
//  CSSwipe
//
//  Represents a computer science subject area. Topics are ordered
//  roughly from beginner-friendly to advanced.
//

import SwiftUI

enum Topic: String, CaseIterable, Codable, Identifiable {
    // Foundations
    case variables       = "Variables & Types"
    case operators       = "Operators"
    case controlFlow     = "Control Flow"
    case strings         = "Strings"
    case functions       = "Functions"
    case errorHandling   = "Error Handling"
    case recursion       = "Recursion"

    // Data Structures
    case arrays          = "Arrays"
    case linkedLists     = "Linked Lists"
    case stacksQueues    = "Stacks & Queues"
    case trees           = "Trees"
    case graphs          = "Graphs"
    case hashTables      = "Hash Tables"

    // Algorithms
    case sorting         = "Sorting"
    case searching       = "Searching"
    case complexity      = "Big-O / Complexity"
    case dynamicProg     = "Dynamic Programming"
    case greedy          = "Greedy Algorithms"
    case divideConquer   = "Divide & Conquer"
    case backtracking    = "Backtracking"
    case twoPointers     = "Two Pointers & Sliding Window"
    case bitManipulation = "Bit Manipulation"
    case graphAlgorithms = "Graph Algorithms"

    // Concepts
    case oop             = "Object-Oriented Programming"
    case memory          = "Memory & Pointers"
    case concurrency     = "Concurrency"
    case funcProg        = "Functional Programming"
    case designPatterns  = "Design Patterns"
    case testing         = "Testing & Debugging"
    case typeSystems     = "Type Systems"
    case solid           = "SOLID Principles"
    // Systems
    case networking      = "Networking"
    case databases       = "Databases"
    case security        = "Security"
    case operatingSystems = "Operating Systems"
    case cloudDevOps     = "Cloud & DevOps"
    case apisProtocols   = "APIs & Protocols"
    case distributed     = "Distributed Systems"
    case systemDesign    = "System Design"

    // Language Tracks (excluded from the default feed)
    case python          = "Python"
    case javascript      = "JavaScript"
    case java            = "Java"
    case cpp             = "C++"
    case csharp          = "C#"
    case html            = "HTML"
    case css             = "CSS"
    case swift           = "Swift"

    var id: String { rawValue }

    /// Whether this topic is a language-specific track.
    /// Language tracks are excluded from the default "all topics" feed
    /// and surfaced only in the Explore tab or when explicitly selected.
    var isLanguageTrack: Bool {
        switch self {
        case .python, .javascript, .java, .cpp, .csharp, .html, .css, .swift: return true
        default:     return false
        }
    }

    /// SF Symbol name used for the topic's icon in the UI
    var icon: String {
        switch self {
        case .variables:     return "textformat.abc"
        case .operators:     return "plus.forwardslash.minus"
        case .controlFlow:   return "arrow.triangle.branch"
        case .strings:       return "text.quote"
        case .functions:     return "function"
        case .errorHandling: return "exclamationmark.triangle"
        case .recursion:     return "arrow.clockwise"
        case .arrays:        return "square.grid.3x1.fill.below.line.grid.1x2"
        case .linkedLists:   return "link"
        case .stacksQueues:  return "tray.2"
        case .trees:         return "tree"
        case .graphs:        return "point.3.connected.trianglepath.dotted"
        case .hashTables:    return "number.square"
        case .sorting:       return "arrow.up.arrow.down"
        case .searching:     return "magnifyingglass"
        case .complexity:    return "chart.line.uptrend.xyaxis"
        case .dynamicProg:   return "tablecells"
        case .greedy:        return "hand.thumbsup"
        case .divideConquer: return "arrow.triangle.2.circlepath"
        case .backtracking:  return "arrow.uturn.backward"
        case .twoPointers:   return "arrow.left.and.right"
        case .bitManipulation: return "01.square"
        case .graphAlgorithms: return "map"
        case .oop:           return "cube.box"
        case .memory:        return "memorychip"
        case .concurrency:   return "cpu"
        case .funcProg:      return "f.cursive"
        case .designPatterns: return "building.columns"
        case .testing:       return "ladybug"
        case .typeSystems:   return "checklist"
        case .solid:         return "shield.checkered"
        case .networking:    return "network"
        case .databases:     return "cylinder"
        case .security:      return "lock.shield"
        case .operatingSystems: return "desktopcomputer"
        case .cloudDevOps:   return "cloud"
        case .apisProtocols: return "arrow.left.arrow.right"
        case .distributed:   return "server.rack"
        case .systemDesign:  return "gearshape.2"
        case .python:        return "hammer"
        case .javascript:    return "curlybraces"
        case .java:          return "cup.and.saucer"
        case .cpp:           return "chevron.left.forwardslash.chevron.right"
        case .csharp:        return "number"
        case .html:          return "doc.richtext"
        case .css:           return "paintbrush"
        case .swift:         return "swift"
        }
    }

    /// Color accent associated with each topic group
    var color: Color {
        switch self {
        case .variables, .operators, .controlFlow, .strings, .functions, .errorHandling, .recursion:
            return .blue
        case .arrays, .linkedLists, .stacksQueues, .trees, .graphs, .hashTables:
            return .green
        case .sorting, .searching, .complexity, .dynamicProg,
             .greedy, .divideConquer, .backtracking, .twoPointers,
             .bitManipulation, .graphAlgorithms:
            return .orange
        case .oop, .memory, .concurrency,
             .funcProg, .designPatterns, .testing, .typeSystems, .solid:
            return .purple
        case .networking, .databases, .security,
             .operatingSystems, .cloudDevOps, .apisProtocols,
             .distributed, .systemDesign:
            return .red
        case .python:
            return Color(red: 0.25, green: 0.51, blue: 0.76)  // Python blue
        case .javascript:
            return Color(red: 0.94, green: 0.87, blue: 0.31)  // JS yellow
        case .java:
            return Color(red: 0.69, green: 0.13, blue: 0.13)  // Java red
        case .cpp:
            return Color(red: 0.0, green: 0.44, blue: 0.73)   // C++ blue
        case .csharp:
            return Color(red: 0.41, green: 0.13, blue: 0.71)  // C# purple
        case .html:
            return Color(red: 0.89, green: 0.31, blue: 0.09)  // HTML orange
        case .css:
            return Color(red: 0.15, green: 0.44, blue: 0.85)  // CSS blue
        case .swift:
            return Color(red: 0.98, green: 0.35, blue: 0.16)
        }
    }

    /// Group label used in the Explore tab
    var group: String {
        switch self {
        case .variables, .operators, .controlFlow, .strings, .functions, .errorHandling, .recursion:
            return "Foundations"
        case .arrays, .linkedLists, .stacksQueues, .trees, .graphs, .hashTables:
            return "Data Structures"
        case .sorting, .searching, .complexity, .dynamicProg,
             .greedy, .divideConquer, .backtracking, .twoPointers,
             .bitManipulation, .graphAlgorithms:
            return "Algorithms"
        case .oop, .memory, .concurrency,
             .funcProg, .designPatterns, .testing, .typeSystems, .solid:
            return "Concepts"
        case .networking, .databases, .security,
             .operatingSystems, .cloudDevOps, .apisProtocols,
             .distributed, .systemDesign:
            return "Systems"
        case .python, .javascript, .java, .cpp, .csharp, .html, .css, .swift:
            return "Language Tracks"
        }
    }
}
