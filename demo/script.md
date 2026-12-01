# Recording script — 9 minutes

Rule: never narrate a click you haven't done. Never say "as you can see" about something
off screen. If something fails, keep going and say what failed. If the sharing does not
bite, say so out loud.

## 0:00 — Cold, no screen

"A regional nonprofit runs forty events a year on a shared spreadsheet. Anyone can see
every budget line, so nobody knows who is accountable for what. I built the object model,
the permissions and the sharing that fixes that, then proved it from two separate logins."

## 0:20 — The model

Two objects. Event, and Expense as a master-detail child, so an expense cannot exist
without its event and inherits the event's visibility. Event is Private, which is the
whole design, and a criteria rule shares Confirmed events with the specialist group.
Say the trade-off: private by default costs coordination, and that is the point.

## 0:45 — As admin

Open Events. Three events, six expenses behind them. "As admin I see all of it. That is
the problem, not the feature."

## 1:10 — Sign in as Cara, the coordinator

Second browser profile. Events list: two rows, both hers, no Harbor. Open Riverside.
Expenses present, four total across her two events. Try to open Harbor by URL — denied.
"A coordinator sees her own events and nothing else. The lookup on Coordinator is not
what does that; ownership is."

## 3:00 — Sign in as Sam, the specialist

Events list: Harbor and Northgate, neither hers. Riverside absent.
"She sees confirmed events she does not own, because the rule shares them. She does not
see the draft, because it does not match."

## 4:20 — The write test

As Sam, edit an expense status to Approved. Succeeds.
As Sam, edit the event location. Fails.
"She can move money through the workflow and she cannot rewrite the event. Object
permission gates the object; the share only carries the records."

## 5:30 — The rule itself

Open the sharing rule. Criteria, group, access level Edit. "Read was not enough. Master-
detail means editing a child needs edit on the parent, so a read share gave her a
read-only expense list and no ability to approve. That was a real bug, not a setting."

## 6:30 — The dashboard

Full picture, runs as admin, deliberately. "This is the number leadership sees. The list
views are where sharing bites. Two different questions."

## 7:30 — What broke

Five things. Apex and JSON both choke on a UTF-8 BOM. `data create record` rejects
`--values-file` and `--file`, and inline `--values` cannot carry a space. The CLI's table
output renders two different 18-character IDs as identical. Seeding through Apex made the
admin the owner of every record, so the coordinator saw nothing, not even her own events.
And a Read-level share silently produced a read-only child. Each is in the journal.

## 8:40 — Gaps and close

No approval flow yet, so status is hand-edited. No email, no attachments, no Chatter. The
dashboard is admin-scoped. Those are the next two weeks, listed. Working proof of the
security model, from two logins, with the gap list written down.
