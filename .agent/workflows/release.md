---
description: Final release certification. Verify all gates passed and generate release documentation.
skills_required:
  - release-management
  - gate-verification
  - documentation-standards
  - completeness-matrix
  - rarv-cycle
---

# /release - Release Certification

---

## Lens / Skills / Model
**Lens**: `[Quality]` + `[Security]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per the active council rules file

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## CRITICAL RULES

1. **All gates must pass** - No exceptions
2. **All defects resolved** - No P0/P1 open
3. **Documentation complete** - All docs updated

---

## Task

Certify release readiness:

### 1. Gate Verification

```
VERIFY all gates:
- [ ] Planning Gate 3.5 (AIOU Decomposition)
- [ ] Planning Gate 8 (Launch Ready)
- [ ] Development Gate I4 (API Layer)
- [ ] Development Gate I8 (Integration)
- [ ] Validation Gate V5 (Correction Planning)
- [ ] Validation Gate C4 (Regression Validation)
- [ ] Validation Gate P4 (Security Hardening)
- [ ] Validation Gate E4 (UX Polish)
- [ ] Validation Gate S2 (Release Readiness)
```

### 2. Defect Summary

```
CHECK defect-log.md:
- [ ] No P0 (Critical) defects open
- [ ] No P1 (High) defects open
- [ ] P2/P3 documented as known issues (if any)
```

### 3. Documentation Check

```
VERIFY exists and complete:
- [ ] planning-handoff.md
- [ ] development-handoff.md
- [ ] audit-handoff.md
- [ ] defect-log.md (all resolved)
- [ ] validation-handoff.md
```

### 4. Generate Release Certificate

Use **Display Template** from `the active council rules file` to show: Release Certificate

---

## Usage

```
/release
/release v1.0.0
```
