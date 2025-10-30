# Runtime Configuration & Flavors

Map each flavor/environment to its configuration so AI agents can reason about feature flags and environment-specific behavior.

## Flavor Matrix
| Flavor | Bundle / App ID | Base API URL | Firebase Project | Notes |
| --- | --- | --- | --- | --- |
| dev | TODO | TODO | TODO | Debug logging enabled |
| stg | TODO | TODO | TODO | Mirrors prod data schema |
| prod | TODO | TODO | TODO | Production credentials |

## Entry Points
- `lib/main_dev.dart`
- `lib/main_stg.dart`
- `lib/main_prod.dart`

Ensure each entrypoint wires up environment-specific dependencies before bootstrapping the app.

## Environment Variables
| Key | Description | Defined In | Default |
| --- | --- | --- | --- |
| `APP_ENV` | Controls flavor-dependent behavior on desktop targets | build scripts | `dev` |
| `TODO` | TODO | TODO | TODO |

## Remote Config Keys
| Key | Description | Default | Notes |
| --- | --- | --- | --- |
| `feature_some_toggle` | TODO | `false` | Controlled via Firebase Remote Config |
| TODO | TODO | TODO | TODO |

## Secrets Management
- TODO: Outline `.env` / secret injection strategy.
- TODO: Document key rotation or access instructions.

Keep this document accurate so AI helpers understand which configuration to touch and how to validate behavior in each environment.
