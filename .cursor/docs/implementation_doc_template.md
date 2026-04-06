# [Initiative Name] - Local Technical Companion
- Role: Repository-local technical companion
- Execution source of truth: [Linear project / issue link or identifier]
- Last updated: YYYY-MM-DD
- Owner / editors:

## Purpose
- What technical context this file preserves for future agents and collaborators.
- Why this information belongs in the repository instead of only in Linear.

## Usage Rules
- Linear is the canonical tracker for:
  - status
  - assignees
  - due dates
  - blockers
  - progress updates
- This file should contain:
  - repo-specific technical notes
  - file paths and component touchpoints
  - commands and environment gotchas
  - architectural decisions that help future implementation
- This file should not contain:
  - duplicated task-by-task status from Linear
  - long-running progress logs better suited to Linear comments
  - a parallel checklist that can drift from the source of truth
- If a Linear issue is still open, do not restate it here as if its outcomes are already complete.
- Keep execution truth in Linear and use this file for technical context only.

## Linear Source Of Truth
- Project:
- Team:
- Program / parent issue:
- Phase / workstream parents:
- Key child issues:
- Timeline / milestones:

## How Agents Should Work
- Start in Linear first:
  - Read the project and relevant issue hierarchy.
  - Read recent comments on the active issue.
- Use this file second:
  - Pull technical context from here before editing code or docs.
- Update work in Linear, not here:
  - move issue state
  - leave a concise progress comment
  - update due dates / ownership there if needed
- After updating Linear:
  - re-read the issue description, latest comment, and active child issues
  - make sure they do not overstate completion or contradict each other

## Recommended Linear Taxonomy
- Project:
  - overall goal, scope, target date, milestones
- Parent issue:
  - phase or workstream
- Child issue:
  - actionable task with definition of done
- Comment:
  - progress update or handoff
- Preferred statuses:
  - `Backlog`
  - `Planned`
  - `In Progress`
  - `Blocked`
  - `Done`

## Agent Update Format
- Use short issue comments in Linear with this structure:

```md
Status: In Progress
Done:
- Completed item

Next:
- Next item

Blockers:
- None

Links:
- PR/doc/issue references
```

## Status Accuracy Rules
- Open Linear issues must not be written as if their outcomes are already achieved.
- Use `Done when` for completion criteria, not present-tense completion language.
- Use `Current status` or `Remaining work` for what is true now.
- In the `Done:` section of a Linear comment, include only work that belongs to the current issue or phase.
- Do not restate accomplishments from earlier phases as progress on the active phase; reference the earlier issue instead.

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
- Confirm the active Linear issue and parent workstream.
- Leave a concise Linear comment with `Status`, `Done`, `Next`, and `Blockers`.
- Update this file only if new repo-specific technical context was discovered.
- Do not duplicate issue-by-issue status here.

## Changelog
- [YYYY-MM-DD] Created local technical companion.