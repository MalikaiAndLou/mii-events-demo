---
date: 2026-12-01
phase: build
type: surprise
---

# 0012 — Login flags, forced password change, callback timeout

## Symptom
`sf org login web -o <username>` → `Nonexistent flag: -o`. On the retry, the browser forced
a password change, and while that screen sat open the OAuth callback expired:
`ERR_CONNECTION_REFUSED` on localhost.

## Diagnosis
`login web` takes no username flag; credentials are typed in the browser. The forced change
is expected, because an Apex `System.setPassword` value is treated as temporary. The
localhost error was the CLI's listener timing out during the change screen.

## Contributing factor
Guessed `-o` by analogy with the org commands. Then left the change screen open while
reading instructions.

## Fix
`sf org login web -a <alias> -b chrome`, credentials entered directly, change screen
completed without pausing. For the second user, a stale saved password caused an auth
failure; `System.setPassword` reset it and cleared any lockout.

## Verification
Both aliases authorized; `org display` confirmed the correct identity before any query.

## What it costs
Three failed logins, and passwords are now rotated twice.

## Follow-up
Confirm identity with `org display` before trusting any query result.
