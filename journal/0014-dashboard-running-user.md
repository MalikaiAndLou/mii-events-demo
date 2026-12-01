---
date: 2026-12-01
phase: build
type: decision
---

# 0014 — Dashboard runs as the admin

## Decision
The dashboard will run as the admin, not as a scoped user.

## Why
Leadership asks "what are we spending", not "what can Sam see". A scoped dashboard returns
four of six expenses and reads as broken to anyone who knows the total. The dashboard is a
reporting surface, not an access demonstration.

## Alternative rejected
Run as the specialist, so the dashboard respects sharing. Defensible, and it makes the
dashboard a second proof of the model. Rejected because it makes the numbers wrong for
their purpose, and because the list views already prove the model.

## What it costs
The dashboard silently bypasses sharing. Anyone who assumes otherwise is wrong, so the
walkthrough has to say so out loud at that beat.

## Follow-up
State the scoping explicitly in the script. If a scoped view is ever wanted, it is a second
dashboard, not a change to this one.
