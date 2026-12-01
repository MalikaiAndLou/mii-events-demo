# Recording script — 10 minutes

Rule: never narrate a click you haven't done. Never say "as you can see" about something
off screen. If something fails, keep going and say what failed. If the sharing does not
bite, run the test script and narrate the red lines instead of the clicks.

## 0:00 — Cold, no screen

"A regional nonprofit runs forty events a year on a shared spreadsheet. Anyone can see
every budget line, so nobody knows who is accountable for what. I built the object model,
the permissions and the sharing that fixes that, then proved it from two separate logins."

## 0:20 — The model

Two objects. Event, and Expense as a master-detail child, so an expense cannot exist
without its event and inherits the event's visibility. Event is Private.
Say the trade-off out loud: private by default costs coordination, and that is the point.
A criteria rule shares Confirmed events with the specialist group, because a draft has no
committed spend and nothing to approve.

## 1:00 — As admin

Open Events. Three events, six expenses behind them.
"As admin I see all of it. That is the problem, not the feature."

## 1:20 — Sign in as Cara, the coordinator

Second browser profile. Events list: two rows, both hers, no Harbor. Open Riverside.
Four expenses across her two events.
"A coordinator sees her own events and nothing else. The Coordinator lookup is not what
does that. Ownership is."

## 2:40 — Sign in as Sam, the specialist

Events list: Harbor and Northgate, neither hers. Riverside absent.
"She sees confirmed events she does not own, because the rule shares them. She does not
see the draft, because it does not match the criteria."

## 3:40 — The write boundary

As Sam, open an expense. Change the amount. Fails: approved amounts are locked.
Change the status of another expense to Approved. Succeeds, and the Approved By and
Approved On stamps fill in.
"Every rule lands in the right place. She can approve, she cannot re-price, and she cannot
touch the event itself."

## 5:00 — The live rule edit

Sharing Settings, open the rule. Change the criteria from Confirmed to Draft. Save.
Reload Sam's event list: Riverside appears.
"No deploy, no restart. Visibility is a rule, and the rule is editable."
Change it back and confirm Riverside disappears again.

## 6:20 — The test block

Run the script. Nine green lines.
"Nine assertions, three identities, both directions. This is not narration — it either
passes or it does not."

## 7:40 — The dashboard

Open it. Full picture, all six expenses.
"This runs as me, deliberately. Leadership wants the total, not Sam's view. The list views
are where sharing bites; this is the number they ask for. Two different questions."

## 8:40 — What broke

Name five. A UTF-8 BOM killed Apex and JSON. The report summary was in the column, not an
aggregates block, and took eight deploys to find. Seeding through Apex made the admin the
owner of everything, so the coordinator initially saw nothing, not even her own events.
A Read-level share silently produced a read-only expense list. The CLI's table output
renders two different 18-character IDs as identical.
"Each is in the journal, with the fix."

## 9:40 — Gaps and close

No email, no attachments, no Chatter. Seats are tight: both demo users sit on the last two
Salesforce licences. The rule keys on a hand-set status. Those are the next two weeks,
listed. Working proof of the security model, from two logins, with the gap list written
down.
