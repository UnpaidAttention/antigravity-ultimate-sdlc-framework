---
description: Rollback to a previous git checkpoint
skills_required:
  - git-operations
  - checkpoint-management
  - systematic-debugging
  - documentation-standards
  - rarv-cycle
---

# Development Rollback Workflow

> Trigger: `/dev-rollback`

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocols per `.agent/rules/council-development.md`

## Description

Rolls back to a previous checkpoint when current state is broken or unsalvageable. Use when errors persist after multiple fix attempts.

## Why This Workflow Exists

The CLAUDE.md specifies: "If stuck after 3 attempts: document issue, rollback to checkpoint, ask user." This workflow implements that recovery procedure safely.

## When to Use

- Tests failing and can't be fixed after 3 attempts
- Code is in a broken state
- Wrong architectural approach taken
- Need to abandon current AIOU approach
- Merge conflicts that are too complex

## ⚠️ Warning

**Rollback destroys uncommitted changes.** This workflow will:
- Document the current state (what went wrong)
- Reset to a previous known-good state
- Lose any work not committed

## Steps

### Step 1: Document Current State

Before rolling back, capture what went wrong:

Ask user:
- What was being attempted?
- What went wrong?
- What fixes were tried?

Create a **Failure Report Artifact**:

Use **Display Template** from `council-development.md` to show: Rollback Report

### Step 2: List Available Checkpoints

// turbo
```bash
# Show available checkpoints
git tag -l --sort=-creatordate | head -20
```

### Step 3: Select Checkpoint

```bash
# Stash any changes (just in case)
git stash push -m "pre-rollback-stash-[timestamp]"

# Reset to checkpoint
git reset --hard [checkpoint-tag]

# Verify state
git log -1 --oneline
git status
```

### Step 6: Verify Rollback

// turbo
```bash
# Run tests to confirm good state
npm test
```

### Step 7: Update State Files

```bash
git stash list
git stash show -p stash@{0}
git stash pop  # Apply and remove
```
