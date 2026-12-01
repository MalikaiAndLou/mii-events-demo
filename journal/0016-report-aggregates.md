---
date: 2026-12-02
phase: build
type: defect
---

# 0016 — Report summaries live on the column, not in an aggregates block

## Symptom
Seven deploys of an `aggregates` block, each rejected: `field invalid`, `Currency not a valid enum`, `label invalid`, `reportColumn invalid`, `summarizeFunction invalid`. The report deployed without any summary, so every subtotal and the grand total rendered blank.

## Diagnosis
There is no `aggregates` element in Report metadata. Summarisation is a child of the column itself:

    <columns>
        <aggregateTypes>Sum</aggregateTypes>
        <field>Event_Expense__c.Amount__c</field>
    </columns>

## Contributing factor
The Analytics REST payload carries a top-level `aggregates` array (`s!Amount__c`), which is what the JSON looks like. Assumed the XML mirrored the JSON. It does not. Each rejection named a plausible element, so each read as a schema-order problem rather than a wrong container.

## Fix
Summarised the column once in the report builder, retrieved the report, and read the shape the platform wrote. Mirrored it.

## Verification
Subtotals 1415 / 1230 / 3080 and total 5725.

## What it costs
Seven deploys, roughly twenty minutes, and a detour that should have been the first move.

## Follow-up
For any unfamiliar metadata type, make the change once in the UI and retrieve it. The retrieved file is a working spec.
