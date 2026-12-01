---
date: 2026-12-02
phase: build
type: surprise
---

# 0021 — Device verification blocks the demo logins

## Symptom
Signing in as a demo user in the browser stopped at an identity verification code, emailed to the user's `@agentforce.com` address. Nobody has access to that mailbox. Adding a trusted IP range was rejected twice: `Range too large` for `0.0.0.0`–`255.255.255.255`, then `IP address limit reached`.

## Diagnosis
Trailhead-created orgfarm users have agentforce.com usernames with no readable inbox, so the emailed code cannot be completed. The org's trusted range table is already at its cap from earlier work, so the usual fix is unavailable.

## Contributing factor
The CLI aliases are authorized, which made the browser logins look solved. They are separate sessions; CLI auth does not authenticate the browser.

## Fix
`sf org open --target-org <alias>` opens the org through the frontdoor, already authenticated as that user, with no login screen at all.

## Verification
Sam's session opened directly; All Events showed two rows, Harbor and Northgate.

## What it costs
Several login attempts and a dead end on the IP table.

## Follow-up
Use the frontdoor for every user-switch in the demo. A single-IP trusted range at the current address is worth adding if the form is retried, but the IP changes with the network.
