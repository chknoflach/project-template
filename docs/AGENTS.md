> **For the AI: how to use this file**
> How the project's docs and rules are written. Read it before changing `project.md` or any
> `AGENTS.md`.

# Docs

- **Adding to the root `AGENTS.md` or `docs/` is the exception.** Something goes in only if it
  passes all four: it stays true beyond the current work, it matters for future work, it
  cannot be inferred from code, and it adds value permanently. When in doubt, leave it out.
- **General rules live in the root `AGENTS.md`; every other file says where and how they
  apply,** plus the project's own decisions. A detail file never repeats a general rule.
- Intent and why, not recipes and not what the code shows. A change that makes a doc wrong
  fixes it in the same change.
- **When a text and the code disagree:** a text that describes how things are is wrong, so fix
  or delete it right then. A text that describes what is to be built (a plan, a brief, a
  design) is the goal, and the code changes.
- **Folders are organised by purpose, not by file type.** `docs/` holds what applies to
  everything; whatever belongs to one concern lives with it (its notes, scripts and files
  together), in a folder with its own `AGENTS.md`. Read that before changing anything there.
- **A folder's `AGENTS.md` loads by itself when an agent works there.** Tools that follow the
  AGENTS.md convention apply it; for Claude Code, a one-line `CLAUDE.md` beside it pulls it in.
  A new folder with its own rules gets both files.
- **Rules sit where the work happens.** A rule only helps if it's in front of you when it
  applies. So each folder's `AGENTS.md`, skill or routine links to the rules that matter there.
  When a rule gets missed, add that link instead of writing a new rule.
- **Status is marked in place:** `<placeholder>` is still open; **Proposed.** is drafted but not
  yet confirmed by a person; plain text is confirmed. What's open is found in the files
  themselves, never in a separate list.
- Fixed formats: pitfalls as Problem / Impact / Expected, workflows as Intent / Principle /
  When, concepts as their file describes.
- **Integrate in place, never append or copy.** Fold new knowledge into the single place that
  owns it — reshaping or replacing what's already there — and link to it everywhere else
  without repeating the fact. Any fact you meet in a doc is current without cross-checking
  (only `scratchpad/` is transient).
- **Only what holds for the whole team goes here.** Nothing about one person: no preferences,
  no private notes. The record says what is true, decided or open, never who said it or whose
  turn it is; the same holds for working notes.
- Everyone may change these files. Everything is in English.
