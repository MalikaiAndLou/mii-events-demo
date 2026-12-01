---
date: 2026-12-02
phase: build
type: surprise
---

# 0020 — App visibility lives on permission sets, not the profile page

## Symptom
Built a dedicated Lightning app to replace the Service app, where dispatch-demo tabs competed with the event tabs. After deploy, the app appeared for nobody. Setup → Profiles → System Administrator had no Custom App Settings section.

## Diagnosis
App visibility is `applicationVisibilities` in metadata, and in current Setup it is administered through permission sets rather than the profile page. The profile page still carries Custom *Tab* Settings, which is a different control and does not surface an app.

## Contributing factor
Profile-level app visibility is the older model and the one most documentation still describes. Reaching for it read as correct.

## Fix
Added `applicationVisibilities` for `MII_Events` to all three permission sets — visible true everywhere, default true only on `MII_Admin`. `applicationVisibilities` sorts before `description` in the PermissionSet sequence, so the block goes at the top of each file.

## Verification
App visible in the launcher for all three users.

## What it costs
A few minutes of hunting a section that no longer exists, and one deploy.

## Follow-up
Two independent controls: app visibility on permission sets, tab visibility on profiles. Both are needed for a user to reach a screen. Miss the second and the app opens with no tabs.
