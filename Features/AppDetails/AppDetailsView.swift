import SwiftUI

struct AppDetailsView: View {
    let app: StoreApp

    var body: some View {
        List {
            Section {
                Text(app.name).font(.title.bold())
                Text(app.subtitle).foregroundStyle(.secondary)
                LabeledContent("app.version", value: app.version)
                LabeledContent("app.category", value: app.category.localizedTitle)
            }
            Section("app.description") { Text(app.description) }
            Section {
                Text("app.install.placeholder").foregroundStyle(.secondary)
            }
        }
        .navigationTitle(app.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
