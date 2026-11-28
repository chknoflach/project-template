> **For the AI: how to use this file**
> How the project's implementation is built. Read it before changing anything in `code/`.
> Each rule states an intent and why. Follow the intent; the how is yours. The general rules
> are in the root `AGENTS.md`; the project's decisions on secrets, people's data and design
> are in `docs/rules.md`. Both apply here too.
> A subfolder may carry its own `AGENTS.md` for what only applies there.

# Code

## Structure
The code is made of cleanly separated modules. Each owns its data and its rules, exposing a small
front as its only edge to other modules. The layout follows three paradigms:

- **Horizontal layers** are the foundational building blocks of the application, separated by
  technical role and handed only what that role needs.
- **Vertical slices** encapsulate business logic, separated by functional domain.
- **Shared tooling** encapsulates standards and reused functionality, separated by specific job,
  for example database connection, clock, money and date formatting, error reporting, UI
  components.

How to tell, asked of the finished code:
1. Does each module have its own home?
2. Is each module's stored data touched only by its own code?
3. Do modules use each other only through their front?
4. Does every request, wherever it comes in, go through the module that owns the rule, with no
   way around it?
5. Does each rule value and each calculation exist once, wording shown to people included?
6. Is each shared job solved once, in tooling that depends on no module?

## Design lives in code
Design follows the same structure as everything else; the code is its one home.
- **The UI kit is shared tooling:** the values (colours, type, spacing) and the building blocks
  every screen is made of. Its `AGENTS.md` holds the look, feel and voice as guidelines, with a
  few hard rules; reference images live beside it. A value or a block carries a short note on what
  it's for. If a screen needs something the kit lacks, the kit gets it first.
- **A screen lives in its vertical slice,** with sample data beside it.
- **A gallery shows every screen** with its sample data, in each state that matters. It's
  development tooling and never ships. It is where a design is looked at and explored.
- **New designs are explored in code, on a branch.** The picked one goes into a pull request;
  the rest is dropped.
- **Tools outside the repo** (a shared canvas, a preview link) get a snapshot made from the
  repo, for looking and commenting. Nothing is edited there, and a decision exists only once
  it's in the repo.

## Code
- **Code work happens in its own git worktree, outside the project folder.** The project folder
  stays on `main`, so what we know can be saved there at any time. A note that describes a code
  change travels in its pull request; any other note in an `AGENTS.md` under `code/` is
  committed and pushed straight to `main`.
- **You land the pull request.** Once checks pass, open the pull request, ask the person for a
  yes, merge it yourself, and remove the branch and worktree. Stopping after a push leaves work
  stranded; if anything stops you from opening or merging it, say so and park the blocker in
  `scratchpad/parking-lot.md`.
- **Permissions are enforced where the data is.** Hiding a button is not protection.
- What comes in from outside (visitor input, uploads, other services, AI output) is checked
  where it comes in.
- **Dependencies are a risk we take on purpose.** Few, well-known ones; upgrades deliberate, not
  automatic. Never a release younger than 14 days: that's where supply-chain attacks land.
- A long file is a reason to ask whether it holds one concern; its length alone never decides.

## Tests
- **Tests protect what users and the business rely on,** not the shape of the code. Depth
  follows risk.
- **A fix comes with a test that failed before it.**
- **Tests move with the product.** When a change calls for it, tests are updated, merged or
  removed in the same change. A test changes because the product changed, never so that a
  wrong result passes.
- **A test run is clean:** no warnings, no stray output. A run that checked nothing is a
  failure. A flaky test is fixed, not re-run.
- **A check guards structure, not a number.** It tests what a rule protects (each module
  owning its data, one home per concern), never a stand-in like a line count.

## MCP tools
How the team's agents operate the project (why MCP comes first: `docs/rules.md`).
- **Exactly four MCP tools — never one tool per action:** `read_me`, `read`, `write`, and
  `irreversible`. Every action is an operation passed by name (e.g. `read(op, args)`), not its own
  MCP tool. `read_me` is searchable and serves the documentation on demand, an index first, then
  one page at a time. Why: every tool in the list costs every session, whether it's used or not,
  while an agent pays only for the pages it reads.
- **Each operation lives in exactly one execution tool by the worst it can do:** `read`, `write`,
  or `irreversible`. Irreversible means nothing can put it back, or it reaches outside the project
  (a message sent, money moved); it is where "A clear yes first" applies. Why: the team can let
  routine work run freely and still be asked where it counts.
- **Keep the irreversible part small.** The work happens in steps that can be redone; the
  irreversible step only finalises it, and what it will do can be seen before it runs. Why:
  the yes is asked once, for exactly what goes out.
- **Every job is doable this way,** through the same modules and checks as every other way in.
  Pages explain whole jobs, not only single operations; they come from the same place the
  server checks calls against. How a tool should read and behave: `docs/interfaces.md`.

Once the MCP server has its own folder, this section moves into that folder's `AGENTS.md`.
