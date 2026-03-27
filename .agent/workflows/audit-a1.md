---
description: Execute Audit Track A1 - Purpose Alignment. Critically analyze if the implemented features align with the stated product purpose.
skills_required:
  - purpose-alignment
  - critical-analysis
  - multi-lens-analysis
  - rarv-cycle
---

# /audit-a1 - Purpose Alignment

---
## Prerequisites Check

**CRITICAL**: This phase cannot begin until the Testing (T1-T5) phase group is complete.

1.  **Verify T5 Completion**: Check `council-state/audit/current-state.md`.
2.  **Look for**: `Phase T5: Performance & Security` marked as `[x] Complete`.
3.  **If not complete, STOP and display the following message:**
    ```
    PREREQUISITE FAILED: Audit phase A1 cannot begin until all Testing phases (T1-T5) are complete.
    Please complete the Testing track and try again.
    Current status: Phase T5 is not yet marked as complete.
    ```
4.  **Do not proceed with this workflow until the prerequisite is met.**

---

## Lens / Skills / Model
**Lens**: `[Quality]` + `[Security]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: A1 - Purpose Alignment
- Set `Status`: in_progress

### Step 2: Review Inputs

- `product-concept.md`
- `planning-handoff.md`
- `development-handoff.md`

### Step 3: Analyze Alignment

For each major feature:
- Does it directly support the core purpose?
- Does it align with user personas?
- Are there any unintended consequences?
- Does it add unnecessary complexity?

### Step 4: Document Findings

Create `council-state/audit/alignment-report.md`:

Use **Display Template** from `council-audit.md` to show: Purpose Alignment Report

### Step 5: Complete Phase

```
## A1: Purpose Alignment - Complete

**Next Step**: Run `/audit-a2` to continue to Completeness analysis.
```
