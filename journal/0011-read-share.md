---
date: 2026-12-01
phase: build
type: defect
---

# 0011 — A Read share produced a read-only expense list

## Symptom
As Sam, editing an expense status returned `insufficient access rights on object id`.

## Diagnosis
ControlledByParent requires edit on the parent before a child can be edited. The sharing
rule granted Read, so the specialist could see expenses and not change them.

## Contributing factor
The rule was written for visibility and never reconsidered for the specialist's actual job,
which is approving. Object-level edit was already granted and appeared sufficient.

## Fix
Raised the rule to `Edit`.

## Verification
Sam edited an expense to Approved. The same attempt against the parent event still fails,
because object permission gates the object regardless of share level.

## What it costs
One failed update, and a specialist role that would have been useless as built.

## Follow-up
Decide access level from the role's verbs, not from "can they see it".
