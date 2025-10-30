# Project Setup & Environment

Use this guide when onboarding new machines or refreshing tooling versions. Replace the TODO markers with your actual configuration details.

## Prerequisites
- Homebrew (macOS) — `https://brew.sh`
- Git — verify `git --version`
- Xcode + Command Line Tools (macOS), Visual Studio 2022 (Windows), Android Studio (all platforms)

## Version Management
We pin toolchain versions with `asdf`.

1. Install asdf:
   ```sh
   git clone https://github.com/asdf-vm/asdf.git ~/.asdf --branch v0.14.1
   echo '. "$HOME/.asdf/asdf.sh"' >> ~/.zshrc
   source ~/.zshrc
   ```
2. Install required plugins (matching `.tool-versions`):
   ```sh
   asdf plugin add flutter
   asdf plugin add java
   # TODO: add any other plugins you track (node, dart, ruby, etc.)
   asdf install
   ```
3. Expose Flutter SDK for editors:
   ```sh
   export FLUTTER_ROOT="$(asdf where flutter)"
   ```

## Global Dart Tools
```sh
dart pub global activate mason_cli
dart pub global activate melos
# Add more: dart pub global activate exports
#           dart pub global activate patrol
export PATH="$PATH:$HOME/.pub-cache/bin"
```
Restart the shell to load the new PATH.

## Repository Bootstrap
```sh
flutter create .                            # Only if platform folders don't exist yet
flutter pub get                              # Fetch dependencies for the root app
melos bootstrap                              # Install workspace packages/scripts
melos run format                             # Optional sanity pass
```

## Platform Notes
- **macOS:** `brew install ninja` before building desktop targets.
- **Windows:** Launch VS Code/terminal as Administrator for builds that touch system resources. Ensure `%PATH%` includes `%USERPROFILE%\AppData\Local\Pub\Cache\bin`.
- **Linux:** TODO add distro-specific dependencies if applicable.

## Credentials & Secrets
- TODO: Document how to access Firebase configs, keystores, API keys, etc.
- TODO: Note any `.env` or secret management process.

Keep this document under version control so every AI-guided session can quote the latest setup steps without relying on tribal knowledge.
