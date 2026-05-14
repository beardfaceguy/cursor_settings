# Local Technical Companion Rule

## Overview
Use Vikunja (`https://vikunja.wint3rmute.com`) as the execution source of truth. Repository docs in `.cursor/docs/` and `docs/` should act as local technical companions that preserve repo-specific context, not as duplicate task trackers.

## Rule Requirements

### 1. Local Doc Naming Convention
- **Format**: Use a clear initiative-focused name, such as `IMPLEMENTATION_DOC_<INITIATIVE>.md`
- **Location**: `.cursor/docs/` or `docs/`
- **Purpose**: Capture technical notes, file touchpoints, environment gotchas, and handoff context that belong in the repo

### 2. When to Create or Update Local Docs
- **Create** a local technical companion when an initiative needs repository-specific context that will help future agents
- **Update** it when:
  - important technical context changes
  - file touchpoints or commands become relevant to future work
  - environment or auth gotchas are discovered
  - architectural or implementation notes would otherwise be lost
- **Do not** update it just to mirror task status, ownership, or checklist progress already tracked in Vikunja

### 3. What Belongs In Local Docs
- Repository-specific technical notes
- Key file and directory references
- Commands, scripts, and environment caveats
- Architectural context and implementation decisions
- Handoff guidance for future agents working in this codebase

### 4. What Does Not Belong In Local Docs
- A duplicate task tracker
- Long-running status logs
- Repeated task-by-task progress already stored in Vikunja
- Ownership, due dates, or blockers that belong in Vikunja task fields or comments

### 5. System Of Record
- **Vikunja**: status, assignees, due dates, priority, blockers, sub-tasks, progress comments
- **`.cursor/docs/` and `docs/` local companion docs**: repo-specific technical context
- **`memory.md`**: cross-cutting reusable knowledge across multiple efforts

## Good Examples
- "Documented that `vikunja_*` MCP tools are the approved path for task management in this repository."
- "Added the key files and workflow notes future agents should read before updating the Vikunja integration."
- "Recorded the command sequence and auth behavior that did not fit cleanly in a Vikunja task comment."

## Avoid
- "Updated local markdown checklist to show task X is In Progress."
- "Copied due dates and ownership from Vikunja into `.cursor/docs/`."
- "Maintained a second phase tracker alongside the Vikunja project."

## Enforcement
- This rule applies to all future implementation docs in `.cursor/docs/` and `docs/`
- Local docs should remain concise and technical
- Vikunja should remain the canonical execution tracker
