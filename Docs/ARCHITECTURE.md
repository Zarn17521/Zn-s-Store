# Architecture

## Client
SwiftUI application targeting iPhone and iPad. UI is independent from catalog transport and signing implementation.

## Catalog
`CatalogRepository` is the boundary for a future HTTPS API. Catalog metadata is not an IPA installation mechanism.

## Signing adapters
`SigningProvider` describes capabilities exposed by a provider. Phase 0 ships only `MockSigningProvider`, which cannot sign, install, or refresh. Future SideStore/BariStore integrations require documented supported interfaces and user-initiated handoff.

## Security
- Do not send Apple Account passwords or private signing keys to the catalog backend.
- Store secrets in Keychain only when a real provider is implemented.
- Use HTTPS and authenticated upload APIs.
- Verify artifact hashes and independently validate signatures/provenance.
- Do not treat SHA-256 equality as proof that an IPA is benign.
- No private API, entitlement bypass, or certificate-sharing feature is part of this design.

## Distribution
The app's own distribution and third-party IPA installation are separate concerns. All installation paths must comply with Apple's current regional, account, signing, and provisioning requirements.
