# Roadmap

Status: `todo` / `doing` / `done`. Order matters: later items depend on earlier ones.

## Phase 0: Setup (`doing`)
- [ ] Export a backup from the original app and keep that file untouched (user)
- [x] Change `applicationId` to `com.budget.tracker_app.fork` and display name to "Cashew Fork"
- [x] Project-local toolchain: Flutter 3.19.6 in `.tools/`, `scripts/env.sh` and `env.ps1`
- [x] `flutter pub get` succeeds with the unchanged `pubspec.lock`
- [ ] Debug APK builds (first Gradle build was still running when this was written)
- [ ] Run the fork on a phone and import the backup
- [ ] Later: own Google Cloud / OAuth project for Drive sync (sign-in is tied to the original app's project and signing key), own release keystore
- Web folder is out of scope

## Phase 1: Semi-monthly recurrence + payday adjustment (`todo`)
Specs: [01](features/01-semi-monthly-recurrence.md), [02](features/02-payday-adjustment.md). Built together because they share the date logic.
- [ ] New `semiMonthly` recurrence value (append to the enum, see DATABASE.md)
- [ ] Two payday columns, additive migration (schema 47)
- [ ] "30" means last day of month when the month is short
- [ ] UI: option and day pickers in `addBudgetPage.dart`; same logic for recurring transactions
- [ ] Editable holiday list setting; move payday to the preceding working day
- [ ] Unit tests for date logic (February, leap years, weekends, holidays, year boundaries)

## Phase 2: Pay template and expected income (`todo`)
Spec: [03](features/03-pay-template.md)
- [ ] Pay template (basic pay, allowances, deductions)
- [ ] Upcoming income entry posted each payday
- [ ] Confirm flow: unpaid leave, absences, lates, overtime, editable net amount
- [ ] Daily-rate divisor setting
- [ ] First verify how Cashew posts recurring transactions (auto vs. waits for confirmation)

## Phase 3: Credit card account type (`todo`)
Spec: [04](features/04-credit-card-accounts.md)
- [ ] Account type, credit limit, statement day columns
- [ ] Later: amount owed vs. limit; payments as transfers

## Phase 4: Toolchain upgrade (`todo`, after Phases 1-3 are tagged)
Move off Flutter 3.19.6 in steps (for example 3.24, then 3.35, then current) on its own branch, each step tested on a backup copy. Needs newer `intl` and `easy_localization`, Gradle 8+, a newer Android Gradle plugin and Kotlin, and the new Gradle plugin format. If upstream modernises first, merge that instead.

## Ideas, not scheduled
- Pay template import from payslip (explicitly out of scope for now)
