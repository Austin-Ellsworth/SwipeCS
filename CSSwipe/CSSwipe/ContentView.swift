//
//  ContentView.swift
//  CSSwipe
//
//  Root tab bar. Four tabs: Feed, Explore, Bookmarks, Progress.
//

import SwiftUI

struct RootTabView: View {

    @EnvironmentObject var progressVM: ProgressViewModel
    @State private var selectedTab: Int = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            FeedView()
                .tabItem { Label("Feed", systemImage: "play.rectangle.on.rectangle") }
                .tag(0)

            ExploreView()
                .tabItem { Label("Explore", systemImage: "square.grid.2x2") }
                .tag(1)

            BookmarksView()
                .tabItem { Label("Saved", systemImage: "bookmark.fill") }
                .tag(2)

            ProgressDashboardView()
                .tabItem { Label("Progress", systemImage: "chart.bar.fill") }
                .tag(3)
        }
        .tint(.blue)
        .onAppear { styleTabBar() }
    }

    /// Make the tab bar dark and translucent so it blends with the feed
    /// instead of appearing as a stark white iOS bar over dark content.
    private func styleTabBar() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.black.withAlphaComponent(0.85)

        // Normal state — dimmed white
        let normal = appearance.stackedLayoutAppearance.normal
        normal.iconColor     = UIColor.white.withAlphaComponent(0.45)
        normal.titleTextAttributes = [.foregroundColor: UIColor.white.withAlphaComponent(0.45)]

        // Selected state — full white
        let selected = appearance.stackedLayoutAppearance.selected
        selected.iconColor     = UIColor.white
        selected.titleTextAttributes = [.foregroundColor: UIColor.white]

        UITabBar.appearance().standardAppearance   = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}

#Preview {
    RootTabView()
        .environmentObject(ProgressViewModel())
}
