# Testing & Verification Expectations

Define the verification gates an AI agent must satisfy before marking a task complete.

## Automated Tests
- Run `melos run test` before requesting review.
- Unit tests live under `test/` mirroring the `lib/` structure. Add new tests for each Cubit/Bloc, repository, and mapper touched.
- Widget tests required for UI changes. Add golden tests if the project uses them (TODO: document package and baselines).
- Integration tests executed with `patrol` or `flutter drive` when end-to-end coverage is needed. Note stable environments once configured.

## Static Analysis
- `dart analyze` (or `melos run analyze`) must return zero warnings.
- `dart format --set-exit-if-changed lib test` (or `melos run format`) ensures no formatting drift.
- Add custom linters (e.g., `melos run enforce-imports`) here when introduced.

## Manual QA Checklist
- [ ] Validate the feature on relevant platforms/devices.
- [ ] Verify behavior across configured flavors/environments (add once available).
- [ ] Check localization coverage for new strings.
- [ ] Capture screenshots or screen recordings if UI changed significantly.

## Release Readiness
- Bump `pubspec.yaml` version when preparing a store release (TODO: document workflow).
- Update changelog/release notes template in `ai_specs/templates/verification_log_template.md`.

Whenever you add or remove gates, update this document and mention it in `ai_toolkit/bootstrap.md` so AI agents pick up the change automatically.
