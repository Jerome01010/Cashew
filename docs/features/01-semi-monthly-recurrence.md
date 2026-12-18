# Feature 1: Semi-monthly recurrence (15th and 30th)

Status: `todo`. Release target: `v5.4.3-fork.1`.

## Goal
A recurrence option that fires twice a month on two chosen days (default 15 and 30), for budgets and recurring transactions.

## Where
- `budget/lib/database/tables.dart`: `BudgetReoccurence` enum (line ~42), `Budgets` and `Transactions` tables, migration
- `budget/lib/functions.dart`: `getBudgetDate`
- `budget/lib/pages/addBudgetPage.dart`: option and day picker; also the transaction recurrence UI
- Translation strings

## Design
- Append `semiMonthly` to the enum (do not reorder).
- Add two nullable integer columns for the paydays with defaults (names in [DECISIONS.md](../DECISIONS.md)). Schema 46 to 47, additive.
- A day larger than the month length clamps to the last day (30 in February becomes 28 or 29).
- Pure function: given a date and the two days, return the next occurrence. Keep it independent of the UI.

## Done when
- [ ] Enum value, columns, migration, schema snapshot v47
- [ ] Date function with unit tests: Feb (28/29), 30-day months, 31-day months, year rollover, both days equal, start date between the two days
- [ ] UI option and pickers for budgets and recurring transactions
- [ ] Existing data unchanged after migration on a backup copy
- [ ] Changelog and database log updated
