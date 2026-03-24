//
//  CSSwipeApp.swift
//  CSSwipe
//
//  App entry point. Injects shared ViewModels into the environment
//  so all child views can access them.
//

import SwiftUI

@main
struct CSSwipeApp: App {

    @StateObject private var progressVM = ProgressViewModel()
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                RootTabView()
                    .environmentObject(progressVM)
            } else {
                OnboardingView()
                    .environmentObject(progressVM)
            }
        }
    }
}
