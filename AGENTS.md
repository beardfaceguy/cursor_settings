# AGENTS.md

Cross-tool guidance for AI coding agents working in this repository.

## Quick start (new agents)

**Do these in order. Do NOT skip to reading source code.**

1. Read this file fully — project context, repo layout, conventions.
2. **Go to Vikunja first.** Use the Vikunja MCP tools against
   `https://vikunja.wint3rmute.com` to list projects (`vikunja_projects` with
   `subcommand: list`), open the relevant pcLinuxLaptop project, and read its
   tasks and comments (`vikunja_tasks` with `subcommand: list` /
   `subcommand: get`). Vikunja is the authoritative source for what's been
   done, what's in progress, and what's planned. Understand the full project
   state from Vikunja before touching the system.
3. Check `.cursor/rules/` if scoped rule files exist.
4. Check `docs/` for technical specs, runbooks, and reference material.
5. **Only then** begin work on the specific task.

## What is pcLinuxLaptop?

This workspace manages configuration, setup, and maintenance of the primary
development laptop — a Framework Laptop 16 (AMD Ryzen AI 300 Series) running
Ubuntu 25.10 / KDE Plasma 6 (Wayland).

Work tracked here is system administration: display/dock configuration, network
stability, desktop environment setup, security hardening, peripheral setup, and
development toolchain configuration. There is no traditional application source
code — the repo holds documentation, scripts, configuration notes, and SQL
snapshots used during setup.

### Hardware

| Component | Detail |
|-----------|--------|
| Model | Framework Laptop 16 (AMD Ryzen AI 300 Series) |
| CPU | AMD Ryzen AI 7 350 — 8 cores / 16 threads, up to 5091 MHz |
| GPU | NVIDIA GeForce RTX 5070 Max-Q / Mobile |
| RAM | 32 GB DDR5-5600 dual-channel (2x 16 GB SODIMM) |
| Storage | WD_BLACK SN7100 500 GB NVMe |
| OS | Ubuntu 25.10 (Questing Quokka), kernel 6.17 |
| DE | KDE Plasma 6 (Wayland) |
| Hostname | pcLinuxLaptop |

## Systems of record

| What | Where |
|------|-------|
| Vision, roadmap, project status | Vikunja (`https://vikunja.wint3rmute.com`) |
| Research findings and analysis | Vikunja task descriptions and comments, plus `docs/` |
| Task status and ownership | Vikunja tasks |
| Architecture decisions | `docs/` directory |
| Coding rules and conventions | This file + `.cursor/rules/` |

Technical documentation that doesn't fit in Vikunja (runbooks, scripts, config
snippets, reference SQL) goes in `docs/`. Use Vikunja task descriptions and
comments for status, ownership, and short narrative updates. Use `docs/` for
anything an agent or developer needs while working on the machine.

## Active Vikunja projects

These projects live in Vikunja at `https://vikunja.wint3rmute.com`. Check
Vikunja for current status — this list is a snapshot for orientation, not a
live tracker.

- Apple Cinema Display — ACD Wake Setup
- Triple Monitor Docking Station — Home (MOKiN UC0554)
- Triple Monitor Docking Station (TobenONE UDS033B)
- WiFi Stability — Work Network (Alix)
- OSX-KVM local testing environment
- RAM Upgrade for pcLinuxLaptop
- Home Network Security Hardening
- Viture Luma Ultra — Breezy Desktop Setup
- Local DNS Server Review
- Import SSH Keys from Dev Desktop
- Cursor Auto-Update
- SSH Server Setup
- KDE 6 Plasma Desktop Environment
- Fingerprint Scanner Authentication

## Repo layout

```
localhost/
├── AGENTS.md                # This file
├── CURSOR_README.md         # Summary of .cursor/ directory
├── docs/                    # Technical documentation, runbooks, scripts
├── .cursor/
│   ├── docs/                # Agent-facing technical reference docs
│   ├── memory/
│   │   └── memory.md        # Cross-cutting insights and reusable knowledge
│   └── rules/               # AI assistant behavior rules (see README.md inside)
└── *.md / *.sql             # Ad-hoc notes and database snapshots
```

## Prerequisites

| Dependency | Required by | Install |
|-----------|-------------|---------|
| Ubuntu 25.10 | Base OS | Pre-installed |
| KDE Plasma 6 | Desktop environment | `sudo apt install kde-plasma-desktop` |
| NVIDIA driver | GPU / display | `sudo apt install nvidia-driver-570` (check current) |
| SSH server | Remote access | `sudo apt install openssh-server` |
| Git | Version control | `sudo apt install git` |
| Cursor IDE | Development | `sudo apt install cursor` (from Cursor apt repo) |

## Coding conventions

This is a sysadmin workspace, not a traditional software project. Follow these
conventions when creating scripts, documentation, or configuration artifacts:

- **Shell scripts**: Use `bash` with `set -euo pipefail`. Include a brief
  header comment explaining purpose.
- **Configuration changes**: Document the before/after state and the reason for
  the change. Prefer reversible changes.
- **SQL files**: Use descriptive filenames with timestamps
  (e.g., `alix_instructions_registry_20260429_091634.sql`).
- **Markdown**: No emojis. Clean, professional formatting. Use standard
  markdown syntax only.
- **Secrets**: Never commit credentials, SSH keys, or tokens. Use references
  to their storage location instead.
- **System modifications**: Always record the exact commands used so they can
  be reversed or replicated on another machine.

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

For sysadmin work, "testing" means verifying the change works:

- **Configuration changes**: Confirm the service starts, the display works, the
  network connects, etc.
- **Scripts**: Run them in a dry-run or safe mode first when possible.
- **Destructive operations**: Always create a backup or snapshot before
  applying.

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

- **Secrets**: no credentials, keys, or tokens committed.
- **Reversibility**: system changes should be reversible; document rollback
  steps.
- **Idempotency**: scripts should be safe to run more than once.
- **Documentation**: non-obvious configuration changes must include a comment
  or companion doc explaining why.
- **Backup**: destructive operations must be preceded by a backup or snapshot.
- **Scope**: changes should be limited to the specific issue being addressed.
