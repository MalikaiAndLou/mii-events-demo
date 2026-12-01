# 001 — Deploy verification and object build

Handoff listed both objects as "built so far" with deploy status UNVERIFIED. Trusted neither.

## Checked
- `sf org display` — alias `demo`, dev edition orgfarm-7b7140d927, correct user.
- `sf sobject describe` on both objects — INVALID_TYPE, exit 1.
- `Test-Path` on both object directories and `manifest\package.xml` — all False. `objects\` existed but was empty.

Conclusion: the build was asserted in the handoff, never written to disk or deployed.

## Done
Created 10 metadata files (2 objects, 8 fields) plus `manifest\package.xml` at API 68.0. Deployed. Report: Succeeded, 10 components created.

## Verified
`relationshipOrder = 0` and `cascadeDelete = True` on `Event_Expense__c.Event__c` — genuine master-detail.
`InternalSharingModel`: `ControlledByParent` on expense, `ReadWrite` on event.

## Misfires
Read `type: reference` from the first describe as a possible lookup. `type` reports `reference` for lookups and master-details alike; the distinguishing tell is `relationshipOrder` (0 = master-detail) with `cascadeDelete`. Caught before changing anything, but the first read was wrong.
Describe also returned a blank `sharingModel` for both objects, which looked like a failure. `InternalSharingModel` on EntityDefinition is the authoritative check.
