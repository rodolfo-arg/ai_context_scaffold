# {{project_name.titleCase()}}

## Table of Contents
- [Overview](#overview)
- [Project Structure](#project-structure)
- [Tooling & Setup](#tooling--setup)
- [Testing](#testing)
- [Conventional Commits](#conventional-commits)
- [Melos Commands](#melos-commands)
- [AI Context Folders](#ai-context-folders)

## Overview
This scaffold bootstraps a Flutter application with a clean architecture layout, bloc-friendly wiring, and documentation that keeps AI agents productive. Customize the TODO sections across the docs before inviting an assistant into the repo.

## Project Structure
```
{{project_name.snakeCase()}}/
├── .tool-versions               # asdf toolchain pins (Flutter, Java, etc.)
├── ai_docs/                     # Persistent knowledge base (architecture, domain, API)
├── ai_specs/                    # Task requirements, plans, verification logs
├── ai_toolkit/                  # Commands, workflows, coding standards
├── docs/                        # Additional documentation (e.g., Mason instructions)
├── lib/
│   ├── feature/
│   │   ├── bloc/                # Bloc implementations (use if Cubit not enough)
│   │   ├── cubit/               # Cubit classes + states
│   │   ├── data/                # Data sources, repositories, dto mappers
│   │   ├── domain/              # Entities, value objects, use cases
│   │   ├── view/                # Screens, routes, root App widget
│   │   └── widgets/             # Reusable UI components for the feature
│   └── core/                    # TODO: Add shared services, theme, utils (create as needed)
├── test/
│   ├── feature/                 # Mirrors lib/feature structure for tests
│   └── widget_test.dart         # Default widget smoke test
├── analysis_options.yaml        # Static analysis rules (`flutter_lints` baseline)
├── melos.yaml                   # Shared scripts + workspace configuration
├── pubspec.yaml                 # Declares flutter_bloc and project dependencies
└── README.md                    # This file
```

Add additional packages (e.g., `packages/`, `modules/`) as the codebase grows.

## Tooling & Setup
1. Install toolchain versions via `asdf` (see `.tool-versions` and `ai_toolkit/project_setup.md`).
2. Activate global Dart tools: `dart pub global activate mason_cli melos` (add more as needed).
3. If this scaffold was generated into an empty directory, run `flutter create .` once to add platform folders (`android/`, `ios/`, `macos/`, `web/`, etc.).
4. Fetch dependencies and bootstrap scripts:
   ```sh
   flutter pub get
   melos bootstrap
   ```
5. Launch the app:
   ```sh
   flutter run -t lib/main.dart
   ```
   Add flavors later by wiring environment entrypoints (see `ai_docs/runtime_configuration.md`).

## Testing
- **Static analysis:** `melos run analyze`
- **Formatting:** `melos run format`
- **Unit & widget tests:** `melos run test`
- **Integration tests:** Add dedicated scripts (e.g., `melos run integration-test`) once tooling is available.
- Follow `ai_toolkit/testing_guidelines.md` for detailed expectations per task.

## Conventional Commits
Adopt conventional commits to keep history searchable and automate changelog generation.
```
<type>(optional scope): <summary>

<body>

<footer>
```
- Common types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`.
- Include breaking changes with `BREAKING CHANGE:` in the footer.

## Melos Commands
`melos.yaml` centralizes common scripts:
- `melos run analyze` — `dart analyze .`
- `melos run format` — `dart format lib test --set-exit-if-changed`
- `melos run test` — `flutter test --coverage`
- `melos run gen-l10n` — `flutter gen-l10n`
- `melos run build-runner` — `dart run build_runner build --delete-conflicting-outputs`

Add or update scripts as new tooling is adopted (e.g., code generation, deployments, coverage upload).

## AI Context Folders
- **`ai_toolkit/`** — Bootstrap instructions, commands, code style. Start every AI session with `ai_toolkit/bootstrap.md`.
- **`ai_specs/`** — Capture requirements, plans, and verification logs for each task. Archive completed specs for traceability.
- **`ai_docs/`** — Persistent architecture, domain, and integration knowledge.

Keep these docs current; AI output quality depends on the accuracy of this context.
