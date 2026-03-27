---
description: Verify Audit Gate A3 criteria. Quality assessment must be complete before enhancement track.
skills_required:
  - verification-testing
  - quality-assessment
  - defect-logging
  - systematic-evaluation
  - rarv-cycle
---

# /audit-gate-a3 - Gate A3 Verification

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Prerequisites

- A3 (Quality Assessment) must be complete

If prerequisites not met:
```
A3 not complete. Run /audit-a3 first.
```

---

## Workflow

### Step 1: Load Gate A3 Criteria

Load criteria from `.context/gate-criteria.md` § Audit Council Gates → Gate A3.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 1.5: Security Checklist

Complete the Security Checklist from `.context/gate-criteria.md` § Standard Terms.

### Step 2: Gate Decision

**If ALL criteria pass:**

```
## Gate A3: PASSED

Quality assessment complete.

**Next Step**: Run `/audit-complete` to finalize the Audit Council. Enhancement activities continue in the Validation Council.
```

**If ANY criterion fails:**

```
## Gate A3: FAILED

Issues to resolve:
- [List issues]

**Next Step**: Run `/audit-a3` to address issues, then re-run `/audit-gate-a3`
```

---
