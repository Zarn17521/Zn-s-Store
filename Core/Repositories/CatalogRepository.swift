import Foundation

protocol CatalogRepository {
    func featuredApps() async throws -> [StoreApp]
    func searchApps(matching query: String) async throws -> [StoreApp]
    func appDetails(id: String) async throws -> StoreApp?
}

/// Local placeholder. Replace with an authenticated HTTPS API implementation.
struct PreviewCatalogRepository: CatalogRepository {
    func featuredApps() async throws -> [StoreApp] { [] }
    func searchApps(matching query: String) async throws -> [StoreApp] { [] }
    func appDetails(id: String) async throws -> StoreApp? { nil }
}
