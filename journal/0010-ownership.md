---
date: 2026-12-01
phase: build
type: defect
---

# 0010 — Admin ownership hid every record from the coordinator

## Symptom
Signed in as Cara, `SELECT Name FROM Event__c` returned zero rows. Not a permission error,
zero — including Riverside, the event she coordinates.

## Diagnosis
Every record was owned by the admin, because Apex had run as the admin. `Coordinator__c` is
a lookup and grants nothing on its own. Cara owned nothing, and her only remaining route
was the sharing rule, which targets the specialist group.

## Contributing factor
The visibility story was designed around ownership while the data was written by someone
who owned everything. Seeding as admin quietly falsified the model.

## Fix
Apex reassigned `OwnerId` from `Coordinator__c` on every event.

## Verification
Cara then saw exactly her two events and their four expenses, with Harbor still absent.

## What it costs
One confused run that initially read as a sharing-rule failure.

## Follow-up
Seed as the owner, or reassign immediately after. Note it in any environment refresh.
