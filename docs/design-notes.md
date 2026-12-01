# Design notes — why the model is shaped this way

Not documentation of what exists; that is in the metadata. This is the reasoning, so it can
be defended, argued with, or overturned.

## Expense is a master-detail child, not a lookup

An expense has no meaning without its event. Master-detail enforces that at the schema
level: no orphan expenses, no event deletion that strands rows, and cascade delete for free.

The alternative is a lookup with a validation rule. That buys reparenting and softer
deletes. It costs the cascade, and it costs the sharing inheritance, which is the next
decision and the more important one.

**Cost:** an expense cannot be moved between events. Real-world, mis-filed expenses happen
and would need a delete-and-recreate, or reparenting turned on.

## Event is Private

`ReadWrite` org-wide was the handoff's starting point and it made everything else
decorative: if everyone sees every event, `ControlledByParent` decides nothing and the
permission sets differ only in delete rights. Private is what gives the model something to
enforce.

**Cost:** coordination is harder. A coordinator cannot see a colleague's event to cover
for them. In a real org that means manual shares or a broader rule, and it is the first
thing to revisit.

## Expenses inherit the parent's visibility

A consequence of master-detail, and the point of choosing it. An expense's audience is
whoever can see its event — one rule, in one place, instead of per-record decisions.

**Cost:** you cannot hide a single expense from someone who can see its event. A sensitive
line item needs its own object or a criteria rule on the child.

## The rule keys on Status = Confirmed

A draft event has no committed spend, so there is nothing to approve. Confirmation is the
moment spend becomes real and the specialist has a reason to look.

**Cost:** status is hand-edited, so the rule is only as good as the discipline behind it.
A real build triggers confirmation from an approval, not from a picklist.

## The rule targets a public group, not the permission set

Sharing rules cannot reference permission sets. The group `Expense_Specialists` exists
purely as a sharing target and holds the one specialist.

**Cost:** membership is now a second place to maintain. Adding a specialist means the
permission set *and* the group, and forgetting the second produces a user who can edit
expenses they cannot see.

## Access level is Edit, not Read

ControlledByParent requires edit on the parent before a child can be edited. A read share
gave the specialist a read-only expense list and no ability to approve — a working-looking
role that could not do its job.

**Cost:** the specialist can edit any expense on a confirmed event, including amounts she
is approving. Real builds separate "submit" from "approve" with a locked field or a
validation rule.

## Object permission is still the gate

The specialist has no edit on `Event__c` at object level. She can edit expenses on a
shared event and cannot edit the event itself.

**Cost:** nothing here. It is the correct boundary and it is deliberate.

## The dashboard runs as admin

Deliberate, so the numbers are complete rather than scoped. Leadership asks "what are we
spending," not "what can Sam see."

**Cost:** the dashboard silently bypasses sharing. Anyone who assumes it respects the model
will be wrong, so it has to be said out loud in the walkthrough.

## What a real build would add

Approval flow so status is not hand-edited. Expense locking after approval. A criteria rule
on the child for sensitive lines. Manual share for cover. Seat headroom, since both demo
users sit on the last two Salesforce licenses.
