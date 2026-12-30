import Foundation

struct ArtifactVerificationResult: Codable, Hashable {
    let sha256: String
    let isTrusted: Bool
    let message: String
}

/// Future artifact verification contract. A matching hash alone does not prove
/// that an IPA is safe or correctly signed.
protocol ArtifactVerifier {
    func verify(data: Data, expectedSHA256: String) async throws -> ArtifactVerificationResult
}
