# 005 ? Isolation test

Ran the test as each user via separate CLI authorizations (`cara`, `sam`).

Cara: sees Riverside (Draft, owned) and Northgate (Confirmed, owned). Four expenses, all on those two. Harbor absent.

Sam: sees Harbor (Confirmed, owned by Daniel) and Northgate (Confirmed, owned by Cara). Four expenses on those two. Riverside absent ? the draft is invisible despite having expenses.

Both directions correct: ownership grants the coordinator her own records, the rule grants the specialist confirmed records she does not own, and drafts stay closed to her.

## Findings
- Seeding via Apex made the admin the owner of every record, so `Coordinator__c` was decorative and Cara initially saw zero events ? not even her own. Fixed by reassigning `OwnerId` to `Coordinator__c`. Worth remembering: ownership is what drives visibility here, the lookup does not.
- A `Read` share is not enough for the specialist. `ControlledByParent` requires edit on the parent before a child can be edited, so Sam could see expenses and not change them. Raised the rule to `Edit`.
- Sam can now edit expenses but still cannot edit the event itself: object-level permission gates the object regardless of share level. Correct, and the demo point.
- Updating `Event__c` through the CLI as Sam returned `entity type cannot be updated: Event` rather than an access error ? the standard `Event` object shadows the custom one in the message. The same command as admin succeeded, confirming the denial was genuine.

## Left open
- Sam's event-edit retry, to capture the real error text.
- Harbor's location was changed to `HarborAnnex` during the admin comparison; no spaces in `--values`. Revert via Apex if the demo copy matters.
