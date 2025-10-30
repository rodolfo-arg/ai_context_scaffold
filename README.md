# ai_context_scaffold

[![Powered by Mason](https://img.shields.io/endpoint?url=https%3A%2F%2Ftinyurl.com%2Fmason-badge)](https://github.com/felangel/mason)

Scaffold a Flutter project with AI-ready documentation, feature-first architecture, and `flutter_bloc` already wired in.

## Prerequisites
1. Install Flutter (via asdf or your preferred installer).
2. Install Dart (bundled with Flutter) and make sure `dart` is on your PATH.
3. Install [Mason CLI](https://pub.dev/packages/mason_cli):
   ```sh
   dart pub global activate mason_cli
   ```
   or via Homebrew on macOS:
   ```sh
   brew tap felangel/mason
   brew install mason
   ```

## Using the Brick Locally
```sh
# 1. Clone or download this repository
cd /path/to/ai_context_scaffold

# 2. (Optional) Test the brick from here
mason make ai_context_scaffold
```

### Install the Brick in Your Workspace
```sh
# In your project workspace or a global templates repo
mason init                                # only if mason.yaml doesn’t exist yet
mason add ai_context_scaffold --path /path/to/ai_context_scaffold
mason get
```

### Generate a New Flutter Project
```sh
mkdir new_flutter_app
cd new_flutter_app
mason make ai_context_scaffold            # answer prompts (project_name)
flutter create .                          # add platform folders if directory was empty
flutter pub get
melos bootstrap
flutter test
flutter run
```

## What You Get
- `ai_toolkit/`, `ai_specs/`, `ai_docs/` – reusable context documentation for AI agents
- `lib/feature/{bloc,cubit,data,domain,view,widgets}` – feature-first architecture starter
- `flutter_bloc` dependency pre-installed, clean `main.dart`, sample Cubit and widget test
- `analysis_options.yaml`, `melos.yaml`, `.tool-versions`, and docs to keep tooling aligned

Update TODO placeholders in the generated docs before sharing the project with AI assistants.
