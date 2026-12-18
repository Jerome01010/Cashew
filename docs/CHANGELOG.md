# Changelog

Fork changes only. Upstream's own history is in the app (`budget/lib/pages/detailedChangelogPage.dart`) and upstream's releases.
Format follows [Keep a Changelog](https://keepachangelog.com/); versions follow [VERSIONING.md](VERSIONING.md).

## [Unreleased]
### Added
- `docs/` folder: roadmap, history, changelog, versioning, development, architecture, database, decisions, upstream, feature specs.
- `CLAUDE.md` with project rules.
- `scripts/env.sh` and `scripts/env.ps1` to activate the project-local Flutter 3.19.6 toolchain (`.tools/`, gitignored).

### Changed
- App ID is now `com.budget.tracker_app.fork` and the app name is "Cashew Fork", so it installs beside the original.
- `google-services.json` has an extra client entry for the fork's package name (build requirement).

## [5.4.3-fork.0] - 2026-12-18
Baseline. Identical to upstream Cashew at commit `9cfbe50c` (app version `5.4.3+416`, database schema 46). No functional changes.
