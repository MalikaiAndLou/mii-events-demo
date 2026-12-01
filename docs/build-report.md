# MII events — build report

## What this is

A working event-budget model in a Developer Edition org: two objects, a private-by-default
sharing model, three roles, an approval path that stamps and locks, two reports, a dashboard
and a nine-assertion test block.

Every component is real and runs. The reasoning behind each decision is in
`docs/design-notes.md`, and every wrong turn is in `journal/` in numeric order.

## What this is not

No email, attachments, Chatter, approval process or record types. Status is set by hand, not
by an approval. The dashboard runs as the admin and therefore bypasses sharing. The final
section lists each gap against a production build.

## Architecture

Two objects. `Event__c` is private at org-wide default. `Event_Expense__c` is a
master-detail child: it cannot exist without its event and it inherits the event's
visibility, so there is one audience rule in one place instead of a decision per record.

`Event_Expense__c` sharing is `ControlledByParent`. Visibility flows entirely from the
parent, which is why the model holds and why the child needs no rule of its own.

One criteria-based sharing rule, `Confirmed_Events_To_Specialists`, grants Edit on events
where `Status__c = Confirmed` to the public group `Expense_Specialists`. Drafts stay closed
to the specialist even when they carry expenses.

A record-triggered after-save flow stamps `Approved_By__c` and `Approved_On__c` when status
transitions to Approved. A validation rule locks `Amount__c` and `Category__c` from that
point. Both are deliberate and both block admins too.

## Component inventory

**Objects and fields** — `force-app/main/default/objects/`
`Event__c`: `Event_Date__c`, `Location__c`, `Status__c` (Draft/Confirmed/Completed/Cancelled),
`Coordinator__c` (User lookup).
`Event_Expense__c`: `Event__c` (master-detail), `Amount__c`, `Category__c`
(Travel/Lodging/Meals/Supplies/Venue/Other), `Status__c` (Pending/Submitted/Approved/Rejected),
`Approved_By__c`, `Approved_On__c`. Auto-number name `EXP-{00000}`.
Validation rule `Lock_Approved_Amounts`.

**Security** — `permissionsets/`
`Event_Coordinator`, `Expense_Specialist`, `MII_Admin`. Field permissions are explicit
because `ControlledByParent` governs records and grants no field access.
`groups/Expense_Specialists` is a sharing target only; sharing rules cannot reference a
permission set.

**Sharing** — `sharingRules/Event__c.sharingRules-meta.xml`

**Automation** — `flows/Stamp_Approval.flow-meta.xml`, after-save, fires on transition only.

**Reporting** — `reports/MII_Reports/Expenses_by_Status` (summarised by amount, grouped by
status) and `Events_by_Month`. Report columns are keyed by the report type's own column map:
`CUST_NAME` for the name column, qualified names for custom fields.

**UI** — `applications/MII_Events`, `tabs/`, `layouts/`, `listViews/`,
`dashboards/MIIDashboards/MII_Operations`.

## Deploying to a fresh org

Order matters: parent object before child, objects before sharing, sharing before rules.

1. `objects/Event__c`
2. `objects/Event_Expense__c`
3. `permissionsets/`
4. `groups/`
5. `sharingRules/`
6. `tabs/`, `layouts/`, `listViews/`, `applications/`
7. `reports/`, `dashboards/`
8. `flows/`

Then:

- Seed with `.seed.apex`, reassign ownership with `.reown.apex`
- Create three users on Salesforce licences, assign one permission set each
- Set passwords with `.setpw.apex`, then log each user out and back in; a stale session keeps
  the older permission snapshot and will look like a permissions bug
- Share the dashboard folder View to the group, Manage to the admin
- Add a trusted IP range, or use `sf org open --target-org <alias> --url-only` to bypass
  device verification, which emails a code to an unreadable `@agentforce.com` address

## Verification

`scripts/test-isolation.ps1` — nine assertions across three identities, run against three
authorized aliases. Expected result is nine PASS and `All checks passed.`

It asserts both directions of the model, expense counts following their parents, admin
visibility, the approved-amount lock and the event-edit boundary. Read-only except two
deliberately failing updates.

Manual equivalent: sign in as the coordinator and confirm two events and no Harbor; sign in
as the specialist and confirm two events, no Riverside; try to change an approved amount as
the specialist and confirm the validation message.

## Decisions worth reading

- Master-detail over lookup, and Private over ReadWrite: `docs/design-notes.md`
- A Read share produced a read-only expense list — `journal/0011`
- Seeding as admin made the admin the owner of everything — `journal/0010`
- The dashboard runs as the admin, deliberately — `journal/0014`
- Report column keys, and where a summary actually lives — `journal/0015`, `journal/0016`
- A stale session that faked a permissions bug — `journal/0023`

## Gaps against production

- No approval process; status is hand-set and the rule keys on it
- No email notification, attachments or Chatter
- Dashboard is admin-scoped and bypasses sharing
- Both demo users sit on the last two Salesforce licences; no headroom
- No record types, no validation of legal status transitions
- Locking is a validation rule, so it blocks admins rather than routing around them
- No manual-share path for cover, so a coordinator cannot hand over an event
