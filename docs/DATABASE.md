# Database

Drift (SQLite). Current schema version: **46** (`schemaVersionGlobal` in `budget/lib/database/tables.dart`).

## Rules for fork migrations
1. **Additive only**: new columns with defaults, new tables. Never rewrite or delete existing rows.
2. **Append enum values** at the end. Enums are stored by index.
3. Bump `schemaVersionGlobal` by one per change, and add a `from<N>To<N+1>` step in the step-by-step migration (see `from45To46` in `tables.dart`). Wrap each `addColumn` in try/catch with a logged message, as existing steps do.
4. Export the new snapshot into `budget/drift_schemas/drift_schema_v<N>.json` so migrations can be tested.
5. Record the change in the log below and in [CHANGELOG.md](CHANGELOG.md).
6. Test on a copy of your backup.
7. A database written by a newer schema cannot be opened by the original app. Keep the untouched backup.

## Schema log
| Version | Source | Change |
|---|---|---|
| 46 | upstream | Baseline of this fork |

### Planned (not yet applied)
| Version | Feature | Change |
|---|---|---|
| 47 | Semi-monthly recurrence | `semiMonthly` enum value; two payday columns on `Budgets` and `Transactions` |
| 48+ | Holidays, pay template | Settings or new table |
| later | Credit cards | `Wallets`: account type, credit limit, statement day |

Names and exact shapes are decided in the feature specs and recorded in [DECISIONS.md](DECISIONS.md).
