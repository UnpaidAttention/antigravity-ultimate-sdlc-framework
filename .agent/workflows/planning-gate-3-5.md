---
description: Verify Planning Gate 3.5 criteria. All features must be decomposed into AIOUs with wave assignments before proceeding.
skills_required:
  - verification-testing
  - completeness-matrix
  - aiou-decomposition
  - systematic-evaluation
  - rarv-cycle
---

# /planning-gate-3-5 - Gate 3.5 Verification

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## Prerequisites

- Phase 3.5 (AIOU Decomposition) must be complete

If prerequisites not met:
```
Phase 3.5 not complete. Run /planning-phase-3-5 first.
```

---

## Purpose

Gate 3.5 ensures all features are properly decomposed before investing in security, testing, and infrastructure planning. This is a **BLOCKING** gate - development cannot begin without passing.

---

## Workflow

### Step 1: Load Gate 3.5 Criteria

Load criteria from `.context/gate-criteria.md` § Planning Council Gates → Gate 3.5.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 2: Generate Gate Report

Use **Display Template** from `council-planning.md` to show: Gate 3.5 Verification Report

### Step 3: Gate Decision

**If ALL criteria pass:**

```
## Gate 3.5: PASSED

All features properly decomposed into AIOUs with valid wave assignments.

**Next Step**: Run `/planning-supporting-specs` to continue to Supporting Specifications (Security, Testing, Infrastructure, Sprint Planning)
```

**If ANY criterion fails:**

Use **Display Template** from `council-planning.md` to show: Gate 3.5: FAILED

### Step 4: Update State

If PASS:
1. Update `project-context.md`:
   - Set Gate 3.5: Passed

2. Update `council-state/planning/current-state.md`:
   - Mark Gate 3.5 passed with timestamp

If FAIL:
1. Update `council-state/planning/WORKING-MEMORY.md`:
   - Document issues found
   - Track what needs fixing

---
