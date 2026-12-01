import SwiftUI

enum MiroraTab: String, CaseIterable {
    case home, journal, insights, profile

    var title: String {
        switch self {
        case .home: "Ana Sayfa"
        case .journal: "Günlük"
        case .insights: "İçgörüler"
        case .profile: "Profil"
        }
    }

    var icon: String {
        switch self {
        case .home: "moon.stars"
        case .journal: "book"
        case .insights: "chart.bar"
        case .profile: "person"
        }
    }
}

struct MainTabView: View {
    @State private var selectedTab: MiroraTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(MiroraTab.allCases, id: \.self) { tab in
                Group {
                    switch tab {
                    case .home: HomeView()
                    case .journal: JournalView()
                    case .insights: InsightsView()
                    case .profile: SettingsView()
                    }
                }
                .tabItem {
                    Label(tab.title, systemImage: tab.icon)
                }
                .tag(tab)
            }
        }
        .tint(.mirViolet)
    }
}
