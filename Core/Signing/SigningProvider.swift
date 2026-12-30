import Foundation

struct SigningCapabilities: Codable, Hashable {
    let canSign: Bool
    let canInstall: Bool
    let canRefresh: Bool
    let providerName: String
}

enum SigningProviderError: Error {
    case unavailable
    case unsupportedOperation
    case userActionRequired
}

/// Adapter boundary only. Implementations must use documented, permitted workflows.
/// Never collect or upload an Apple Account password to the Zn’s Store backend.
protocol SigningProvider {
    var capabilities: SigningCapabilities { get }
    func inspectAvailability() async throws -> SigningCapabilities
}
