# Release Process

Document the platform-specific steps required to ship updates. AI agents can reference this when preparing release branches or CI pipelines.

## Preconditions
- All specs in `ai_specs/` linked to the release are verified and archived.
- Version bump committed in `pubspec.yaml` (update `version:` and app build numbers).
- Changelog entry drafted and reviewed.

## macOS / iOS
1. `melos run build-macos` / `melos run build-ipa`.
2. TODO: Add code signing requirements (certificates, provisioning profiles).
3. TODO: Notarization / TestFlight upload instructions.

## Android
1. Ensure `android/key.properties` points to the correct keystore.
2. `melos run build-android` to produce `.aab`.
3. TODO: Play Console upload checklist (tracks, release notes, testers).

## Web
1. `melos run build-web-all` to produce environment-specific bundles.
2. `melos run deploy-<flavor>` to deploy via Firebase Hosting.
3. TODO: CDN cache invalidation steps if needed.

## Windows
1. Run terminal as Administrator.
2. `melos run build-windows`.
3. Copy required Visual C++ runtime DLLs into installer package.
4. TODO: Signing and installer generation (MSIX, Inno Setup, etc.).

## Post-Release
- Monitor analytics dashboards and crash reports for 24–48 hours.
- Prepare retro notes in `ai_specs/templates/verification_log_template.md`.
- Tag release in source control (`git tag vX.Y.Z`).

Keep this file synchronized with your actual release automation or CI pipelines. Link to any external runbooks if the process spans multiple teams.
