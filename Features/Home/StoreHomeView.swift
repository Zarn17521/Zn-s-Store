import SwiftUI

struct StoreHomeView: View {
    private let featured = [
        StoreApp(id: "sample-game", name: "Sample Game",
                 subtitle: "Featured app placeholder", category: .games,
                 version: "1.0.0", description: "Catalog placeholder. No IPA is bundled.")
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("store.title").font(.largeTitle.bold())
                        Text("store.tagline").foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 8)
                }
                Section("home.featured") {
                    ForEach(featured) { app in
                        NavigationLink {
                            AppDetailsView(app: app)
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(app.name).font(.headline)
                                Text(app.subtitle).font(.subheadline).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("store.title")
        }
    }
}
