# Development

## Layout
Repo root has `budget/` (the Flutter app), `promotional/`, `scripts/` and `docs/`. Run Flutter commands from `budget/`.

## Build and run
```
cd budget
flutter pub get
flutter run            # connected Android phone or emulator
flutter build apk --release
```
Dart SDK `>=3.0.0`. Android only; the `web/` folder is not maintained in this fork.

## Before the first change
1. Export a backup from the original app and keep that file untouched.
2. Change `applicationId` in `budget/android/app/build.gradle` (currently `com.budget.tracker_app`) and the display name, so the fork installs beside the original.
3. Build and run the unmodified fork.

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

## Commits
Small commits, one concern each. Update [CHANGELOG.md](CHANGELOG.md) under `[Unreleased]` for user-visible changes. See [VERSIONING.md](VERSIONING.md) for tags.
