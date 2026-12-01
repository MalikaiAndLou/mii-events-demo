---
date: 2026-12-02
phase: build
type: decision
---

# 0018 — Approval stamping and amount lock

## What was built
Record-triggered after-save flow `Stamp_Approval` on `Event_Expense__c`, firing only when `Status__c` changes to Approved, stamping `Approved_By__c` from `$User.Id` and `Approved_On__c` from a `NOW()` formula resource. Validation rule `Lock_Approved_Amounts` blocks `Amount__c` and `Category__c` changes once status is Approved or Rejected.

## Why
Status was hand-edited, so the record kept no evidence of who approved it or when, and an approved amount could be re-priced silently afterwards.

## Decision detail
`doesRequireRecordChangedToMeetCriteria` is true, so the stamp records the transition, not the last edit. The lock blocks admins too; deliberate, and reversible with a `$Profile` check if it obstructs.

## Contributing friction
`NOW()` cannot be typed into a value box — it needs a resource. System offers only `OriginDateTime`, so it took a formula resource `ApprovedStamp` holding `NOW()`.
The flow builder's field picker hides fields the running user cannot edit. `Approved_By__c` was missing until FLS was confirmed, which read as a broken field rather than a permission surface. A `FieldPermissions` query keyed on the label (`MII Admin`) returned nothing; `Parent.Name` needs the API name `MII_Admin`.

## Verification
As Sam: approving Northgate's 890 expense stamped her name and a timestamp. Changing the amount to 999 then failed with the rule message.

## What it costs
Several minutes of the field picker looking broken.

## Follow-up
Deploying the flow folder pulled six unrelated dispatch flows into the repo; five deleted. Element name carries a typo, `Stamp_Appproval` — cosmetic.
