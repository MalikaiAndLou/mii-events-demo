---
date: 2026-12-01
phase: build
type: surprise
---

# 0007 — `data create record` has no file flag, and `--values` cannot carry spaces

## Symptom
`--values-file .coord.json` → `Nonexistent flag`. `--file .coord.json` → `Nonexistent
flag`. Inline `--values "Name=Riverside Tech Summit ..."` → `Malformed key=value pair for
value: Tech`.

## Diagnosis
The command accepts only `--values`, and it splits on whitespace, so a space inside a
value is indistinguishable from the separator between pairs.

## Contributing factor
Assumed the shape of a familiar CLI rather than reading `--help` first. Guessed twice
before checking.

## Fix
Values without spaces work inline. Values with spaces needed a different tool: a tree
import for the seed, then anonymous Apex once the Tree API hit its own wall.

## Verification
Users created inline; events and expenses created through Apex.

## What it costs
Three failed commands and a rewrite of the seed as a tree file, which then failed for an
unrelated reason.

## Follow-up
Run `--help` on the first failure of an unfamiliar command, not the third.
