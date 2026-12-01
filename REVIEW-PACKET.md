# MII events — review packet

## Note

The interview is where a candidate describes work. This puts the work in front of you first,
so the conversation can be about the decisions rather than the pitch.

One Developer Edition org, a working security model, and a journal of every wrong turn.
Nothing here is a mock-up: the sharing rule, the approval flow, the validation rule and the
test block all run.

## Access

Repository: https://github.com/MalikaiAndLou/mii-events-demo

Read in this order:

1. `docs/build-report.md` — architecture, component inventory, deploy order, verification
2. `docs/design-notes.md` — every decision, the alternative rejected, and what it costs
3. `journal/` — numeric order, including the misfires
4. `scripts/test-isolation.ps1` — the assertions, and the only claim here that runs itself

## Twenty-minute review

| Minutes | Look at |
|---|---|
| 0–5 | `docs/build-report.md` — the model, and why the child inherits |
| 5–10 | `docs/design-notes.md` — the trade-offs, including where this would be wrong |
| 10–15 | `journal/0010`, `0011`, `0023` — ownership, a Read share, a stale session |
| 15–20 | `scripts/test-isolation.ps1`, then run it against your own org |

## What is real, what is absent

Real: the sharing rule and its recalculation, object and field permissions, the approval
flow and its stamps, the validation rule, the reports, the dashboard, the test block.

Absent: everything around the model. No email, attachments, Chatter, approval process or
record types. Status is hand-set. The dashboard bypasses sharing by design. The final section of the
build report lists each gap.

## Recording

To follow, within a couple of days. Nine minutes, one take, both logins, the live rule edit
and the test block. The documents above stand alone until then.

## The deck

`docs/deck.md` is the walkthrough, Marp source with speaker notes on every slide. Export with
`npx @marp-team/marp-cli docs\deck.md --pptx --allow-local-files`. The notes are the script;
`demo/cue-sheet.md` is the click order.

## Live demo

Available if you want it. I would rather run it live than have you take a document's word for
it, and you can pick which role to sit in.

## What I'd want to know

- How the events team is structured, so the roles match it
- Whether coordination is shared or strictly per-person
- Whether approved spend should lock or only alert
- Who owns the dashboard's audience

Daniel Cadwell



