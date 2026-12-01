---
date: 2026-12-02
phase: build
type: defect
---

# 0015 — Six deploys to find the report column convention

## Symptom
Six consecutive report deploys failed, each on a different line: duplicated field in `ReportColumn`, missing `sortOrder`, `invalid report type`, then three different rejections of the name column.

## Diagnosis
Two problems stacked. `columns` is the repeated element, so each column needs its own wrapper, and every `groupingsDown` needs its own `sortOrder`. Then the expensive one: report columns are keyed by the report type's own column map, not by field API name. `Name` is not a column key; its key is the alias `CUST_NAME`. Custom fields use their qualified name and are valid keys. `Event__c.Name` is a valid fully-qualified name but is not a column key.

## Contributing factor
Field API names work for standard report types, so the convention looked universal. Each error named a plausible field, so each read as a syntax slip rather than a wrong model. The first `Event__c.Name` rejection happened while the report type was still invalid, which masked the real rule for four attempts.

## Fix
Called `/services/data/v68.0/analytics/report-types/CustomEntity$Event__c` and read `reportTypeMetadata.categories[].columns` for the authoritative keys. `CUST_NAME` for the name column, qualified names elsewhere.

## Verification
Both reports deployed and render.

## What it costs
Six deploys, about fifteen minutes, and noise.

## Follow-up
Call the report-types endpoint before writing any report on a custom type. The type names themselves came from `/analytics/report-types`; the `CustomEntity$` and joined `CustomEntityCustomEntity$` forms are not guessable.
