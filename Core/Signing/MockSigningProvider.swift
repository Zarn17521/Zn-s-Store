import Foundation

/// Preview-only provider. It cannot sign, install, or refresh apps.
struct MockSigningProvider: SigningProvider {
    let capabilities = SigningCapabilities(
        canSign: false, canInstall: false, canRefresh: false,
        providerName: "Preview only"
    )

    func inspectAvailability() async throws -> SigningCapabilities {
        capabilities
    }
}
