---
marp: true
theme: default
paginate: true
---

<!-- _class: lead -->
<style>
section { font-family:"Segoe UI",system-ui,sans-serif; font-size:26px; color:#1a1a1a; padding:60px 70px; }
h1 { color:#0B5CAB; font-size:52px; line-height:1.05; margin-bottom:12px; }
h2 { color:#0B5CAB; font-size:38px; border-bottom:3px solid #A3271F; padding-bottom:10px; margin-bottom:28px; }
h3 { color:#5b6672; font-weight:500; font-size:24px; margin-top:0; }
ul { list-style:none; padding-left:0; }
li { margin-bottom:14px; padding-left:26px; position:relative; }
li::before { content:""; position:absolute; left:0; top:12px; width:10px; height:10px; background:#A3271F; }
table { font-size:21px; border-collapse:collapse; width:100%; }
th { background:#0B5CAB; color:#fff; text-align:left; padding:8px 12px; }
td { padding:8px 12px; border-bottom:1px solid #d8dde6; }
td:first-child { color:#5b6672; }
section.lead { background:#0d1f38; color:#fff; justify-content:center; text-align:left; padding-left:90px; }
section.lead h1 { color:#fff; font-size:60px; }
section.lead h3 { color:#9db9d6; font-size:24px; }
</style>

# Event budgets that hold

### A security model for event spend, proven from two logins

**Daniel Cadwell** · Salesforce architect-developer

<!--
## Slide 1 — Title
A regional nonprofit runs forty events a year on a shared spreadsheet. Anyone can see every
budget line, so nobody knows who is accountable for what.

I built the object model, the permissions and the sharing that fixes that, then proved it
from two separate logins. Ten minutes.
-->

---

## On a shared sheet

- Everyone sees every budget line
- Nobody owns a number
- Nothing records who approved what

<!--
## Slide 2 — The problem
Three failures, and they are the same failure. Visibility is unmanaged, so accountability is
unmanaged too.

The fix is not a spreadsheet with better columns.
-->

---

## What this proves

- Private by default, sharing by rule
- A coordinator sees only her own events
- A specialist sees confirmed events she does not own
- She can approve; she cannot re-price
- Nine assertions, three identities, both directions

<!--
## Slide 3 — What this proves
Working, on a developer org. Private by default with a criteria rule on top. Coordinator
sees hers only. Specialist sees confirmed events she does not own and no drafts.

She can approve and she cannot re-price. Nine assertions cover both directions, and they
run live later.
-->

---

## The model

- **Event** — private by default
- **Expense** — master-detail child, inherits the event's visibility
- Private costs coordination. That is the point.

![w:900](img/expense-list.png)

<!--
## Slide 4 — The model
Two objects. Expense is a master-detail child, so it cannot exist without its event and it
inherits the event's visibility.

Events are private. That costs coordination, deliberately, because on a shared sheet
everyone sees everything and nobody owns anything.

A criteria rule shares confirmed events with the specialist group, because a draft has no
committed spend to approve.
-->

---

## Who sees what

| | Own events | Others' confirmed | Drafts |
|:--|:--|:--|:--|
| Coordinator | yes | no | own only |
| Specialist | — | yes | no |
| Admin | all | all | all |

![w:600](img/cara-events.png) ![w:600](img/sam-events.png)

<!--
## Slide 5 — Who sees what
Read the table, don't narrate clicks. Coordinator: her own events, and her own drafts.
Specialist: confirmed events she does not own, never a draft. Admin: everything, and that
is the problem rather than the feature.

The two screenshots are the two lists side by side. Then cut to them live.
-->

---

## The coordinator

- Two events, both hers, no Harbor
- Four expenses, all on her two events

<!--
## Slide 6 — The coordinator
*Cut to Cara's window, Events list.*
"Two events, both hers, no Harbor."

*Open Riverside, Related, Expenses.*
"Four expenses across her two events, and nothing else. The Coordinator lookup is not what
does that — ownership is."
-->

---

## The specialist

- Confirmed events she does not own
- No drafts

<!--
## Slide 7 — The specialist
*Cut to Sam's window, Events list.*
"Harbor and Northgate. Neither is hers. She sees them because the rule shares confirmed
events with the specialist group."

"She does not see Riverside, because it is a draft and does not match the criteria."
-->

---

## She can approve. She cannot re-price.

- Approved amounts lock, with who and when stamped
- The event stays read-only to her

![w:600](img/lock-error.png) ![w:600](img/approved-stamps.png)

<!--
## Slide 8 — The write boundary
*Cut to Sam, Northgate, the 890 expense. Edit the amount to 999, save.*
"Approved amounts are locked. She cannot re-price."

*Open the 215 expense, set Status to Approved, save. Hold on the stamps.*
"She can approve. Watch the stamps. Every rule lands where it should — she can approve, she
cannot re-price, and she cannot touch the event itself."
-->

---

## Visibility is a rule, not a deploy

- Change the criteria, the record appears
- Change it back, it is gone

<!--
## Slide 9 — Visibility is a rule
*Admin window, Sharing Settings, the rule, Edit. Change Confirmed to Draft, save.*
"No deploy, no restart. Visibility is a rule."

*Sam's window, refresh. Riverside appears.*
"The draft is visible to her now."

*Change it back, save, refresh.*
"And back. Gone again. Recalculation is a background job, so it is not instant — that
pause is the platform, not the demo."
-->

---

## Evidence

- Nine assertions, three identities
- Both directions of the model, the lock, the boundary

![w:900](img/tests.png)

<!--
## Slide 10 — Evidence
*Cut to the terminal. Run scripts\test-isolation.ps1.*
"Nine assertions, three identities, both directions. This is not narration — it either
passes or it does not."

*Hold on nine green lines. Return to the browser.*
-->

---

## The dashboard runs as me

- Complete numbers, not scoped ones
- The list views are where sharing bites

![w:900](img/dashboard.png)

<!--
## Slide 11 — The dashboard
*Dashboard.*
"Deliberately scoped to me. Leadership wants the total, not Sam's view. The list views are
where sharing bites; this is the number they ask for.

Two different questions, and it is worth saying which one you are looking at."
-->

---

## Five things broke

- A BOM killed Apex and JSON
- The summary lived on the column, not a block — eight deploys
- Seeding as admin made the admin the owner of everything
- A Read share produced a read-only expense list
- The CLI renders two different IDs identically

<!--
## Slide 12 — What broke
Name them plainly, no apology.

"Each one is in the journal with the fix. The owner one is the most instructive: the
visibility model was designed around ownership while the data was written by the only
person who owned everything. So the coordinator saw nothing, not even her own events."
-->

---

## Gaps, written down

- No email, attachments or Chatter
- Both demo users on the last two licences
- The rule keys on a hand-set status

<!--
## Slide 13 — Gaps
"No email, no attachments, no Chatter. Both demo users sit on the last two licences. The
rule keys on a status someone sets by hand. That is the next two weeks, listed."
-->

---

<!-- _class: lead -->
# Working proof, in two days

### The gap list is written down. Which parts do you want first?

<!--
Close, then stop talking. Let them ask.
-->
