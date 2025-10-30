# UI & UX Guidelines

Provide the design rules AI agents must follow when editing widgets, themes, or assets.

## Design System
- Primary font: TODO (e.g., Quicksand, Roboto). Stored under `assets/fonts/`.
- Color palette: TODO (list primary/secondary/neutral colors with hex codes).
- Iconography: TODO (SVG assets path, naming conventions).

## Layout Principles
- Use responsive layouts (`LayoutBuilder`, `MediaQuery`) for breakpoints at TODO px.
- Maintain consistent padding using `EdgeInsets.symmetric(horizontal: TODO, vertical: TODO)`.
- Prefer composition with small widgets instead of large build methods (>200 lines).

## Accessibility
- Text scale: ensure widgets respect `MediaQuery.textScaleFactor`.
- Contrast ratios: TODO (minimum acceptable values).
- Localization: every user-facing string through `AppLocalizations.of(context)`.

## Navigation
- Router: TODO (e.g., `go_router`). Define routes in `lib/router/app_router.dart`.
- Route naming convention: TODO.

## Assets & Branding
- Splash / launcher assets generated with `flutter_native_splash` and `flutter_launcher_icons`.
- Brand logo variants: TODO (file paths per theme/flavor).

## QA Visual Checklist
- [ ] Screens match latest Figma mocks.
- [ ] Animations adhere to motion guidelines (TODO link).
- [ ] Widgets tested on light/dark mode and high-contrast settings.

Update this document when brand guidelines evolve or you add new UI utilities (themes, typography helpers, layout widgets).
