> **For the AI: how to use this file**
> How the project talks to the people and the agents who use it: screens, text, and tools.
> Read it before you design anything someone uses. These are guidelines; follow their intent.
> Where a part of the product has its own specifics, its folder's `AGENTS.md` adds them.

# Interfaces

## For everyone
- **Follow the jobs people do, in their words.** One concept, one screen part or one tool,
  named as in [concepts](concepts.md). Not how the data is stored.
- **Say it the way the product already says it.** The same thing is said the same way
  everywhere. A new word is a decision, not a style choice.
- **Every element earns its place.** Counts, hints, tags and sublines are tools for a job.
  Remove what doesn't help someone act or understand; assume you added too many.
- **Offer only what's possible now,** and never a dead end: every state says who ends it and how.
- **A refusal names the fix.** A warning names the consequence.

## For people
- **Labels name, they don't explain.** If a label needs a sentence, the design isn't clear yet.
- **A hint says the one thing someone must know, then stops.**
- **A design up for decision shows its full range:** forms at their smallest and fullest,
  every state.
- **A new screen, or a change people will notice, is seen before it ships.** Picking a design is
  not the go to ship it.

## For agents
- **A small surface:** a guide the agent reads first, and tools that carry out jobs by name.
  Short tool descriptions; the guide holds the map, each tool holds its own trap.
- **Change behaviour everywhere an agent reads about it,** in the same change: tool, guide,
  skills, tests.
- **A real agent conversation is the test.**
