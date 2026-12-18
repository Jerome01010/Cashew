# Architecture

Paths are inside `budget/lib`.

| Path | Contents |
|---|---|
| `main.dart` | App entry |
| `database/tables.dart` | Drift tables, enums (`BudgetReoccurence`, `TransactionSpecialType`), queries, migrations, `schemaVersionGlobal` |
| `database/generatePreviewData.dart` | Sample data |
| `functions.dart` | Shared helpers, including `getBudgetDate` (recurrence dates) |
| `pages/` | One file per screen (`addBudgetPage.dart`, `addTransactionPage.dart`, `addWalletPage.dart`, `subscriptionsPage.dart`, `upcomingOverdueTransactionsPage.dart`, `settingsPage.dart`, ...) |
| `widgets/` | Reusable UI |
| `struct/` | Settings, notifications, sync and other non-UI logic |
| `colors.dart` | Theme colors |
| `modified/` | Vendored and modified widget code |

## Key tables (`database/tables.dart`)
- `Transactions`: amount, category, wallet, dates. Recurrence fields: `periodLength`, `reoccurrence`, `endDate`. Special `type` values include `upcoming`, `subscription`, `repetitive`, `credit`, `debt`.
- `Budgets`: budget periods, also use `BudgetReoccurence`.
- `Wallets`: accounts (name, color, icon, currency, decimals).

## Concepts that matter for this fork
- **Upcoming transactions**: `type == TransactionSpecialType.upcoming`. Queries for overdue and upcoming are around `tables.dart:1835-1931`.
- **`createdAnotherFutureTransaction`**: marks that the next occurrence of a recurring transaction was already created. Marking something paid and unpaying it must not create a duplicate.
- **`credit` and `debt` special types** mean money lent or borrowed. They are unrelated to credit card accounts (Phase 3).
- **Recurrence enum is stored by index** (`intEnum`), so only append values.

Line numbers drift; search by symbol name.
