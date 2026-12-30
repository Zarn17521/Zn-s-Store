import SwiftUI

struct CategoriesView: View {
    var body: some View {
        NavigationStack {
            List(StoreCategory.allCases, id: \.self) { category in
                Label(category.localizedTitle, systemImage: category.symbol)
            }
            .navigationTitle("tab.categories")
        }
    }
}
