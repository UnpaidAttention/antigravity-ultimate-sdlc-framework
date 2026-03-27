---
description: Verify Enhancement Gate E4 criteria. All enhancements must be polished before synthesis track.
skills_required:
  - gate-verification
  - ux-polish
  - completeness-matrix
  - systematic-evaluation
  - rarv-cycle
---

# /validate-gate-e4 - Gate E4 Verification

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- E4 (UX Polish) must be complete

If prerequisites not met:
```
E4 not complete. Run /validate-e4 first.
```

---

## Workflow

### Step 1: Load Gate E4 Criteria

Load criteria from `.context/gate-criteria.md` § Validation Council Gates → Gate E4.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 2: Gate Decision

**If ALL criteria pass:**

Use **Display Template** from `council-validation.md` to show: Gate E4: PASSED

**If ANY criterion fails:**

```
## Gate E4: FAILED

Issues to resolve:
- [List failed criteria with details]

**Next Step**: Address issues and re-run `/validate-gate-e4`
```

---
