> **For the AI: how to use this folder**
> Recurring work that keeps the project safe and healthy: what it is, how it's done, when each
> routine runs next. `due.sh` reads the table below at session start and reports what's due or
> missed; keep its three columns.
> After a routine, set its "Next run" (YYYY-MM-DD) to today plus its rhythm. An empty "Next
> run" means not scheduled yet. Never add history.

# Routines

**Intent:** The project stays healthy on a rhythm, and we find problems before customers or
attackers do.
**Principle:** Every routine ends with each open item handled (fixed at its cause, accepted, or
silenced on purpose), then its next run is set below.
- **Errors:** what keeps failing for users, and why.
- **Dependency alerts:** which risks we carry, and which upgrades are worth it now.
- **Access:** does everyone still need what they have?
- **Backup:** take a copy of the data and move it off the server (a copy on the same server
  dies with it). A backup counts only after it was loaded into a fresh copy once and checked.
**When:** When a routine is due, right after any incident, and a backup before any risky change
to data.

These four are a recommended start; adjust the tools and the rhythm to the project.

| Routine | Every (days) | Next run |
|---|---|---|
| Errors (Sentry) | 7 | |
| Dependency alerts (Dependabot) | 7 | |
| Access | 30 | |
| Backup | 7 | |
