# Decisions

## Made
| Date | Decision | Why |
|---|---|---|
| 2026-12-18 | Build order: setup, semi-monthly + payday adjustment, pay template, credit cards | Features 1 and 2 share date logic; 3 builds on them |
| 2026-12-18 | Migrations are additive only | Protects existing data and backups |
| 2026-12-18 | Fork tags use `v<upstream>-fork.<N>` | See [VERSIONING.md](VERSIONING.md) |
| 2026-12-18 | Android only; skip `web/` | Not needed |

## Open
- **Merge upstream or not?** Affects how freely we change `tables.dart`. See [UPSTREAM.md](UPSTREAM.md).
- **Unconfirmed expected income**: should it stay upcoming and not count toward balance? Suggested yes.
- **Does Cashew post recurring income by itself or wait for confirmation?** Must be checked in the code before Phase 2 (look at how `createdAnotherFutureTransaction` is used).
- **Where to store the two paydays**: new columns (preferred) vs. encoding in `periodLength`.
- **Payday adjustment rule**: preceding working day, per DOLE Advisory 02-04 as read. Verify against your own company's payroll calendar.
- **Daily-rate divisor**: 261, 313, 365 days a year, or 26 a month. Set once from payslip or HR policy.
- **Holiday source**: user-editable list. 2027 list is Proclamation No. 1427; Eid holidays and extra special days come from separate proclamations.
