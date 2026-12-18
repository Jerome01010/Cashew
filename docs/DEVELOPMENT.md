# Development

## Layout
Repo root has `budget/` (the Flutter app), `promotional/`, `scripts/`, `docs/` and `.tools/` (local toolchain, gitignored). Run Flutter commands from `budget/`.

## Toolchain (project-local)
The project needs **Flutter 3.19.6 (Dart 3.3.4)**. Newer Flutter fails dependency resolution (`intl ^0.18.1` vs. `easy_localization`). Upgrading is a later phase, see [ROADMAP.md](ROADMAP.md).

| Piece | Where |
|---|---|
| Flutter 3.19.6 | `.tools/flutter` (git clone of tag `3.19.6`) |
| Pub cache | `.tools/pub-cache` (set via `PUB_CACHE`) |
| JDK 17 (Temurin) | shared: `E:\robopong\tools\jdk` |
| Android SDK | shared: `E:\robopong\tools\android-sdk` |

Activate it in each new terminal:
```
source scripts/env.sh         # Git Bash
. .\scripts\env.ps1           # PowerShell
```

### Setting up from scratch
```
git clone --depth 1 --branch 3.19.6 https://github.com/flutter/flutter.git .tools/flutter
source scripts/env.sh
cd budget
flutter config --android-sdk "$ANDROID_HOME" --jdk-dir "$JAVA_HOME"   # note: stored in your user profile, shared by all Flutter installs
flutter pub get
```
First run is slow: Flutter downloads its Dart SDK and engine through BITS (it took about 40 minutes on a slow connection), `pub get` clones a git dependency (a `file_picker` fork), and the first Gradle build downloads Gradle 7.5 and Android platform 34 (written into the shared SDK).

## Build and run
```
cd budget
flutter build apk --debug      # build/app/outputs/flutter-apk/app-debug.apk
flutter run                    # phone connected over USB, USB debugging on
```
Release builds need `budget/android/key.properties` (gitignored) and a keystore, which this fork doesn't have yet. Use debug builds until then.

## Installing on a phone
Fork app ID: `com.budget.tracker_app.fork`, shown as "Cashew Fork". It installs beside the original Cashew and has its **own empty database**; your data comes in by importing the backup from the original app (Settings, then backup/restore).
- USB: enable Developer options and USB debugging, plug in, `flutter run` or `adb install -r build/app/outputs/flutter-apk/app-debug.apk` (adb is in `<Android SDK>/platform-tools`).
- Without a cable: copy the APK to the phone and open it (allow "install unknown apps").

## Code generation
The database uses Drift. After changing a table in `lib/database/tables.dart`, regenerate:
```
dart run build_runner build --delete-conflicting-outputs
```
Schema snapshots live in `budget/drift_schemas/` (see [DATABASE.md](DATABASE.md)).

## Testing rules
- Test every change on a **copy** of your backup, never on the only one.
- Add unit tests for date and money logic in `budget/test/`. Pure functions (recurrence dates, payday adjustment, net pay) should be testable without the UI.
- Check the app after each migration: install over an existing database, then open the app and confirm old data is intact.
- Run `dart analyze` before committing.

## App ID and Firebase
`budget/android/app/google-services.json` has a second client entry for the fork's package name, copied from the original (needed or the Google services Gradle plugin fails). It points at the original's Firebase project, so Drive sync and Google sign-in will not work until the fork has its own Google Cloud / Firebase project and signing key.

## Commits
Small commits, one concern each. Update [CHANGELOG.md](CHANGELOG.md) under `[Unreleased]` for user-visible changes. See [VERSIONING.md](VERSIONING.md) for tags.
