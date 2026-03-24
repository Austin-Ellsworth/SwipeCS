//
//  FilterSheet.swift
//  CSSwipe
//
//  Bottom sheet for filtering the feed by topic and difficulty.
//

import SwiftUI

struct FilterSheet: View {

    @ObservedObject var feedVM: FeedViewModel
    @Environment(\.dismiss) var dismiss

    // Local state mirrors feedVM so changes are applied on "Apply"
    @State private var topic: Topic? = nil
    @State private var difficulty: Difficulty? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section("Topic") {
                    // All topics option
                    Button {
                        topic = nil
                    } label: {
                        HStack {
                            Text("All Topics")
                            Spacer()
                            if topic == nil {
                                Image(systemName: "checkmark").foregroundStyle(.blue)
                            }
                        }
                    }
                    .foregroundStyle(.primary)

                    ForEach(Topic.allCases) { t in
                        Button {
                            topic = t
                        } label: {
                            HStack {
                                Image(systemName: t.icon).foregroundStyle(t.color)
                                Text(t.rawValue)
                                Spacer()
                                if topic == t {
                                    Image(systemName: "checkmark").foregroundStyle(.blue)
                                }
                            }
                        }
                        .foregroundStyle(.primary)
                    }
                }

                Section("Difficulty") {
                    Button {
                        difficulty = nil
                    } label: {
                        HStack {
                            Text("All Levels")
                            Spacer()
                            if difficulty == nil {
                                Image(systemName: "checkmark").foregroundStyle(.blue)
                            }
                        }
                    }
                    .foregroundStyle(.primary)

                    ForEach(Difficulty.allCases, id: \.self) { d in
                        Button {
                            difficulty = d
                        } label: {
                            HStack {
                                Text(d.icon + " " + d.rawValue)
                                Spacer()
                                if difficulty == d {
                                    Image(systemName: "checkmark").foregroundStyle(.blue)
                                }
                            }
                        }
                        .foregroundStyle(.primary)
                    }
                }
            }
            .navigationTitle("Filter Feed")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Apply") {
                        feedVM.applyFilter(topic: topic, difficulty: difficulty)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
            .onAppear {
                topic = feedVM.selectedTopic
                difficulty = feedVM.selectedDifficulty
            }
        }
        .presentationDetents([.medium, .large])
    }
}
