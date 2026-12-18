# Feature 3: Pay template and expected income

Status: `todo`. Depends on Features 1 and 2.

## Goal
Fill in a pay template once, get an upcoming income entry each payday, and on confirming adjust it for leave, absences, lates and overtime.

## Pay template
Entered by hand from a payslip (no payslip file reading):
- Basic pay
- Allowances
- Deductions: tax, SSS, PhilHealth, Pag-IBIG, loans
- Daily-rate divisor, set once: 261, 313 or 365 days a year, or 26 a month

## Flow
1. On each payday an **upcoming income** entry is created from the template.
2. Unconfirmed amounts stay upcoming and do **not** count toward the balance (suggested; see [DECISIONS.md](../DECISIONS.md)).
3. On confirming, ask about unpaid leave, absences, lates and overtime.
4. Show an editable net amount, then post it.

## Must check first
Whether Cashew posts recurring income automatically or waits for confirmation. Look at how `createdAnotherFutureTransaction` and the upcoming and overdue queries in `tables.dart` (around lines 1835-1931) are used.

## Done when
- [ ] Storage for the template (table or settings), additive migration
- [ ] Net-pay calculation as a pure function with unit tests
- [ ] Upcoming income created per payday without duplicates
- [ ] Confirmation dialog with editable net amount
- [ ] Changelog and database log updated
