# Feature 2: Philippine payday adjustment

Status: `todo`. Built together with [Feature 1](01-semi-monthly-recurrence.md).

## Goal
If a payday falls on a Saturday, Sunday or holiday, move it to the preceding working day.

## Rule source
DOLE Advisory 02-04, as read by the author. Confirm against your own company's payroll calendar before relying on it.

## Design
- Holiday list is a **user-editable setting**, not hard-coded. Each entry is a date and a label.
- The 2027 list comes from Proclamation No. 1427. Eid holidays and extra special days are added later by separate proclamations, so the list must be easy to edit.
- Adjustment is a step after Feature 1 computes the nominal payday: `adjust(date, holidays)` walks back day by day until it is a working day. Handle chains (holiday after a weekend).
- Optional toggle on the semi-monthly option: "move to preceding working day".
- Open: store the original (nominal) date separately from the adjusted date, so the next occurrence is computed from the nominal one.

## Done when
- [ ] Settings screen to add, edit and remove holidays
- [ ] Adjustment function with unit tests: Saturday, Sunday, holiday on Friday, holiday plus weekend chain, month boundary, year boundary
- [ ] Wired into semi-monthly date generation
- [ ] Changelog updated
