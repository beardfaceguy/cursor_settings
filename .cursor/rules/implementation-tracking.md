# Local Technical Companion Rule

## Overview
Use Linear as the execution source of truth. Repository docs in `.cursor/docs/` should act as local technical companions that preserve repo-specific context, not as duplicate task trackers.

## Rule Requirements

### 1. Local Doc Naming Convention
- **Format**: Use a clear initiative-focused name, such as `IMPLEMENTATION_DOC_LINEAR.md`
- **Location**: `.cursor/docs/`
- **Purpose**: Capture technical notes, file touchpoints, environment gotchas, and handoff context that belong in the repo

### 2. When to Create or Update Local Docs
- **Create** a local technical companion when an initiative needs repository-specific context that will help future agents
- **Update** it when:
  - important technical context changes
  - file touchpoints or commands become relevant to future work
  - environment or auth gotchas are discovered
  - architectural or implementation notes would otherwise be lost
- **Do not** update it just to mirror issue status, ownership, or checklist progress already tracked in Linear

### 3. What Belongs In Local Docs
- Repository-specific technical notes
- Key file and directory references
- Commands, scripts, and environment caveats
- Architectural context and implementation decisions
- Handoff guidance for future agents working in this codebase

### 4. What Does Not Belong In Local Docs
- A duplicate task tracker
- Long-running status logs
- Repeated issue-by-issue progress already stored in Linear
- Ownership, due dates, or blockers that belong in Linear fields or comments

### 5. System Of Record
- **Linear**: status, assignees, due dates, blockers, milestones, progress updates
- **`.cursor/docs/` local companion docs**: repo-specific technical context
- **`memory.md`**: cross-cutting reusable knowledge across multiple efforts

## Good Examples
- "Documented that `plugin-linear-linear` is the approved MCP path for this repository."
- "Added the key files and workflow notes future agents should read before updating the Linear integration."
- "Recorded the command sequence and auth behavior that did not fit cleanly in a Linear issue comment."

## Avoid
- "Updated local markdown checklist to show CLA-9 is In Progress."
- "Copied due dates and ownership from Linear into `.cursor/docs/`."
- "Maintained a second phase tracker alongside the Linear project."

## Enforcement
- This rule applies to all future implementation docs in `.cursor/docs/`
- Local docs should remain concise and technical
- Linear should remain the canonical execution tracker
