# HANDOFF - MII events demo

Interview demo, not client work. Say that first when presenting it.

## Why it exists
Applied to Salesforce Developer, GDIT end client, via Colby Royal at BHSG. HFPP program supporting CMS, MII events team, 6-month C2H at $50/hr, remote. Manager feedback: past candidates oversold their resume, so the demo is the counter-argument. Round 2 may include coding.

## Target org
- `demo` alias, dancadwell.40c0dcbca2b@agentforce.com. Developer edition with Dev Hub on. Live org, no refresh. Pull before deploying.
- NOT scratch. scratch-02 exists but expires 2026-12-05 and was not extended.
- `sf config set target-org demo` then `sf org display` to confirm before any deploy.

## Repo
- C:\Cert\mii-events-demo. git initialised, branch master, one commit (scaffold).
- Contains docs/ journal/ manifest/ scripts/ config/ plus template tooling: husky, prettier, eslint, jest.
- config/project-scratch-def.json written but unused.

## Built so far
- Event__c: Event_Date__c, Location__c, Status__c picklist (Draft/Confirmed/Completed/Cancelled), Coordinator__c lookup User. sharingModel ReadWrite.
- Event_Expense__c: MasterDetail to Event__c, Amount__c, Category__c picklist, Status__c picklist (Pending/Submitted/Approved/Rejected). sharingModel ControlledByParent - expense visibility follows the parent event rather than its own model.
- Deploy status UNVERIFIED. First job in the new chat: `sf project deploy start --source-dir "force-app\main\default\objects"` and confirm, or check whether it already succeeded.

## Remaining build order
1. Verify or deploy objects.
2. Permission sets: Event Coordinator, Expense Specialist, Approver - with real FLS, not just object access.
3. Validation rules: amount greater than zero, no expense on a cancelled event.
4. Flow approval on expense: submit action, approve and reject paths.
5. Reports: expenses by status, events by month. Dashboard over both. Screenshot the dashboard - it has to outlive the org.
6. Apex: @AuraEnabled method returning expenses for an event, then a before-insert trigger defaulting status to Pending. Keep both small and correct.
7. One LWC if time allows - the JD names it and nothing else covers it.
8. README, docs/build-report.md, journal entries as you go.

## Conventions
- Conventional commits: feat:, fix:, docs:, chore:, test:, build:.
- Journal entries numbered, in order, misfires included.
- manifest/package.xml for retrieval rather than blind deploys.
- Test class for the trigger.

## Positioning
- Admin and platform owner, strong on dashboards, reporting, Flow, security model, requirements. Apex: has shipped a tested Apex build (dispatch-demo, 89.7% Apex, 48 commits) so claim it, do not hedge.
- Gaps to own out loud: LWC, Copado/Gearset, depth on CI/CD.
- Existing portfolio: https://github.com/MalikaiAndLou/dispatch-demo - same structure, different subject. Reuse the structure, not the code.

## Constraints
- Time-box: two sittings. Ugly and working beats polished and half-built.
- Do not touch the résumé from here; separate task.
- $50/hr is W2 through BHSG, conversion to GDIT W-2 later and not guaranteed.
