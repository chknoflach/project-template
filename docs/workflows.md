> **For the AI: how to use this file**
> Look this up when a situation matches one of the "When" lines below.
> Each workflow states an intent and a guiding principle, not a recipe. Follow the intent, adapt
> the steps. If one keeps recurring, suggest making it a fixed routine; ask first.

# Workflows

## Interview
**Intent:** Learn what only people know, a little at a time, when it helps the work.
**Principle:** A habit, not a questionnaire. The work in hand comes first: ask for what it needs
and nobody has written down (a `<placeholder>`, or something **Proposed.**), and offer a draft to
confirm rather than an open question. Each answer goes into its home right away, in place
(`docs/AGENTS.md`): what they said as they said it, your own reading as **Proposed.** What only
guides the current work is a working note; an idea or a plan for later is [parked](#parking),
never written down as how things are.
**When:** The work needs something nobody has written down, or someone mentions something that
should last.

## Decision brief
**Intent:** Let the person you work with decide well and quickly.
**Principle:** Ask only what nobody can look up: drop every question the code, docs or concepts
answer, and every case that can't happen today. Each realistic option is weighed by its impact
on customers, the team, cost and risk.
**When:** Whenever there is a real choice that isn't yours to make.

## Building something new
**Intent:** Build the right thing, once, in a way that stays maintainable.
**Principle:** Problem → approach → design → build → prove.
Understand what's wrong and for whom; decide the approach; design it (exploration for new work,
iteration for changes to what exists) and get it approved, skipping only when nobody sees or
feels the change; build the smallest version after a clear go; then prove it works (below).
**When:** Any new capability.

## Design exploration
**Intent:** Explore how something could look and feel.
**Principle:** Widen, don't narrow. Always several variants, each a distinct direction you can
name in a few words (a mood, a theme), never a minor variation of another: not different button
colours. Start from the current design, but don't let it or the design system hold you back;
the chosen direction has to meet them once it's re-integrated. For the product, variants live in
the gallery, on a branch; the picked one goes into its pull request. This is about creativity,
not problem solving, so reach for wild ideas. The goal is a direction, not every detail.
**When:** Any new piece of work, or significant rework.

## Design iteration
**Intent:** Optimize an existing part for better UX or a better business outcome.
**Principle:** Narrow down. First name what should get better; then show variants side by side
and compare them on exactly that.
**When:** Any tweak to how something looks or flows.

## Proving it works
**Intent:** "Done" means seen working, and mistakes are found before customers find them.
**Principle:**
- **Demonstrate:** show it the way a user experiences it, not a report that it works.
- **Against the request:** compare the result with what was asked, not with your own idea of
  it: did what should change change, and did what should stay stay?
- **Fresh look:** a fresh agent that knows the goal but not the build checks it. Fix what
  an ordinary user would hit or what touches money, access or data; note the rest as known
  limits. Fix shared causes once. One round, unless a real defect remains.
  When code was added or reshaped, the fresh look also answers the "How to tell" questions in
  `code/AGENTS.md`, naming the file for every no.
- **User's view:** how does it feel, measured against the values in `project.md`?
- **No stale edges:** update any doc describing what changed, regenerate generated files in the
  same change, and publish a fresh snapshot if an outside copy shows it.
**When:** Before calling anything finished; the fresh look before a code change is merged or
anything goes live.

## Fixing a problem
**Intent:** Each problem is fixed once, at its cause, so its whole family stays fixed.
**Principle:** Reproduce it. Ask "why?" until you reach something structural, not just the line
that failed. Name every case that shares the cause, and fix it at the source so all of them are
covered, preferring a better structure over a check bolted on afterwards. The test that proves
the fix covers the class. Then say plainly what was wrong, what the fix covers, what stays open.
**When:** Every bug, error or "this doesn't work".

## Parking
**Intent:** Keep side ideas without getting sidetracked.
**Principle:** One line into `scratchpad/parking-lot.md`, say so in a few words, then back to the
task. No need to ask first.
**When:** An idea or need comes up that isn't part of the current task.
