# Zn’s Store

**Myanmar-first independent iOS app catalog** for iPhone and iPad.

Phase 0 is a source scaffold only. It does not sign, install, sideload, or distribute IPA files. No Apple credentials or signing certificates are included.

## Product principles
- Native SwiftUI client for iPhone and iPad.
- Burmese and English localization.
- Backend-driven catalog; no bundled third-party IPA files.
- Signing integrations are provider adapters, not private-API dependencies.
- Credentials remain on-device in Keychain when a supported signing provider is implemented.
- Every signing/install capability must respect Apple's current platform rules.

## Repository layout
- `App/` — SwiftUI application entry and root navigation.
- `Features/` — Home, search, categories, and app details.
- `Core/` — domain models, repository contracts, signing adapters, and security contracts.
- `Resources/` — localization resources.
- `Docs/` — architecture and development plan.
- `.github/workflows/` — source-only validation. No iOS build is triggered.

## Open in Xcode
This scaffold uses XcodeGen:
1. Install XcodeGen on a macOS build environment.
2. Run `xcodegen generate`.
3. Open `ZnStore.xcodeproj`.
4. Select an iPhone or iPad simulator and build.

No Mac is needed to edit this repository. A cloud macOS build can be configured later after Phase 0 review and explicit approval.

## Current status
- [x] Phase 0 source structure
- [x] SwiftUI starter screens
- [x] Burmese + English strings
- [x] Catalog and signing adapter interfaces
- [x] Source-only GitHub validation workflow
- [ ] Real backend
- [ ] Real signing provider
- [ ] Install / refresh integration
- [ ] Device testing
