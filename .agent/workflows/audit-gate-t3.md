---
description: Verify Audit Gate T3 criteria. GUI analysis must be complete before proceeding.
skills_required:
  - verification-testing
  - ui-ux-analysis
  - accessibility-testing
  - usability-assessment
  - rarv-cycle
---

# /audit-gate-t3 - Gate T3 Verification

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Prerequisites

- T3 (GUI Analysis) must be complete

If prerequisites not met:
```
T3 not complete. Run /audit-t3 first.
```

---

## Workflow

### Step 1: Load Gate T3 Criteria

Load criteria from `.context/gate-criteria.md` § Audit Council Gates → Gate T3.

Verify each criterion against the authoritative checklist. Run automated checks where applicable.

### Step 1.5: Security Checklist

Complete the Security Checklist from `.context/gate-criteria.md` § Standard Terms.

### Step 2: Gate Decision

**If ALL criteria pass:**

```
## Gate T3: PASSED

GUI analysis complete.

**Next Step**: Run `/audit-t4` to continue to Integration Testing
```

**If ANY criterion fails:**

```
## Gate T3: FAILED

Issues to resolve:
- [List issues]

**Next Step**: Run `/audit-t3` to address issues, then re-run `/audit-gate-t3`
```

---
