---
description: Execute Audit Track A2 - Completeness. Gap analysis and missing functionality assessment.
skills_required:
  - completeness-matrix
  - gap-analysis
  - verification-testing
  - systematic-evaluation
  - rarv-cycle
---

# /audit-a2 - Completeness

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Opus 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Prerequisites

- A1 (Purpose Alignment) must be complete

If prerequisites not met:
```
A1 not complete. Run /audit-a1 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: A2 - Completeness
- Set `Status`: in_progress

### Step 2: Feature Completeness Matrix

| Feature | Specified | Implemented | Complete | Notes |
|---------|-----------|-------------|----------|-------|
| FEAT-001 | Yes | Yes | [%] | [Notes] |
| FEAT-002 | Yes | Partial | [%] | [Missing items] |

### Step 3: Acceptance Criteria Verification

For each feature:
- [ ] All acceptance criteria met
- [ ] Edge cases handled
- [ ] Error scenarios covered

### Step 3a: Security Requirements Verification

Read `specs/security/threat-model.md` and verify implementation:

| Threat | Planned Mitigation | Implemented? | Evidence |
|--------|-------------------|-------------|----------|
| [From STRIDE] | [From threat model] | YES/NO | [File:line or test name] |

Read AIOU security annotations (added in Planning Phase 4 Step A5) and verify:

| AIOU | Security Requirement | Implemented? | Evidence |
|------|---------------------|-------------|----------|
| AIOU-XXX | [Requirement] | YES/NO | [File:line or test name] |

**PASS criteria**: 100% of planned security mitigations implemented. 100% of AIOU security requirements implemented. Any gaps -> log as SEC-HIGH defect.

### Step 4: Gap Analysis

Document gaps:

Use **Display Template** from `council-audit.md` to show: Gap Report

### Step 5: Phase Completion Criteria

- [ ] All features verified against specs
- [ ] Acceptance criteria checked
- [ ] Gap analysis complete
- [ ] Missing functionality documented

### Step 6: Complete Phase

Use **Display Template** from `council-audit.md` to show: A2: Completeness - Complete

---
