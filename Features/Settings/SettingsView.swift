import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("settings.language") {
                    Text("settings.language.system")
                    Text("settings.language.note")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                Section("settings.about") {
                    LabeledContent("settings.version", value: "0.1.0")
                    Text("settings.phase0")
                }
            }
            .navigationTitle("tab.settings")
        }
    }
}
