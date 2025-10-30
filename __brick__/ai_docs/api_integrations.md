# API & Service Integrations

Document every external service the app touches so AI agents know how to interact with them safely.

## Authentication
- Provider: TODO (Firebase Auth, OAuth2, custom backend, etc.)
- Flows: TODO (email/password, Apple, Google)
- Token storage strategy: TODO (secure storage, shared preferences)

## Backend Services
| Service | Base URL | SDK / Client | Auth | Notes |
| --- | --- | --- | --- | --- |
| TODO | TODO | TODO | TODO | TODO |
| TODO | TODO | TODO | TODO | TODO |

## Real-time / Streaming
- TODO: Document sockets, Firestore listeners, or platform channels.

## Remote Config
- Provider: TODO (Firebase Remote Config?).
- Sync strategy: TODO (fetch interval, default JSON file path).
- Keys overview: TODO (list key → description → default value).

## Third-Party SDKs
- Analytics: TODO (e.g., Firebase Analytics, Segment) — mention initialization location.
- Crash reporting: TODO (Sentry, Crashlytics) — configuration requirements.
- Payments / subscriptions: TODO — environment setup, sandbox accounts.

## Error Handling
- Standardized error wrapper: TODO (e.g., `AppFailure`).
- Retry/backoff policy: TODO.
- Alerting/escalation: TODO (PagerDuty, Slack channel).

Update this file whenever you add a new integration, rotate credentials, or change endpoints. Link to official docs when available.
