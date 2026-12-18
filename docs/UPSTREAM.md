# Staying in sync with upstream

Remotes: `origin` is this fork (`Jerome01010/Cashew`), `upstream` is `jameskokoska/Cashew`.

## Policy
Decide per release whether to merge upstream. The more the schema and `tables.dart` diverge, the more conflicts a merge has. If you never merge, say so here and ignore the rest.

Current policy: **undecided** (see [DECISIONS.md](DECISIONS.md)).

## How to merge
```
git fetch upstream
git log --oneline HEAD..upstream/main      # what you would get
git merge upstream/main                    # on a branch first
```
Then: resolve conflicts, check that the schema version does not collide with upstream's (if upstream also bumps to 47, renumber yours), run on a backup copy, and tag as `v<new upstream version>-fork.0`.

## Reducing conflicts
- Keep new logic in new files where possible (for example a `payday.dart` for date and holiday logic) and touch `tables.dart` and `functions.dart` minimally.
- Keep fork-only strings in separate translation entries.
