# Architecture Overview

> Replace all TODO sections with the actual architecture details of your Flutter project.

## High-Level Diagram
```
TODO: ASCII or mermaid diagram showing layers (Presentation → Application → Domain → Data → Platform)
```

## Modules & Packages
| Package / Module | Responsibility | Depends On | Notes |
| --- | --- | --- | --- |
| `apps/<app_name>` | Flutter entrypoint + DI wiring | TODO | TODO |
| `packages/core_ui` | TODO | TODO | TODO |
| `packages/domain` | TODO | TODO | TODO |
| `packages/data_providers` | TODO | TODO | TODO |

## Layering Rules
- Presentation depends on Application/Domain abstractions only.
- Domain exposes pure Dart business logic; no Flutter imports.
- Data layer handles serialization, network, storage, and platform bridges.
- Shared utilities live in dedicated packages (avoid deep relative imports).

## Dependency Injection
- Container: TODO (e.g., `get_it`, `riverpod`, `injectable`).
- Registration location: TODO (file path).
- Lifetime scopes: TODO (singleton vs scoped vs factory).

## State Management
- Pattern: TODO (Bloc, Riverpod, ValueNotifier, etc.).
- Folder structure per feature: TODO (e.g., `feature_name/view`, `feature_name/bloc`).
- Navigation: TODO (e.g., `go_router` configuration location).

## Data Flow
1. UI dispatches intent through state management layer.
2. Use case / controller invokes repository abstractions.
3. Repository coordinates data sources (network, cache, platform channels).
4. Results mapped back into presentation models for widgets.

## Cross-Cutting Concerns
- Logging: TODO (package, configuration).
- Analytics: TODO (events + naming conventions).
- Error handling: TODO (failure objects, user messaging strategy).
- Feature toggles / Remote Config: TODO (file path, update process).

Keep this document in sync whenever you add a new package, change DI wiring, or adopt new architectural patterns. AI agents rely on it to understand allowed dependencies and layering constraints.
