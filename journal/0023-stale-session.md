---
date: 2026-12-02
phase: build
type: defect
---

# 0023 — Read-only edit modal from a stale session

## Symptom
As Sam, the expense edit modal showed four fields as plain text with nothing editable, even though the layout marked Amount, Category and Status `Edit`. Admin could edit the same record. Cara could edit a record she did not own. Layout behaviours, object permission, field permission, share access level (`Edit`) and `UserRecordAccess.HasEditAccess` were all correct.

## Diagnosis
Sam's browser session predated the permission set changes. Lightning resolves field and object permissions into the session, and a stale session keeps serving the older snapshot. A frontdoor URL pasted into an already-authenticated window reuses that session rather than rebuilding it.

## Contributing factor
The frontdoor was treated as a re-login. It is not — it sets a session for a window, and if the window already has one, permissions are not re-resolved.

## Fix
Logged Sam out entirely, then opened a fresh frontdoor URL in the emptied window.

## Verification
Modal returned to inputs; Amount editable.

## What it costs
A long detour through layout assignment, object settings and share access level, all of which were already correct.

## Follow-up
After any permission change, log the affected user out before testing. Pre-build the demo windows after all permission work is finished, not before.
