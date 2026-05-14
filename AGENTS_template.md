# AGENTS.md

Cross-tool guidance for AI coding agents working in this repository.

## Quick start (new agents)

**Do these in order. Do NOT skip to reading source code.**

1. Read this file fully — project context, repo layout, conventions.
2. **Go to Vikunja first.** Use the Vikunja MCP tools against
   `https://vikunja.wint3rmute.com` to list projects (`vikunja_projects` with
   `subcommand: list`), open the relevant project, and read its tasks and
   comments (`vikunja_tasks` with `subcommand: list` / `subcommand: get`).
   Vikunja is the authoritative source for what's been done, what's in
   progress, and what's planned. Understand the full project state from
   Vikunja before touching the codebase.
3. Check `.cursor/rules/` if scoped rule files exist.
4. Check `docs/` for technical specs (protocol, architecture decisions).
5. **Only then** read source code as needed for your specific task.

## What is {PROJECT_NAME}?

<!-- Brief description of the project: what it does, why it exists, current phase. -->

## Systems of record

| What | Where |
|------|-------|
| Vision, roadmap, project status | Vikunja (`https://vikunja.wint3rmute.com`), project "{PROJECT_NAME}" |
| Research findings and analysis | Vikunja task descriptions and comments, plus `docs/` |
| Task status and ownership | Vikunja tasks |
| Architecture decisions | `docs/` directory |
| Coding rules and conventions | This file + `.cursor/rules/` |

<!-- Add project-specific entries (config files, specs, etc.) as needed. -->

Technical documentation that doesn't fit in Vikunja (specs, diagrams,
benchmarks, design docs) goes in `docs/`. Use Vikunja task descriptions and
comments for status, ownership, and short narrative updates. Use `docs/` for
anything an agent or developer needs while reading or writing code.

## Repo layout

<!-- Replace with actual directory tree. Example:

```
project_name/
├── AGENTS.md            # This file
├── docs/                # Technical documentation
├── src/                 # Source code
└── tests/               # Test suite
```
-->

## Prerequisites

<!-- List dependencies, how to install them. Example:

| Dependency | Required by | Install |
|-----------|-------------|---------|
| Python 3.11+ | Running the project | system package manager |
| pytest | Tests | `pip install -r tests/requirements.txt` |
-->

## Coding conventions

<!-- Project-specific coding standards. Examples of things to document:
- Language and version
- Framework / runtime
- Serialization format
- Error handling patterns
- Naming conventions
- Testing requirements
-->

## Testing

**Test-driven development is required.** When building new functionality, write
tests as part of the same change — not as a follow-up task. Specifically:

- **New features**: add tests covering success paths, error paths, and edge
  cases.
- **Bug fixes**: add a regression test that would have caught the bug before
  applying the fix.
- **Run the test suite** before considering a change complete. All tests must
  pass.

A PR or change that adds functionality without corresponding tests is
incomplete.

<!-- Describe test layers, how to run them, fixtures, etc. -->

## Vikunja project management

Keep Vikunja accurate **as you work**, not after being asked. Vikunja is at
`https://vikunja.wint3rmute.com`; interact with it via the `vikunja_*` MCP
tools (`vikunja_projects`, `vikunja_tasks`, `vikunja_labels`, etc.).

- **Before starting work**: check if a relevant task exists. If not, create one
  with `vikunja_tasks` (`subcommand: create`) under the right project and mark
  it in progress (uncheck `done`, set a sensible priority/due date if known).
- **While working**: if scope changes or you discover sub-tasks, update the
  task description (`vikunja_tasks` with `subcommand: update`) or create
  related sub-tasks via `vikunja_tasks` `subcommand: relate` with
  `relationKind: subtask`.
- **After completing work**: mark the task done (`vikunja_tasks` with
  `subcommand: update` and `done: true`). If the work produced decisions,
  trade-offs, or research worth preserving, capture it in the task description,
  a final comment (`vikunja_tasks` with `subcommand: comment`), or a doc under
  `docs/`.
- **If you create new files or components**: make sure the task description
  reflects what was actually built, not just what was planned.
- **Never backfill** a batch of tasks after the fact. Each piece of work should
  have a task created before or at the start of that work.

The user should be able to open Vikunja at any time and see an accurate picture
of what's done, what's in progress, and what's next.

## Review checklist

When reviewing or producing a diff:

<!-- Project-specific review items. Examples:
- **Config**: no hardcoded strings that could change.
- **Responses**: must be structured (JSON, etc.). No raw text output.
- **Error handling**: no panics or unhandled exceptions in request paths.
- **Tests**: new functionality must include tests in the same change.
- **Dependencies**: flag new dependency additions for confirmation.
-->
