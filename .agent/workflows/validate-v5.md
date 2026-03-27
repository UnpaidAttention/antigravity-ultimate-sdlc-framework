---
description: Execute Validation Track V5 - Correction Planning. Create detailed correction plan for identified gaps.
skills_required:
  - correction-planning
  - prioritization
  - tdd-methodology
  - systematic-evaluation
  - rarv-cycle
---

# /validate-v5 - Correction Planning

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- V4 (Prerequisite Verification) must be complete

If prerequisites not met:
```
V4 not complete. Run /validate-v4 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: V5 - Correction Planning
- Set `Status`: in_progress

### Step 2: Prioritize Corrections

Score each correction:

| Factor | Weight |
|--------|--------|
| User Impact | 40% |
| Technical Risk | 30% |
| Effort Required | 20% |
| Dependencies | 10% |

Create priority ranking:
Use **Display Template** from `council-validation.md` to show: Correction Priority

### Step 3: Create Correction Plan

For each correction, document:

Use **Display Template** from `council-validation.md` to show: Correction: [Name]

### Step 4: Phase Completion Criteria

- [ ] All corrections prioritized
- [ ] Correction plan documented
- [ ] Testing requirements identified
- [ ] Ready for correction track

### Step 5: Complete Phase

Use **Display Template** from `council-validation.md` to show: V5: Correction Planning - Complete

---
