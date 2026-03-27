---
description: Create a git checkpoint for safe rollback
skills_required:
  - git-operations
  - checkpoint-management
  - verification-testing
  - documentation-standards
  - rarv-cycle
---

# Development Checkpoint Workflow

> Trigger: `/dev-checkpoint`

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocols per `.agent/rules/council-development.md`

## Description

Creates a git checkpoint (tag) at a known-good state. Enables safe rollback if future changes cause problems.

// turbo-all

## Why This Workflow Exists

AI agents may introduce bugs or make changes that break previously working code. Checkpoints provide:
- Safe rollback points
- Clear progress markers
- Audit trail of development
- Recovery from mistakes

## Pre-Conditions

- Git repository must be initialized
- Should have no failing tests (or document known failures)
- Working directory should be clean (or changes should be staged)

## Steps

### Step 1: Verify Clean State

// turbo
```bash
# Check for uncommitted changes
git status --short
```

### Step 2: Run Tests

```bash
# Verify tests pass before checkpoint
npm test
```

### Step 3: Determine Checkpoint Name

```bash
# Create annotated tag
git tag -a "[checkpoint-name]" -m "[description]"

# Verify tag created
git tag -l "[checkpoint-name]"
```

### Step 5: Document Checkpoint

### Notes

[Any context about this checkpoint]

### Step 7: Confirm Success

Announce:
> "Checkpoint '[name]' created successfully. You can rollback to this point using `/dev-rollback`."

## Artifacts Generated

- **Checkpoint Artifact**: State documentation

## Checkpoint Strategy

**Create checkpoints:**
- Before starting each wave
- After each wave completes
- After quality gates pass
- Before risky/complex AIOUs
- When something is "working" and you're about to change it

**Naming conventions:**
- Keep names descriptive but concise
- Include wave/AIOU numbers when relevant
- Use lowercase with hyphens
