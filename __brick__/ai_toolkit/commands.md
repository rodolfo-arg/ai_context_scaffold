# Frequently Used Commands

Reference these when asking an AI agent to run tasks. Replace placeholders with the real project values before delegating work.

## Environment & Toolchain
- `asdf install` — install tool versions defined in `.tool-versions`.
- `asdf where flutter` — show the Flutter SDK path managed by asdf.
- `flutter doctor` — verify system dependencies after onboarding.
- `dart pub global activate melos` — install Melos so shared scripts are available.
- `melos bootstrap` — install package dependencies (even if only the root app is present).

## Flutter Development
- `flutter run -t lib/main.dart` — launch the default entrypoint.
- `flutter run --flavor <env> -t lib/feature/view/app.dart` — TODO: add flavors once configured.
- `flutter build <platform>` — build artifacts for release (macos, ios, android, web, windows).

## Melos Scripts (default)
```
melos run analyze
melos run format
melos run test
melos run gen-l10n
melos run build-runner
```
Update this section when you add new scripts in `melos.yaml` (e.g., deploy, coverage upload, integration tests).

## L10n & Assets
- `flutter gen-l10n` — regenerate localization files.
- `dart run flutter_launcher_icons` — refresh app icons (add config before running).
- `dart run flutter_native_splash:create` — rebuild splash assets (configure `flutter_native_splash` first).

## Remote Config & APIs
- TODO: Document scripts for backend integrations, Firebase configuration, or API schema generation.

## QA & Release
- `flutter test --coverage` (or `melos run test`) — run the test suite before merging.
- TODO: Add build/deploy pipelines (e.g., `melos run build-all`, `melos run deploy-<env>`) once established.

Keep this list short and accurate. Each time you add automation or discover a high-usage command, append it here so AI agents can operate hands-free.
