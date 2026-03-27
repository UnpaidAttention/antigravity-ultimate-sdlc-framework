---
description: Complete Validation Council and mark project as release-ready.
skills_required:
  - gate-verification
  - completeness-matrix
  - release-management
  - handoff-protocols
  - rarv-cycle
---

# /validate-complete - Complete Validation Council

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply session protocol per `council-validation.md`
---

## Purpose

Verify Validation Council completion, generate final handoff, and mark project as RELEASE READY.

---

## Pre-Conditions

- All five tracks must be complete
- All gates (V5, C4, P4, E4, S2) must pass
- Final release checklist must be satisfied

---

## Workflow

### Step 1: Verify All Tracks Complete

Check track completion:

**Validation Track (V1-V5)**:
- [ ] V1: Intent extraction complete
- [ ] V2: Gap analysis complete
- [ ] V3: Completeness assessment complete
- [ ] V4: Prerequisite verification complete
- [ ] V5: Correction planning complete (GATE)

**Correction Track (C1-C4)**:
- [ ] C1: Targeted corrections applied
- [ ] C2: Edge cases handled
- [ ] C3: Verification testing passed
- [ ] C4: Regression validation passed (GATE)

**Production Track (P1-P4)**:
- [ ] P1: Operational assessment complete
- [ ] P2: Failure mode analysis complete
- [ ] P3: Performance optimization complete
- [ ] P4: Security hardening complete (GATE)

**Enhancement Track (E1-E4)**:
- [ ] E1: Feature richness evaluated
- [ ] E2: Innovation opportunities assessed
- [ ] E3: Enhancements implemented
- [ ] E4: UX polish complete (GATE)

**Synthesis Track (S1-S2)**:
- [ ] S1: Documentation updated
- [ ] S2: Release readiness verified (GATE)

**If any criterion fails**: Stop and report what's missing.

### Step 2: Final Release Checklist

Verify all items:

**Code Quality**:
- [ ] Build passes
- [ ] All tests pass
- [ ] No critical or high defects open
- [ ] Code coverage meets threshold

**Documentation**:
- [ ] README is current
- [ ] API documentation complete
- [ ] User documentation complete
- [ ] Deployment guide exists

**Security**:
- [ ] Security audit passed
- [ ] No known vulnerabilities
- [ ] Secrets properly managed
- [ ] HTTPS configured

**Operations**:
- [ ] Monitoring configured
- [ ] Logging configured
- [ ] Backup strategy defined
- [ ] Rollback procedure documented

### Step 3: Generate Final Handoff

Create `handoffs/validation-handoff.md` with this structure:

Use **Display Template** from `council-validation.md` to show: Validation Council Handoff - RELEASE READY

### Step 4: Update State

1. Update `project-context.md`:
   - Mark Validation Council as complete
   - Add all gates to "Gates Passed" table
   - Add validation-handoff.md to "Handoffs Generated" table
   - Set Status: RELEASE READY

2. Update `progress.md`:
   - Add Validation Council completion entry
   - Add release ready timestamp

### Step 5: Create Release Tag

```bash
git tag -a "v1.0.0-release-ready" -m "Validation Council complete - Release Ready"
```

### Step 6: Report Completion

Use **Display Template** from `council-validation.md` to show: Validation Council - Complete
Use **Display Template** from `council-validation.md` to show: VALIDATION COUNCIL COMPLETE
Planning ──────► Development ──────► Audit ──────► Validation ──────► RELEASE
   [X]              [X]              [X]             [X]               [X]
```

### Final Statistics
- Total Phases/Waves/Tracks: [count]
- Total Gates Passed: [count]
- Time to Completion: [duration]
- Final Quality Score: X/5

### Councils Summary
| Council | Phases | Gates | Status |
|---------|--------|-------|--------|
| Planning | 8 | 2 | Complete |
| Development | 7 | 2 | Complete |
| Audit | 11 | 3 | Complete |
| Validation | 19 | 5 | Complete |

---

### What Now?

The software has passed all quality gates and is ready for release.

**To Deploy**:
Follow the deployment guide in the documentation.

**To Start New Version**:
Run `/init` in a new project directory.

---

Congratulations on completing the Antigravity Ultimate SDLC Framework!
```

---

## Notes

- This is the final checkpoint
- All previous work is preserved in handoff documents
- Git tag allows exact reproduction of release state
- Framework journey is complete

