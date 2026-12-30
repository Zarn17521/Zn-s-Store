import SwiftUI

struct StoreRootView: View {
    var body: some View {
        TabView {
            StoreHomeView()
                .tabItem { Label("tab.home", systemImage: "house") }
            SearchView()
                .tabItem { Label("tab.search", systemImage: "magnifyingglass") }
            CategoriesView()
                .tabItem { Label("tab.categories", systemImage: "square.grid.2x2") }
            SettingsView()
                .tabItem { Label("tab.settings", systemImage: "gearshape") }
        }
        .tint(.blue)
    }
}
