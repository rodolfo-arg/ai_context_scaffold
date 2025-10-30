# Troubleshooting & Known Issues

Document recurring issues so AI agents can suggest correct fixes quickly. Replace TODO blocks with project-specific failure modes.

## Build Failures
- **Localization file missing (`app_localizations.dart`)**
  ```sh
  flutter clean
  flutter gen-l10n
  flutter pub get
  ```
- **Missing generated files**
  ```sh
  dart run build_runner build --delete-conflicting-outputs
  ```
- **CMake/Ninja errors on macOS** — ensure `brew install ninja` completed and Xcode command-line tools are installed.

## Flutter Bloc Issues
- Hot restart not reflecting state changes? Confirm Cubits/Blocs are provided above the widget that consumes them.
- Unexpected state resets between navigations? Make sure route-level providers use `BlocProvider.value` or `MultiBlocProvider` where appropriate.

## Windows Specific
- Run terminal as Administrator before invoking desktop build commands (`flutter build windows`).
- Copy required Visual C++ runtime DLLs into the debug build directory if debugging a release build. (TODO: list required DLLs once known.)

## Remote Config / API Pipelines
- TODO: Document scripts for regenerating API clients, syncing Firebase Remote Config, or seeding local fixtures.
- TODO: Note environment variables that must be present before running deploy scripts.

## TODO: Project-Specific Issues
- TODO: Link to crash reports, analytics dashboards, or issue trackers.
- TODO: Note brittle areas where AI should tread carefully (e.g., audio pipelines, proprietary integrations).

Keep this file current so the bootstrap process warns AI agents about landmines before they break the build.
