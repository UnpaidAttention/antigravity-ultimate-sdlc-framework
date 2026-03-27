---
description: Verify Production Gate P4 criteria. Production readiness must be verified before enhancement track.
skills_required:
  - gate-verification
  - production-readiness
  - security-verification
  - performance-verification
  - rarv-cycle
---

# /validate-gate-p4 - Gate P4 Verification

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- P4 (Security Hardening) must be complete

If prerequisites not met:
```
P4 not complete. Run /validate-p4 first.
```

---

## Workflow

### Step 1: Load Gate P4 Criteria

Load criteria from `.context/gate-criteria.md` § Validation Council Gates → Gate P4.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 2: Gate Decision

**If ALL criteria pass:**

Use **Display Template** from `council-validation.md` to show: Gate P4: PASSED

**If ANY criterion fails:**

```
## Gate P4: FAILED

Issues to resolve:
- [List failed criteria with details]

**Next Step**: Address issues and re-run `/validate-gate-p4`
```

---
