# [Initiative Name] - Local Technical Companion
- Role: Repository-local technical companion
- Execution source of truth: [Vikunja project / task link or identifier at https://vikunja.wint3rmute.com]
- Last updated: YYYY-MM-DD
- Owner / editors:

## Purpose
- What technical context this file preserves for future agents and collaborators.
- Why this information belongs in the repository instead of only in Vikunja.

## Usage Rules
- Vikunja is the canonical tracker for:
  - status (`done` flag, in-progress vs. backlog)
  - assignees
  - due dates
  - priority
  - blockers (sub-tasks with `relationKind: blocking` / `blocked`)
  - progress updates (task comments)
- This file should contain:
  - repo-specific technical notes
  - file paths and component touchpoints
  - commands and environment gotchas
  - architectural decisions that help future implementation
- This file should not contain:
  - duplicated task-by-task status from Vikunja
  - long-running progress logs better suited to Vikunja comments
  - a parallel checklist that can drift from the source of truth
- If a Vikunja task is still open, do not restate it here as if its outcomes are already complete.
- Keep execution truth in Vikunja and use this file for technical context only.

## Vikunja Source Of Truth
- Instance: `https://vikunja.wint3rmute.com`
- Project:
- Parent project (if any):
- Top-level / program task:
- Phase / workstream parent tasks:
- Key sub-tasks:
- Labels in use:
- Timeline / due dates:

## How Agents Should Work
- Start in Vikunja first:
  - List projects (`vikunja_projects` `subcommand: list`) and open the relevant one.
  - Read the project's tasks and relevant sub-tasks (`vikunja_tasks` `subcommand: list` / `subcommand: get` / `subcommand: relations`).
  - Read recent comments on the active task.
- Use this file second:
  - Pull technical context from here before editing code or docs.
- Update work in Vikunja, not here:
  - update task state (`vikunja_tasks` `subcommand: update`, set `done: true` when complete)
  - leave a concise progress comment (`vikunja_tasks` `subcommand: comment`)
  - update due dates, priority, or labels there if needed
- After updating Vikunja:
  - re-read the task description, latest comment, and active sub-tasks
  - make sure they do not overstate completion or contradict each other

## Recommended Vikunja Taxonomy
- Project:
  - overall goal, scope, target date, milestones
- Parent task:
  - phase or workstream
- Sub-task (`relationKind: subtask`):
  - actionable item with definition of done
- Comment:
  - progress update or handoff
- Preferred conventions:
  - `done: false` + low priority = `Backlog`
  - `done: false` + due date set = `Planned`
  - `done: false` + comment "Status: In Progress" = `In Progress`
  - `done: false` + label `blocked` (or blocking relation) = `Blocked`
  - `done: true` = `Done`

## Agent Update Format
- Use short Vikunja task comments with this structure:

```md
Status: In Progress
Done:
- Completed item

Next:
- Next item

Blockers:
- None

Links:
- PR/doc/task references
```

## Status Accuracy Rules
- Open Vikunja tasks must not be written as if their outcomes are already achieved.
- Use `Done when` for completion criteria, not present-tense completion language.
- Use `Current status` or `Remaining work` for what is true now.
- In the `Done:` section of a Vikunja task comment, include only work that belongs to the current task or phase.
- Do not restate accomplishments from earlier phases as progress on the active phase; reference the earlier task instead.

## Repository-Specific Context
- Key systems / integrations:
- Relevant MCP servers / APIs:
- Environment or auth notes:
- Known tool limitations:

## Local Files Worth Checking
- `CURSOR_README.md`
- `.cursor/memory/memory.md`
- [Other important local docs]

## Technical Notes
- Important implementation details:
- File or directory touchpoints:
- Commands / scripts worth remembering:
- Data model or schema notes:

## Open Technical Questions
- Question:
- Question:

## Handoff Checklist
- Confirm the active Vikunja task and parent workstream.
- Leave a concise Vikunja task comment with `Status`, `Done`, `Next`, and `Blockers`.
- Update this file only if new repo-specific technical context was discovered.
- Do not duplicate task-by-task status here.

## Changelog
- [YYYY-MM-DD] Created local technical companion.
