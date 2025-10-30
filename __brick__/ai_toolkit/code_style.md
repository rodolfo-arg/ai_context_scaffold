# Code Style & Architecture Guardrails

Summarize the non-negotiable patterns AI agents must follow. Edit the TODO sections with actual project rules.

## Dart & Flutter Conventions
- Prefer `flutter_lints` defaults; address all analyzer warnings before merge.
- Use `flutter format` (or `dart format`) with the default line length of 100. (TODO: update if project differs.)
- Keep imports ordered: Flutter SDK, third-party packages, local packages.
- Enforce null-safety (`late` only when justified with comments).

## State Management
- Primary pattern: `TODO: e.g. Bloc + Freezed + Repository`.
- Widgets should remain declarative; push business logic into controllers/cubits.
- When introducing a new Bloc/Cubit, define events/states in separate files and test reducers.

## Project Layers
- Presentation → Application → Domain → Data. Respect dependency direction (UI depends on domain abstractions, not concrete data sources).
- Repository interfaces live in the domain layer; implementations belong in the data layer with clear platform integrations.
- Keep cross-layer DTO ↔ entity mapping in factories or mappers (no inline JSON parsing in widgets).

## Naming
- Feature folders named `feature_name/` with `view`, `bloc`, `models`, and `widgets` subfolders.
- Files use `snake_case.dart`. Classes use `PascalCase`, private members `_camelCase`.
- Tests mirror source paths (e.g., `lib/feature_x/view/` → `test/feature_x/view/`).

## Error Handling
- Wrap external API calls with typed failures (`Either`/`Result` pattern) instead of throwing raw exceptions.
- Surface user-friendly messages through localized strings.

## Documentation & Comments
- Use doc comments (`///`) on public classes, methods, and important enums.
- Add inline comments only when explaining *why* something exists, not *what* it does.

## TODO Checklist
- [ ] Replace placeholders with concrete frameworks, libraries, and folder names used by this project.
- [ ] Mention any code generation (Freezed, JsonSerializable, build_runner) or formatting specifics.
- [ ] Document architectural divergences if your project deviates from the default Clean Architecture assumptions above.
