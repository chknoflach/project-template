> **For the AI: how to use this file**
> The rules for the whole project. Look this up whenever a task touches how the project should
> work or behave. How the implementation is built: `code/AGENTS.md`.
> Each rule states an intent and why. Follow the intent; the how is yours.
> These are the project's own decisions. The general rules are in the root `AGENTS.md`; nothing
> here repeats them. Only rules that apply now. Change a rule in place; a new one sharpens or
> merges into an existing one, never sits beside it.

# Rules

## Operating the project
- **Agents operate the project; MCP comes first.** Everything the team controls is reachable over
  MCP before anywhere else. An admin UI is built only when explicitly asked for. Why: the team
  works through their agents, and a control that only exists in a UI can't be delegated.

## Secrets
- **Secret values never reach an agent's context, chat, code, docs or logs.** Agents use secret
  files only through commands that don't show the values. Name the setting, never the value.
- A leaked secret is replaced, not just deleted.

## People's data
The data of visitors, customers and users.
- **People's data is borrowed.** Collect only what's needed, keep it in the EU where possible,
  be able to delete a person on request.
- Real people's data never goes into tests, demos, logs or outside AI services.

## Keeping watch
- Errors and vulnerable dependencies are reported automatically and looked at in regular
  routines (`routines/`).

## Design
Design lives in code (`code/AGENTS.md`, "Design lives in code"); how interfaces should
work for people and agents: `docs/interfaces.md`.
