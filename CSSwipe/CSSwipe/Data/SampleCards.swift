//
//  SampleCards.swift
//  CSSwipe
//
//  Hardcoded sample cards used during development and as a fallback
//  if cards.json is missing. Mix of all card types and difficulty levels.
//

import Foundation

enum SampleCards {
    static let all: [CSCard] = [

        // ── BEGINNER CONCEPT ────────────────────────────────────────────
        CSCard(
            topic: .variables,
            difficulty: .beginner,
            cardType: .concept,
            title: "What is a Variable?",
            body: "A variable is a named container that holds a value. You can think of it as a labeled box: the label is the name, and whatever is inside is the value.\n\nVariables can hold numbers, text, booleans, and more. Their value can change over time — that's why they're called *variable*.",
            relatedTopics: [.controlFlow, .functions],
            nextCardHint: "Next: Declaring variables in Swift →"
        ),

        // ── BEGINNER CODE ────────────────────────────────────────────────
        CSCard(
            topic: .variables,
            difficulty: .beginner,
            cardType: .code,
            title: "Declaring Variables in Swift",
            body: "Swift uses `let` for constants (values that don't change) and `var` for variables (values that can change). The compiler infers the type automatically.",
            codeSnippet: """
// Constant — cannot be changed after assignment
let appName: String = "CSSwipe"

// Variable — can be reassigned
var score: Int = 0
score = score + 10   // score is now 10

// Type inference — Swift figures out the type
var isLoggedIn = false
isLoggedIn = true
""",
            codeLanguage: "swift",
            relatedTopics: [.controlFlow],
            nextCardHint: "Next: Control Flow →"
        ),

        // ── BEGINNER ANALOGY ─────────────────────────────────────────────
        CSCard(
            topic: .variables,
            difficulty: .beginner,
            cardType: .analogy,
            title: "Variables Are Like Mailboxes",
            body: "Imagine a row of mailboxes on a street. Each mailbox has an address (the variable name) and contains letters (the value). You can open a mailbox, read what's inside, or replace the contents — that's exactly what reading and writing a variable does.",
            analogyContext: "Think of it like a row of labeled mailboxes: the name on the box is your variable name, and what's inside is the value.",
            relatedTopics: [.variables],
            nextCardHint: "Next: Quiz — test yourself →"
        ),

        // ── BEGINNER QUIZ ────────────────────────────────────────────────
        CSCard(
            topic: .variables,
            difficulty: .beginner,
            cardType: .quiz,
            title: "Quick Check: Variables",
            body: "In Swift, which keyword would you use to declare a value that should NEVER change after it's set?",
            quizOptions: [
                QuizOption(text: "let", isCorrect: true,
                           explanation: "Correct! `let` declares a constant. Swift will give you a compiler error if you try to reassign it."),
                QuizOption(text: "var", isCorrect: false,
                           explanation: "`var` declares a variable — its value CAN be changed later. Use `let` when the value should stay fixed."),
                QuizOption(text: "const", isCorrect: false,
                           explanation: "`const` isn't a Swift keyword. You might be thinking of JavaScript. Swift uses `let` for constants."),
                QuizOption(text: "static", isCorrect: false,
                           explanation: "`static` is used for type-level properties, not for declaring local constants. Use `let` for that.")
            ],
            relatedTopics: [.controlFlow],
            nextCardHint: "Next: Control Flow →"
        ),

        // ── BEGINNER CONCEPT — CONTROL FLOW ─────────────────────────────
        CSCard(
            topic: .controlFlow,
            difficulty: .beginner,
            cardType: .concept,
            title: "What is Control Flow?",
            body: "Control flow is the order in which your program's statements execute. Without control flow, code runs top-to-bottom, one line at a time.\n\nWith control flow tools like `if`, `for`, and `while`, you can make decisions, repeat actions, and branch into different paths based on conditions.",
            relatedTopics: [.functions, .arrays],
            nextCardHint: "Next: if / else in Swift →"
        ),

        // ── INTERMEDIATE CODE — ARRAYS ───────────────────────────────────
        CSCard(
            topic: .arrays,
            difficulty: .intermediate,
            cardType: .code,
            title: "Array Basics in Swift",
            body: "An array is an ordered collection of elements of the same type. Access elements by index (zero-based). Swift arrays are value types — assigning one to another makes a copy.",
            codeSnippet: """
var fruits = ["apple", "banana", "cherry"]

// Access by index
let first = fruits[0]   // "apple"

// Append
fruits.append("date")   // ["apple", "banana", "cherry", "date"]

// Iterate
for fruit in fruits {
    print(fruit)
}

// Common operations
let count = fruits.count       // 4
let contains = fruits.contains("banana")  // true
let sorted = fruits.sorted()   // alphabetical copy
""",
            codeLanguage: "swift",
            relatedTopics: [.linkedLists, .sorting],
            nextCardHint: "Next: Time complexity of array ops →"
        ),

        // ── INTERMEDIATE QUIZ — ARRAYS ───────────────────────────────────
        CSCard(
            topic: .arrays,
            difficulty: .intermediate,
            cardType: .quiz,
            title: "Array Access Time Complexity",
            body: "What is the time complexity of accessing an element in an array by its index (e.g., `arr[5]`)?",
            quizOptions: [
                QuizOption(text: "O(1) — Constant", isCorrect: true,
                           explanation: "Correct! Arrays store elements in contiguous memory, so any index can be reached in one step, regardless of array size."),
                QuizOption(text: "O(n) — Linear", isCorrect: false,
                           explanation: "O(n) would mean checking every element — that's what happens when you *search* for a value, not when you access by index."),
                QuizOption(text: "O(log n) — Logarithmic", isCorrect: false,
                           explanation: "O(log n) is typical for binary search. Direct index access is faster than that — it's O(1)."),
                QuizOption(text: "O(n²) — Quadratic", isCorrect: false,
                           explanation: "O(n²) is characteristic of nested loops, not array index access. That's way slower than necessary here.")
            ],
            relatedTopics: [.complexity],
            nextCardHint: "Next: Big-O Notation →"
        ),

        // ── INTERMEDIATE CONCEPT — BIG-O ─────────────────────────────────
        CSCard(
            topic: .complexity,
            difficulty: .intermediate,
            cardType: .concept,
            title: "Big-O Notation Explained",
            body: "Big-O notation describes how the *runtime or space* of an algorithm grows relative to its input size (n). It tells you the worst-case scenario.\n\nCommon complexities from fastest to slowest:\n• O(1) — Constant\n• O(log n) — Logarithmic\n• O(n) — Linear\n• O(n log n) — Linearithmic\n• O(n²) — Quadratic\n• O(2ⁿ) — Exponential",
            relatedTopics: [.sorting, .searching],
            nextCardHint: "Next: Binary Search →"
        ),

        // ── INTERMEDIATE CODE — RECURSION ────────────────────────────────
        CSCard(
            topic: .recursion,
            difficulty: .intermediate,
            cardType: .code,
            title: "Recursion: Fibonacci",
            body: "A recursive function calls itself with a smaller input until it reaches a *base case*. The Fibonacci sequence is a classic example: fib(n) = fib(n-1) + fib(n-2), with base cases at 0 and 1.",
            codeSnippet: """
func fibonacci(_ n: Int) -> Int {
    // Base cases
    if n == 0 { return 0 }
    if n == 1 { return 1 }

    // Recursive case
    return fibonacci(n - 1) + fibonacci(n - 2)
}

print(fibonacci(10))  // 55

// ⚠️ This naive version is O(2^n) — very slow for large n.
// A memoized or iterative version runs in O(n).
""",
            codeLanguage: "swift",
            relatedTopics: [.dynamicProg],
            nextCardHint: "Next: Memoization →"
        ),

        // ── ADVANCED CONCEPT — DYNAMIC PROGRAMMING ───────────────────────
        CSCard(
            topic: .dynamicProg,
            difficulty: .advanced,
            cardType: .concept,
            title: "What is Dynamic Programming?",
            body: "Dynamic programming (DP) solves problems by breaking them into overlapping subproblems and *caching* (memoizing) results so each subproblem is only solved once.\n\nKey insight: if the same subproblem appears multiple times, compute it once and store the answer.\n\nTwo main approaches:\n• **Top-down (memoization)** — recurse and cache\n• **Bottom-up (tabulation)** — fill a table iteratively",
            relatedTopics: [.recursion, .arrays],
            nextCardHint: "Next: DP — Fibonacci with memoization →"
        ),

        // ── ADVANCED CODE — DP MEMOIZATION ───────────────────────────────
        CSCard(
            topic: .dynamicProg,
            difficulty: .advanced,
            cardType: .code,
            title: "Memoized Fibonacci — O(n)",
            body: "By caching results we avoid recomputing the same values, reducing Fibonacci from O(2ⁿ) to O(n) time and O(n) space.",
            codeSnippet: """
func fibonacci(_ n: Int, memo: inout [Int: Int]) -> Int {
    if n <= 1 { return n }
    if let cached = memo[n] { return cached }

    let result = fibonacci(n - 1, memo: &memo) +
                 fibonacci(n - 2, memo: &memo)
    memo[n] = result
    return result
}

var memo = [Int: Int]()
print(fibonacci(50, memo: &memo))  // 12586269025 — instant!
""",
            codeLanguage: "swift",
            relatedTopics: [.recursion, .hashTables],
            nextCardHint: "Next: DP — Coin Change problem →"
        ),

        // ── TRIVIA ───────────────────────────────────────────────────────
        CSCard(
            topic: .sorting,
            difficulty: .beginner,
            cardType: .trivia,
            title: "Did You Know? The Origin of Bubble Sort",
            body: "Bubble sort gets its name from the way smaller elements \"bubble\" to the top of the list with each pass. It was first described in the 1950s and is famous for being easy to understand — but with O(n²) complexity, it's almost never used in production code.\n\nFun fact: even the inventor of the algorithm reportedly said he wished he had named it differently.",
            triviaSource: "Knuth, D.E. — The Art of Computer Programming, Vol. 3",
            relatedTopics: [.sorting, .complexity]
        ),
    ]
}
