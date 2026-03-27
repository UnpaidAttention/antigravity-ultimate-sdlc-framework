---
description: Verify Validation Gate V5 criteria. Correction planning must be complete before correction track.
skills_required:
  - gate-verification
  - intent-documentation
  - gap-analysis
  - systematic-evaluation
  - rarv-cycle
---

# /validate-gate-v5 - Gate V5 Verification

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- V5 (Correction Planning) must be complete

If prerequisites not met:
```
V5 not complete. Run /validate-v5 first.
```

---

## Workflow

### Step 1: Load Gate V5 Criteria

Load criteria from `.context/gate-criteria.md` § Validation Council Gates → Gate V5.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 2: Gate Decision

**If ALL criteria pass:**

Use **Display Template** from `council-validation.md` to show: Gate V5: PASSED

**If ANY criterion fails:**

```
## Gate V5: FAILED

Issues to resolve:
- [List failed criteria with details]

**Next Step**: Run `/validate-v5` to address issues, then re-run `/validate-gate-v5`
```

---
