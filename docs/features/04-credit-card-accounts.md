# Feature 4: Credit card account type

Status: `todo`. Last in the order.

## Goal
Accounts (the `Wallets` table) currently have only name, color, icon, currency and decimals. Add credit card support.

## Design
- New columns on `Wallets`, additive with defaults: account type, credit limit, statement day.
- Later: show amount owed against the limit; treat card payments as transfers between accounts.
- Not to be confused with the existing `credit` and `debt` special types, which mean money lent or borrowed.

## Where
- `budget/lib/database/tables.dart` (`Wallets`)
- `budget/lib/pages/addWalletPage.dart`, `editWalletsPage.dart`, `walletDetailsPage.dart`

## Done when
- [ ] Columns, migration, schema snapshot
- [ ] Add and edit account UI
- [ ] Owed vs. limit display
- [ ] Payment as transfer
- [ ] Changelog and database log updated
