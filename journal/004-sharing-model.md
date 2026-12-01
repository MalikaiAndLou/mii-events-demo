# 004 ? Sharing model

Event__c flipped from org-wide ReadWrite to Private. A criteria-based sharing rule, `Confirmed_Events_To_Specialists`, grants Read on events once `Status__c = Confirmed` to a new public group `Expense_Specialists`, which contains the specialist.

Rationale: `ReadWrite` made ControlledByParent decorative ? everyone saw every event, so every expense. `Private` plus the rule means a specialist sees confirmed events and their expenses, and nothing else. Draft events stay invisible to them even with expenses attached.

## Misfires
- `SharingCriteriaRule` is not a queryable sObject; SOQL against it fails with INVALID_TYPE. Verify by retrieve.
- `--source-dir` cannot be combined with `--output-dir` on retrieve; use `--metadata`.
- `--metadata SharingRules` retrieves nothing; sharing rules come down with `CustomObject:<object>` or via source-dir.
- The org normalises the retrieved rule by adding `includeRecordsOwnedByAll`. Harmless; the retrieved copy is now canonical.
