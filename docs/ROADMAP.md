# Roadmap

Status: `todo` / `doing` / `done`. Order matters: later items depend on earlier ones.

## Phase 0: Setup (`todo`)
- [ ] Export a backup from the original app and keep that file untouched
- [ ] Change `applicationId` (`budget/android/app/build.gradle`) and display name so the fork installs beside the original
- [ ] Build and run the unmodified fork on a phone
- [ ] Later: own Google Cloud / OAuth project for Drive sync (sign-in is tied to the original app's project and signing key)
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

## Ideas, not scheduled
- Pay template import from payslip (explicitly out of scope for now)
