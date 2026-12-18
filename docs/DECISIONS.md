# Decisions

## Made
| Date | Decision | Why |
|---|---|---|
| 2026-12-18 | Build order: setup, semi-monthly + payday adjustment, pay template, credit cards | Features 1 and 2 share date logic; 3 builds on them |
| 2026-12-18 | Migrations are additive only | Protects existing data and backups |
| 2026-12-18 | Fork tags use `v<upstream>-fork.<N>` | See [VERSIONING.md](VERSIONING.md) |
| 2026-12-18 | Android only; skip `web/` | Not needed |
| 2026-12-18 | Stay on Flutter 3.19.6 for now; upgrade toolchain later (Phase 4) | Installed Flutter 3.50 fails dependency resolution; none of the features need a newer Flutter; upgrading first would mix unrelated breakage with feature work |
| 2026-12-18 | Flutter SDK and pub cache live in `.tools/` (gitignored), activated by `scripts/env.sh` / `env.ps1` | Does not touch the user's global Flutter |
| 2026-12-18 | Reuse the JDK 17 and Android SDK from `E:\robopong\tools` | Avoids duplicating several GB; Gradle 7.5 and AGP 7.3.1 work with JDK 17. If the shared SDK causes problems, make a private copy in `.tools/` |
| 2026-12-18 | App ID `com.budget.tracker_app.fork`, name "Cashew Fork" | Installs beside the original app |
| 2026-12-18 | Added a duplicate client entry for the fork's package in `google-services.json` | Needed for the build; Firebase and Drive sync still use the original project until we create our own |

## Open
- **Merge upstream or not?** Affects how freely we change `tables.dart`. See [UPSTREAM.md](UPSTREAM.md).
- **Unconfirmed expected income**: should it stay upcoming and not count toward balance? Suggested yes.
- **Does Cashew post recurring income by itself or wait for confirmation?** Must be checked in the code before Phase 2 (look at how `createdAnotherFutureTransaction` is used).
- **Where to store the two paydays**: new columns (preferred) vs. encoding in `periodLength`.
- **Payday adjustment rule**: preceding working day, per DOLE Advisory 02-04 as read. Verify against your own company's payroll calendar.
- **Daily-rate divisor**: 261, 313, 365 days a year, or 26 a month. Set once from payslip or HR policy.
- **Holiday source**: user-editable list. 2027 list is Proclamation No. 1427; Eid holidays and extra special days come from separate proclamations.
