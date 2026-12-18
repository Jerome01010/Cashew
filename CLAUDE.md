# Cashew fork

Personal fork of Cashew (upstream `jameskokoska/Cashew`) adding semi-monthly pay, Philippine payday adjustment, a pay template with expected income, and credit card accounts. Flutter app is in `budget/`, Android only. Docs are in `docs/`; start with `docs/ROADMAP.md` and `docs/DECISIONS.md`.

## Hard rules
- Database migrations are additive only: new columns with defaults, new tables. Never rewrite or delete existing rows.
- Append enum values at the end. Enums such as `BudgetReoccurence` are stored by index.
- Every schema change: bump `schemaVersionGlobal` in `budget/lib/database/tables.dart`, add a `from<N>To<N+1>` migration step, export `budget/drift_schemas/drift_schema_v<N>.json`, and update `docs/DATABASE.md`.
- Never modify or delete the user's backup file. Test on a copy.
- Do not push, tag or commit unless asked. Tag format is in `docs/VERSIONING.md`.
- `credit` and `debt` special types mean money lent or borrowed; they are not credit cards.

## Toolchain
- Flutter 3.19.6 is project-local in `.tools/` (gitignored). Before any flutter/dart command: `source scripts/env.sh` (Git Bash) or `. .\scripts\env.ps1` (PowerShell). Do not use the global Flutter (3.50, cannot resolve dependencies).
- Build debug APKs only; there is no release keystore yet. First builds are very slow, so run them in the background.
- Details: `docs/DEVELOPMENT.md`.

## Habits
- Update `docs/CHANGELOG.md` (`[Unreleased]`) for user-visible changes and `docs/DECISIONS.md` when a choice is made.
- Put new logic in new files where possible (fewer upstream merge conflicts); touch `tables.dart` and `functions.dart` minimally.
- Date and money logic goes in pure functions with unit tests in `budget/test/`.
- Run `dart analyze` from `budget/` before finishing. After table changes run `dart run build_runner build --delete-conflicting-outputs`.
- Search by symbol name; line numbers in docs drift.
