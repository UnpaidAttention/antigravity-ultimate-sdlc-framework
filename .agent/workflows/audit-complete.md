---
description: Complete Audit Council and generate handoff to Validation Council.
skills_required:
  - verification-testing
  - documentation-standards
  - completeness-matrix
  - handoff-protocols
  - rarv-cycle
---

# /audit-complete - Complete Audit Council

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Purpose

Verify Audit Council completion, generate handoff document, and prepare for Validation Council.

---

## Pre-Conditions

- Both tracks (Testing, Audit) must be complete
- Gates T3, A2, and A3 must pass
- Quality scorecard must be generated

---

## Workflow

### Step 1: Verify All Tracks Complete

Check track completion:

**Testing Track (T1-T5)**:
- [ ] T1: Feature inventory complete
- [ ] T2: Functional testing complete
- [ ] T3: GUI analysis complete (GATE)
- [ ] T4: Integration testing complete
- [ ] T5: Performance & security testing complete

**Audit Track (A1-A3)**:
- [ ] A1: Purpose alignment verified
- [ ] A2: Completeness gap analysis done (GATE)
- [ ] A3: Quality scorecard generated (GATE)

> **Note**: Enhancement activities (E1-E4) are handled by the Validation Council, not checked here.

**If any criterion fails**: Stop and report what's missing.

### Step 2: Compile Audit Results

Gather from council state:
- Total defects found (by severity)
- Quality score
- Gap analysis results
- Enhancement ideas captured (for Validation Council handoff)

### Step 3: Generate Handoff Document

Create `handoffs/audit-handoff.md` with this structure:

Use **Display Template** from `council-audit.md` to show: Audit Council Handoff

### Step 4: Update State

1. Update `project-context.md`:
   - Mark Audit Council as complete
   - Add Gates T3, A2, A3 to "Gates Passed" table
   - Add audit-handoff.md to "Handoffs Generated" table

2. Update `progress.md`:
   - Add Audit Council completion entry

### Step 5: Report Completion

Use **Display Template** from `council-audit.md` to show: Audit Council - Complete
Use **Display Template** from `council-audit.md` to show: Audit Council Complete

---

## Notes

- Quality score should be at least 3/5 to proceed
- Critical defects should be addressed before Validation
- Handoff includes prioritized work for Validation Council
