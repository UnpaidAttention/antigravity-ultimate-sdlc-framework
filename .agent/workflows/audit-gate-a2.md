---
description: Verify Audit Gate A2 criteria. Completeness assessment must be done before quality assessment.
skills_required:
  - verification-testing
  - completeness-matrix
  - gap-analysis
  - systematic-evaluation
  - rarv-cycle
---

# /audit-gate-a2 - Gate A2 Verification

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Prerequisites

- A2 (Completeness) must be complete

If prerequisites not met:
```
A2 not complete. Run /audit-a2 first.
```

---

## Workflow

### Step 1: Load Gate A2 Criteria

Load criteria from `.context/gate-criteria.md` § Audit Council Gates → Gate A2.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 1.5: Security Checklist

Complete the Security Checklist from `.context/gate-criteria.md` § Standard Terms.

### Step 2: Gate Decision

**If ALL criteria pass:**

```
## Gate A2: PASSED

Completeness assessment complete.

**Next Step**: Run `/audit-a3` to continue to Quality Assessment
```

**If ANY criterion fails:**

```
## Gate A2: FAILED

Issues to resolve:
- [List issues]

**Next Step**: Run `/audit-a2` to address issues, then re-run `/audit-gate-a2`
```

---
