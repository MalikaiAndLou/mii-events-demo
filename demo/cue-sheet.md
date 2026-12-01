# CUE SHEET — MII Events walkthrough

## PREP
- Reset: sf data update record --sobject Event_Expense__c --record-id a03jV00000HX0fSQAT --values "Status__c=Pending" --target-org demo
- Cara window: Events tab, All Events, top. Two rows.
- Admin window: Events tab, All Events, top. Three rows.
- Sam window: Events tab, All Events, top. Two rows.
- Rule must read Confirmed. Check before starting.
- Deck on the 49", notes off-capture on a 32".
- OBS: display capture of the 49" only.

IDENTITY CHECK: Cara avatar = Cara Coordinator. Sam avatar = Sam Specialist.

## CUE 1 — 0:00
SCREEN: deck, slide 1
SAY: cold open (slide 1 notes)

## CUE 2 — 0:20
SCREEN: deck, slide 2
SAY: the problem (slide 2 notes)

## CUE 3 — 1:00
SCREEN: admin window, Events list, maximised
DO: scroll all three rows slowly
SAY: "As admin I see all of it. That's the problem, not the feature."

## CUE 4 — 1:20
SCREEN: Cara window
DO: open Riverside, Related, Expenses
SAY: slide 6 notes — two events, both hers, four expenses, ownership not the lookup

## CUE 5 — 2:40
SCREEN: Sam window
DO: pause on her two rows
SAY: slide 7 notes — confirmed events she does not own, no draft

## CUE 6 — 3:40
SCREEN: Sam window
DO: Northgate, the 890 expense, Amount to 999, save — fails
SAY: "Approved amounts are locked. She cannot re-price."
DO: the 215 expense, Status to Approved, save. Hold on the stamps
SAY: slide 8 notes — approve yes, re-price no, event read-only

## CUE 7 — 5:00
SCREEN: admin window
DO: Setup > Sharing Settings > Event Sharing Rules > rule > Edit > Confirmed to Draft > Save
SAY: "No deploy, no restart. Visibility is a rule."
NOTE: recalculation banner — say it is a background job
DO: Sam window, refresh. Riverside appears
DO: change back to Confirmed, save, refresh Sam. Gone
DO: close the Setup subtab, return to the Events tab

## CUE 8 — 6:20
SCREEN: VS Code terminal
DO: powershell -ExecutionPolicy Bypass -File .\scripts\test-isolation.ps1
SAY: slide 10 notes — nine assertions, it passes or it does not

## CUE 9 — 7:40
SCREEN: dashboard
SAY: slide 11 notes — runs as me, deliberately

## CUE 10 — 8:40
SCREEN: deck, slide 12
SAY: the five failures

## CUE 11 — 9:40
SCREEN: deck, slide 13
SAY: gaps and close

## RULES
- Never narrate a click you haven't done.
- Never say "as you can see".
- If a beat fails: say what failed, keep going.
- Do not fix anything mid-take.
