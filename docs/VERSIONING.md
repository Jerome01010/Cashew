# Versioning and tags

## Two version numbers
- **App version** in `budget/pubspec.yaml` (`version: 5.4.3+416`): `name+buildNumber`. The build number must increase for every build you install over a previous one on Android.
- **Fork version** as a git tag: `v<upstream version>-fork.<N>`, for example `v5.4.3-fork.2`. `N` starts at 0 (the untouched baseline) and increases with each fork release. When you merge a newer upstream release, the first part changes and `N` resets to 0 for the merge result.

## Rules
- Tag every release you install on your phone, and every database schema change.
- Use annotated tags: `git tag -a v5.4.3-fork.1 -m "Semi-monthly recurrence"`.
- The tag message is one line that matches the entry in [CHANGELOG.md](CHANGELOG.md).
- Move the `[Unreleased]` section of the changelog under the new version heading in the same commit as the tag.
- Bump the `+buildNumber` in `pubspec.yaml` for each release build.
- Tags are local until pushed: `git push origin v5.4.3-fork.1` (or `--tags`). Pushing is a separate, deliberate step.

## Existing tags
| Tag | Meaning |
|---|---|
| `v5.4.3-fork.0` | Untouched upstream baseline at `9cfbe50c` |
