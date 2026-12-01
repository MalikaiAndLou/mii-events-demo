---
date: 2026-12-02
phase: build
type: surprise
---

# 0017 — Dashboard retrieval and folder names

## Symptom
`--source-dir` retrieve of dashboards returned `Nothing retrieved`. `--metadata Dashboard` also nothing. `--metadata "Dashboard:MII_Dashboards/MII_Operations"` errored: `Entity of type 'Dashboard' named 'MII_Dashboards/' cannot be found`. A manifest with `MII_Dashboards/MII_Operations` failed on both members.

## Diagnosis
Two naming facts. The folder's DeveloperName is `MIIDashboards` — the space and underscore are both stripped from the label. The dashboard's DeveloperName is not its title; it is a 30-character hash (`wdakCNjFvUPETLCQdnUCcQzBlpPARN`), with the readable name held in `<title>`.

## Contributing factor
Assumed the developer name matched the label for both. The folder error showed a trailing slash, which read as a syntax problem rather than a wrong name.

## Fix
Queried `Folder` for the real DeveloperName, then used the dashboard's `developerName` from `/analytics/dashboards/<id>` as the manifest member. Both retrieved.

## Verification
Folder and dashboard files present; dashboard carries `SpecifiedUser` with the admin as running user.

## What it costs
Four failed retrieves.

## Follow-up
Filename is the API name; leave the hash. Renaming would make the next deploy create a second dashboard. Folder is shared View to `Expense_Specialists` and Manage to the admin.
