# mii-events-demo

Event budget management in Salesforce, with a sharing model that holds.

A regional nonprofit's events run on a shared spreadsheet, where every budget line is
visible to everyone and nobody is accountable for any of it. This is the object model, the
permissions and the sharing that fixes that — and the proof, from two separate logins.

- `docs/build-report.md` — architecture, component inventory, deploy order, verification
- `docs/design-notes.md` — every decision, the alternative, and what it costs
- `docs/deck.md` — the walkthrough deck, with speaker notes
- `journal/` — the build log in order, including the misfires
- `scripts/test-isolation.ps1` — nine assertions across three identities

Review packet: `REVIEW-PACKET.md`. A recorded walkthrough follows; a live demo is available
on request.

Events are private by default. Expenses are a master-detail child and inherit the parent's
visibility. A criteria rule shares confirmed events with the specialist group, who can
approve and cannot re-price.
