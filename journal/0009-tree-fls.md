---
date: 2026-12-01
phase: build
type: surprise
---

# 0009 — Tree import FlsError, and master-detail FLS cannot be set

## Symptom
`sf data import tree` on the seed failed: `FlsError: you don't have access to Event__c on
Event__c`. The running user was System Administrator. A single-event probe imported fine.

## Diagnosis
The failure was the `Event__c` reference on the child rows. The Tree API is strict about
master-detail field access and reports FLS rather than relationship resolution.

## Contributing factor
Assumed the fix was to grant the field. Added `Event_Expense__c.Event__c` to all three
permission sets and the deploy rejected it: `You cannot deploy to a required field`.

## Fix
Two corrections. A master-detail field's FLS is implied and takes no `fieldPermissions`
entry, so the added blocks came back out. The seed itself moved to anonymous Apex, which
runs in system mode and does not check FLS.

## Verification
Seed inserted nine records in three DML statements.

## What it costs
One failed import, one failed deploy, and a wrong theory carried for two steps.

## Follow-up
Apex for seeding; never hand-write FLS for a required field.
