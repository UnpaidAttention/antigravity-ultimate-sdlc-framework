---
description: Roll back development to a specific wave completion point. Use when a wave introduces fundamental issues that require reverting.
skills_required:
  - rarv-cycle
  - clean-code
---

# /rollback - Development Wave Rollback

---

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| `wave` | Yes | Target wave to roll back to (e.g., `3` to revert to post-Wave 3 state) |

---

## Purpose

When a wave introduces fundamental issues (wrong architecture, broken dependencies, irrecoverable technical debt), `/rollback` restores the codebase and state to a previous wave's completion point.

**Use sparingly.** This discards completed work. Consider `/amend` first for targeted fixes.

---

## Prerequisites

- Must be in Development Council
- Target wave must have been completed
- Git tags from wave completion must exist (format: `wave-N-complete`)

---

## Rollback Steps

### Step 1: Confirm Scope

Use **Display Template** to show the rollback status
Use **Display Template** from `council-development.md` to show: ⚠️ Rollback Confirmation

**WAIT for user confirmation before proceeding.**

### Step 2: Git Rollback

1. Check for git tag: `wave-[N]-complete`
2. If tag exists: `git reset --hard wave-[N]-complete`
3. If tag doesn't exist: Display available tags, ask user to choose

### Step 3: State File Rollback

1. Update `council-state/development/current-state.md`:
   - Reset current wave to [N+1] (next wave to implement)
   - Uncheck waves after [N]
2. Update `council-state/development/WORKING-MEMORY.md`:
   - Clear entries related to discarded waves
   - Add rollback note with reason
3. If multi-run: Update `run-tracker.md` to reflect rolled-back state

### Step 4: Log the Rollback

Append to `progress.md`:

Use **Display Template** from `council-development.md` to show: ⚠️ ROLLBACK — [Date]

### Step 5: Resume

Use **Display Template** to show the rollback status
Use **Display Template** from `council-development.md` to show: Rollback Complete

---

## Constraints

- Only available in Development Council
- Cannot rollback past Wave 0-1 (types/utilities are foundational)
- User confirmation is MANDATORY — never auto-rollback
- Git tags must exist; if not, rollback is not possible
