---
description: Verify Planning Gate 1.5 criteria. All features identified, user-confirmed scope, anti-truncation declaration signed. Generates scope-lock.md on PASS.
skills_required:
  - verification-testing
  - completeness-matrix
  - feature-deliberation
  - systematic-evaluation
  - rarv-cycle
---

# /planning-gate-1-5 - Gate 1.5 Verification

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## Prerequisites

- Phase 1.5 (Deliberation) must be complete

If prerequisites not met:
```
Phase 1.5 not complete. Run /planning-phase-1-5 first.
```

---

## Purpose

Gate 1.5 ensures **ALL features** are identified before investing in architecture and detailed design. This is a **BLOCKING** gate that enforces the "no feature truncation" principle.

**Critical**: This gate prevents the common AI failure mode of silently omitting features to simplify scope. ALL features from the product concept must be accounted for.

---

## Workflow

### Step 1: Load Gate 1.5 Criteria

Load criteria from `.context/gate-criteria.md` § Planning Council Gates → Gate 1.5.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 2: Generate Gate Report

Use **Display Template** from `council-planning.md` to show: Gate 1.5 Verification Report

### Step 3: Gate Decision

**If ALL criteria pass:**

1. Update `project-context.md`:
   - Set Gate 1.5: Passed

2. Update `council-state/planning/current-state.md`:
   - Mark Gate 1.5 passed with timestamp

3. **Generate `specs/scope-lock.md`** (MANDATORY on PASS):

```markdown
# Scope Lock — [Project Name]

Generated: [ISO 8601] | Gate 1.5: PASSED
Total Features In Scope: [count]

**This file is the canonical list of all features that MUST be planned.**
All downstream phases (3, 3.5, 4-7, 8) verify their output against this list.
Features cannot be removed from this list without explicit user approval.

## In-Scope Features

| # | Feature ID | Feature Name | Module/Domain | Complexity |
|---|-----------|-------------|---------------|------------|
| 1 | F-001 | [name] | [module] | Simple/Moderate/Complex |
| 2 | F-002 | [name] | [module] | Simple/Moderate/Complex |
| ... | ... | ... | ... | ... |

## User-Excluded Features (if any)

| # | Feature Name | User's Reason | Excluded At |
|---|-------------|---------------|-------------|
| — | [name] | [user's stated reason] | Phase 1.5 |
```

4. Display:

Use **Display Template** from `council-planning.md` to show: Gate 1.5: PASSED

**If ANY criterion fails:**

Use **Display Template** from `council-planning.md` to show: Gate 1.5: FAILED

### Step 4: Update State

If PASS:
1. Update `council-state/planning/current-state.md`:
   - Mark Phase 1.5: Complete
   - Mark Gate 1.5: Passed with timestamp
2. Verify `specs/scope-lock.md` was generated with correct feature count

If FAIL:
1. Update `council-state/planning/WORKING-MEMORY.md`:
   - Document issues found
   - Track what needs fixing

---
