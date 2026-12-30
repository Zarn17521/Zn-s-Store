import Foundation

enum StoreCategory: String, Codable, CaseIterable {
    case apps, games, emulators, tools

    var localizedTitle: String {
        switch self {
        case .apps: return NSLocalizedString("category.apps", comment: "")
        case .games: return NSLocalizedString("category.games", comment: "")
        case .emulators: return NSLocalizedString("category.emulators", comment: "")
        case .tools: return NSLocalizedString("category.tools", comment: "")
        }
    }

    var symbol: String {
        switch self {
        case .apps: return "app"
        case .games: return "gamecontroller"
        case .emulators: return "cpu"
        case .tools: return "wrench.and.screwdriver"
        }
    }
}
