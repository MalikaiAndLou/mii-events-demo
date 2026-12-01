---
date: 2026-12-01
phase: build
type: surprise
---

# 0013 — Verifying metadata without a queryable object

## Symptom
Three dead ends in a row: `SharingCriteriaRule` is not a supported sObject;
`--source-dir` cannot be combined with `--output-dir`; `--metadata SharingRules` retrieves
nothing. Parentheses in a `WHERE` clause threw `invalid operator on id field`, and `Field
LIKE` on FieldPermissions threw the same.

## Diagnosis
Sharing rules are not exposed to SOQL at all. Retrieve flag combinations are restricted per
command, and the type name resolves to no members. `Field` does not take `LIKE` in that
context.

## Contributing factor
Reached for query and retrieve by habit. Each failure was plausible enough to look like a
syntax slip rather than a wrong approach.

## Fix
Retrieve in place with `--source-dir` and read the file; `git status` and `Get-Content` are
the comparison. Sharing rules come down with the parent object. Filter `FieldPermissions`
client-side with `Where-Object`.

## Verification
Retrieved rule matched intent; the org added only `includeRecordsOwnedByAll`.

## What it costs
Four failed commands, and a duplicate-insertion mess in the permission sets from patching
by regex instead of rewriting.

## Follow-up
For metadata, retrieve and diff. For odd fields, filter locally.
