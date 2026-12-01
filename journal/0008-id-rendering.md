---
date: 2026-12-01
phase: build
type: surprise
---

# 0008 — Table output renders distinct IDs identically

## Symptom
Querying three permission set IDs returned `Event_Coordinator` and `Expense_Specialist`
with the same Id, `0PSjV000004iobWWAQ`. Re-querying each alone returned the same string
again, so it survived a second look.

## Diagnosis
The two real IDs differ only at position 15, `V` versus `W`. The CLI's table formatter
collapsed them. Raw `--json` showed `0PSjV000004iobVWAQ` and `0PSjV000004iobWWAQ`.

## Contributing factor
The Ids are 18 characters of near-identical noise; the difference is invisible at a
glance, so the wrong value looks plausible.

## Fix
Pull Ids with `--json` for the rest of the build. Assignments were made from the JSON
values.

## Verification
PermissionSetAssignment query returned all three rows against the correct users.

## What it costs
One detour, and a near-miss: assigning both sets to the same user would have collapsed the
two-person demo into one and looked like a sharing bug.

## Follow-up
`--json` for anything whose exact value matters.
