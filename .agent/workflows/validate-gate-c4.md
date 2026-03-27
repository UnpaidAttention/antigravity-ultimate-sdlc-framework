---
description: Verify Correction Gate C4 criteria. All corrections must be validated before production track.
skills_required:
  - gate-verification
  - completeness-matrix
  - regression-testing
  - systematic-evaluation
  - rarv-cycle
---

# /validate-gate-c4 - Gate C4 Verification

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- C4 (Regression Validation) must be complete

If prerequisites not met:
```
C4 not complete. Run /validate-c4 first.
```

---

## Workflow

### Step 1: Load Gate C4 Criteria

Load criteria from `.context/gate-criteria.md` § Validation Council Gates → Gate C4.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 2: Gate Decision

**If ALL criteria pass:**

Use **Display Template** from `council-validation.md` to show: Gate C4: PASSED

**If ANY criterion fails:**

```
## Gate C4: FAILED

Issues to resolve:
- [List failed criteria with details]

**Next Step**: Address issues and re-run `/validate-gate-c4`
```

---
