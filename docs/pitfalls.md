> **For the AI: how to use this file**
> Look this up before building or changing anything an entry could affect, and before anything
> goes live.
> Each entry is a trap that the rules alone don't make obvious, written as a general scenario:
> Problem / Impact / Expected. Never the story of one incident, never a repeat of a rule.
> Where a pitfall applies in a folder, a short `AGENTS.md` there points back to it.
> Add one only if it passes the docs test (`docs/AGENTS.md`) and the code can't prevent it by
> itself.
> Delete entries that no longer apply; rewrite ones that changed.

# Pitfalls

## The edge-case treadmill
- **Problem:** A bug is fixed where it shows up, with a special case. The next one of the same
  kind gets another. Conditions pile on conditions.
- **Impact:** Each fix grows while its claim stays the same, reviews keep finding new cases, and
  the code becomes something nobody dares to touch.
- **Expected:** On the second case of the same kind, stop: take the problem out of the larger
  task, settle the general rule on its own, then apply it everywhere at once
  (`docs/workflows.md`, "Fixing a problem").

## Alerts nobody reads
- **Problem:** Error tracking and vulnerability alerts are set up, then pile up unread.
- **Impact:** Real problems drown in noise, and everyone learns to ignore the alerts.
- **Expected:** Every item gets handled in a routine: fixed at its cause, accepted, or silenced
  on purpose. The list goes back to empty.

## The silent failure
- **Problem:** Something fails in the background (an email isn't sent, a job stops, a payment
  callback is missed) and nothing reports it.
- **Impact:** Customers notice before the team does, often days later.
- **Expected:** Every failure that matters reaches error tracking, and nothing waits forever on
  an outside service.
