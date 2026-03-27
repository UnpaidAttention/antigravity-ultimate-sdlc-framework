---
description: Verify FINAL Gate S2 criteria. Software must pass all criteria to be release ready.
skills_required:
  - gate-verification
  - release-certification
  - completeness-matrix
  - handoff-protocols
  - rarv-cycle
---

# /validate-gate-s2 - FINAL Gate Verification

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- S2 (Release Readiness) must be complete

If prerequisites not met:
```
S2 not complete. Run /validate-s2 first.
```

---

## Workflow

### Step 1: Final Gate Criteria Checklist

#### Criterion 1: All Previous Gates Passed
- [ ] Gate V5 (Validation) - PASSED
- [ ] Gate C4 (Correction) - PASSED
- [ ] Gate P4 (Production) - PASSED
- [ ] Gate E4 (Enhancement) - PASSED

#### Criterion 2: Documentation Complete
- [ ] All user documentation updated
- [ ] All technical documentation updated
- [ ] Changelog updated
- [ ] Release notes prepared

#### Criterion 3: Release Checklist Complete
- [ ] Code quality verified
- [ ] Infrastructure ready
- [ ] Monitoring configured
- [ ] Rollback procedure ready

#### Criterion 4: Validation Handoff
- [ ] validation-handoff.md generated
- [ ] All tracks documented
- [ ] Final metrics recorded

### Step 2: Gate Decision

**If ALL criteria pass:**

Use **Display Template** from `council-validation.md` to show: Gate S2: PASSED — Project Release Ready

**If ANY criterion fails:**

Use **Display Template** from `council-validation.md` to show: Gate S2: FAILED

---
