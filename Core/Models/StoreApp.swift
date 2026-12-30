import Foundation

struct StoreApp: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let subtitle: String
    let category: StoreCategory
    let version: String
    let description: String
}
