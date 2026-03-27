---
description: Complete Planning Council and generate handoff to Development Council.
skills_required:
  - verification-testing
  - documentation-standards
  - completeness-matrix
  - handoff-protocols
  - rarv-cycle
---

# /planning-complete - Complete Planning Council

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Lens / Skills / Model
**Lens**: `[Requirements]` + `[Documentation]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## Purpose

Verify Planning Council completion, generate handoff document, and prepare for Development Council.

---

## Pre-Conditions

- Gate 8 (Launch Ready) must pass
- All required artifacts must exist

---

## Workflow

### Step 1: Verify Gate 8

Check all Gate 8 criteria:

- [ ] All phases 1-8 marked complete in `project-context.md`
- [ ] All features have FEAT-XXX specifications in `specs/features/`
- [ ] All features decomposed into AIOUs in `specs/aious/`
- [ ] Architecture decisions documented in `specs/adrs/`
- [ ] Security threat model exists
- [ ] Testing strategy documented
- [ ] Infrastructure plan exists
- [ ] Sprint assignments complete

**If any criterion fails**: Stop and report what's missing.

### Step 2: Generate Handoff Document

Create `handoffs/planning-handoff.md` with this structure:

Use **Display Template** from `council-planning.md` to show: Planning Council Handoff

### Step 3: Update State

1. Update `project-context.md`:
   - Mark Planning Council as complete
   - Add Gate 8 to "Gates Passed" table
   - Add planning-handoff.md to "Handoffs Generated" table

2. Update `progress.md`:
   - Add Planning Council completion entry

### Step 4: Report Completion

Use **Display Template** from `council-planning.md` to show: Planning Council - Complete
Use **Display Template** from `council-planning.md` to show: Planning Council Complete

---

## Rollback

If issues are found after completion:
- Edit `project-context.md` to reopen Planning Council
- Fix issues
- Run `/planning-complete` again

---

## Notes

- This is a blocking checkpoint - cannot proceed without passing
- Handoff document is the contract between Planning and Development
- All information needed for development should be in the handoff
