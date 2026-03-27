# Development Run Tracker Template

**Purpose**: Template for `council-state/development/run-tracker.md` created by `/dev-scope-analysis` workflow.

**Usage**: Copy this template and populate with project-specific data during scope analysis.

---

## Template

```markdown
# Development Run Tracker

## Summary
- **Project**: [project-name]
- **Total AIOUs**: [count]
- **Total Effort Units**: [count] (XS=1, S=2, M=4, L=8)
- **Total Runs**: [count]
- **Analysis Date**: [YYYY-MM-DD HH:MM]
- **Size Distribution**: XS: [n] | S: [n] | M: [n] | L: [n]
- **Average Effort Per Run**: [units]

## Run Overview

| Run | Feature Focus | AIOUs | Effort Units | Status |
|-----|---------------|-------|--------------|--------|
| Run 1 | [features] | [count] | [units] | ⏳ PENDING |
| Run 2 | [features] | [count] | [units] | ⏳ PENDING |
| Run 3 | [features] | [count] | [units] | ⏳ PENDING |
<!-- Add rows as needed -->

**Status Legend**: ⏳ PENDING | 🔄 IN-PROGRESS | ✅ COMPLETED

---

## Run 1: [Feature Focus]

**Status**: ⏳ PENDING
**Started Date**: —
**Completed Date**: —
**AIOUs in Run**: [count]
**Effort Units**: [count]

### Run 1 AIOU Checklist

> All AIOUs must be checked before run completion

| AIOU ID | Feature | Description | Size | Status |
|---------|---------|-------------|------|--------|
| AIOU-XXX | FEAT-XXX | [description] | S | ⏳ |
| AIOU-XXX | FEAT-XXX | [description] | M | ⏳ |
| AIOU-XXX | FEAT-XXX | [description] | L | ⏳ |
<!-- List all AIOUs assigned to this run -->

### Run 1 Wave Progress

| AIOU ID | W0 Types | W1 Utils | W2 Data | W3 Services | W4 API | W5 UI | UI-V | W6 Integration |
|---------|----------|----------|---------|-------------|--------|-------|------|----------------|
| AIOU-XXX | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ |
| AIOU-XXX | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ |
| AIOU-XXX | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ |
<!-- Add rows for each AIOU -->

**Progress Legend**: ⏳ Not Started | 🔄 In Progress | ✅ Complete | ➖ N/A | ❌ Blocked

> Note: Not all AIOUs require all waves. Mark N/A (➖) for waves that don't apply to an AIOU.

### Run 1 Gate Status

| Gate | Status | Date Passed | Evidence |
|------|--------|-------------|----------|
| Gate I4 (API Layer) | ⏳ | — | — |
| Gate I8 (Integration) | ⏳ | — | — |

### Run 1 Test Summary

| Metric | Target | Actual | Pass? |
|--------|--------|--------|-------|
| Unit Tests Passing | 100% | — | ⏳ |
| Integration Tests Passing | 100% | — | ⏳ |
| Code Coverage | ≥80% | — | ⏳ |
| Build Status | Pass | — | ⏳ |

### Run 1 Completion Verification

> All items must be checked before marking run COMPLETED

- [ ] All AIOUs in checklist show ✅
- [ ] All applicable wave columns show ✅ or ➖
- [ ] Gate I4 passed with evidence
- [ ] Gate I8 passed with evidence
- [ ] All unit tests passing
- [ ] All integration tests passing
- [ ] Code coverage ≥80%
- [ ] Build succeeds without errors
- [ ] No AIOUs skipped or truncated
- [ ] No services disabled to bypass errors
- [ ] No test configurations loosened

**Run 1 Sign-off**: _________________________ Date: _________

---

## Run 2: [Feature Focus]

**Status**: ⏳ PENDING
**Started Date**: —
**Completed Date**: —
**AIOUs in Run**: [count]
**Effort Units**: [count]

### Run 2 AIOU Checklist

| AIOU ID | Feature | Description | Size | Status |
|---------|---------|-------------|------|--------|
| AIOU-XXX | FEAT-XXX | [description] | S | ⏳ |

### Run 2 Wave Progress

| AIOU ID | W0 Types | W1 Utils | W2 Data | W3 Services | W4 API | W5 UI | UI-V | W6 Integration |
|---------|----------|----------|---------|-------------|--------|-------|------|----------------|
| AIOU-XXX | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ |

### Run 2 Gate Status

| Gate | Status | Date Passed | Evidence |
|------|--------|-------------|----------|
| Gate I4 | ⏳ | — | — |
| Gate I8 | ⏳ | — | — |

### Run 2 Test Summary

| Metric | Target | Actual | Pass? |
|--------|--------|--------|-------|
| Unit Tests Passing | 100% | — | ⏳ |
| Integration Tests Passing | 100% | — | ⏳ |
| Code Coverage | ≥80% | — | ⏳ |
| Build Status | Pass | — | ⏳ |

### Run 2 Completion Verification

- [ ] All AIOUs in checklist show ✅
- [ ] All applicable wave columns show ✅ or ➖
- [ ] Gate I4 passed with evidence
- [ ] Gate I8 passed with evidence
- [ ] All tests passing
- [ ] Code coverage ≥80%
- [ ] Build succeeds
- [ ] No AIOUs skipped
- [ ] No services disabled
- [ ] No test configs loosened

**Run 2 Sign-off**: _________________________ Date: _________

---

<!-- TEMPLATE: Copy this section for additional runs -->
<!--
## Run N: [Feature Focus]

**Status**: ⏳ PENDING
**Started Date**: —
**Completed Date**: —
**AIOUs in Run**: [count]
**Effort Units**: [count]

### Run N AIOU Checklist

| AIOU ID | Feature | Description | Size | Status |
|---------|---------|-------------|------|--------|
| AIOU-XXX | FEAT-XXX | [description] | S | ⏳ |

### Run N Wave Progress

| AIOU ID | W0 Types | W1 Utils | W2 Data | W3 Services | W4 API | W5 UI | UI-V | W6 Integration |
|---------|----------|----------|---------|-------------|--------|-------|------|----------------|
| AIOU-XXX | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ |

### Run N Gate Status

| Gate | Status | Date Passed | Evidence |
|------|--------|-------------|----------|
| Gate I4 | ⏳ | — | — |
| Gate I8 | ⏳ | — | — |

### Run N Test Summary

| Metric | Target | Actual | Pass? |
|--------|--------|--------|-------|
| Unit Tests Passing | 100% | — | ⏳ |
| Integration Tests Passing | 100% | — | ⏳ |
| Code Coverage | ≥80% | — | ⏳ |
| Build Status | Pass | — | ⏳ |

### Run N Completion Verification

- [ ] All items verified
- [ ] Gates passed
- [ ] Tests passing
- [ ] No violations

**Run N Sign-off**: _________________________ Date: _________
-->

---

## UI Design Phases (Frontend Projects Only)

> These phases execute ONCE globally, not per-run. Track completion here.

| Phase | Workflow | Status | Date Completed | Artifact |
|-------|----------|--------|---------------|----------|
| UI Research | `/dev-ui-research` | ⏳ PENDING | — | `council-state/development/ui-design-research.md` |
| UI Design Plan | `/dev-ui-design-plan` | ⏳ PENDING | — | `council-state/development/ui-design-plan.md` |
| Design System | (created by UI-P) | ⏳ PENDING | — | `design-system.md` |

### Per-Run UI Wiring Verification

| Run | UI-V Status | Date | Report |
|-----|-------------|------|--------|
| Run 1 | ⏳ PENDING | — | `council-state/development/ui-verify-run-1.md` |
| Run 2 | ⏳ PENDING | — | `council-state/development/ui-verify-run-2.md` |
<!-- Add rows per run -->

### UI Phase Prerequisites
- [ ] UI-R complete before ANY Wave 5 begins
- [ ] UI-P complete before ANY Wave 5 begins
- [ ] UI-V PASS for each run before that run's Wave 6 begins

---

## Global Integrity Check

> Complete this section after ALL runs are finished, before generating development-handoff.md

### AIOU Accounting

| Metric | Expected | Actual | Match? |
|--------|----------|--------|--------|
| Total AIOUs in planning-handoff.md | [X] | [X] | [ ] ✅ |
| Total AIOUs across all runs | [X] | [X] | [ ] ✅ |
| AIOUs fully implemented | [X] | [X] | [ ] ✅ |
| Total effort units completed | [X] | [X] | [ ] ✅ |

### Feature Completeness

| Feature | Total AIOUs | Implemented | Complete? |
|---------|-------------|-------------|-----------|
| FEAT-XXX | [n] | [n] | [ ] ✅ |
| FEAT-XXX | [n] | [n] | [ ] ✅ |
<!-- List each feature and verify all its AIOUs are implemented -->

### Code Quality Summary

| Metric | Target | Final | Pass? |
|--------|--------|-------|-------|
| Overall Test Coverage | ≥80% | — | ⏳ |
| Unit Tests Passing | 100% | — | ⏳ |
| Integration Tests Passing | 100% | — | ⏳ |
| E2E Tests Passing | 100% | — | ⏳ |
| Build Status | Pass | — | ⏳ |
| Lint Status | Pass | — | ⏳ |
| Type Check Status | Pass | — | ⏳ |

### Integrity Verification

- [ ] Every AIOU from planning-handoff.md appears in exactly one run
- [ ] No AIOU IDs are duplicated across runs
- [ ] No AIOU IDs are missing from all runs
- [ ] All runs show status ✅ COMPLETED
- [ ] All Gate I4 instances passed
- [ ] All Gate I8 instances passed
- [ ] No services were disabled to achieve passing tests
- [ ] No test configurations were loosened
- [ ] All features have all their AIOUs implemented

### Disabled/Deferred Items Review

| Item | Type | Reason | Properly Tagged? |
|------|------|--------|------------------|
| — | — | — | — |

> If any items were disabled or deferred, verify:
> - They follow the DEFERRED pattern
> - They are tracked in `specs/deferred-decisions.md`
> - They have owner and target phase assigned

### Final Sign-off

- [ ] Global integrity check complete
- [ ] All metrics match expected values
- [ ] All features fully implemented
- [ ] Ready to generate consolidated development-handoff.md

**Development Council Complete**: _________________________ Date: _________
```

---

## Template Usage Instructions

### When to Create

The `/dev-scope-analysis` workflow creates `council-state/development/run-tracker.md` using this template after:
1. Planning Council complete
2. planning-handoff.md exists and validated
3. Before `/dev-start` begins

### How to Populate

1. **Summary Section**
   - Parse AIOUs from planning-handoff.md
   - Calculate effort units per AIOU
   - Apply sizing heuristics from scope-analysis-guide.md
   - Calculate run count and distribution

2. **Run Sections**
   - Create one section per run
   - Group AIOUs by feature (keep feature's AIOUs together)
   - List all AIOUs in checklist format
   - Initialize wave progress table with ⏳

3. **Global Integrity**
   - Leave blank until all runs complete
   - Populate during final consolidation

### Maintaining the Tracker

**At Wave Start**:
- Update relevant wave column to 🔄 for AIOUs being worked on

**At Wave Complete**:
- Update wave column to ✅
- Run tests and update Test Summary
- Check off AIOU if all waves for that AIOU complete

**At Gate**:
- Complete gate criteria verification
- Update Gate Status table with date and evidence reference

**At Run Complete**:
- Complete Run Completion Verification checklist
- Verify Test Summary shows all passing
- Update run status to ✅ COMPLETED
- Add completion date and sign-off

**At Council Complete**:
- Complete Global Integrity Check
- Verify Feature Completeness table
- Generate development-handoff.md

### Wave Applicability

Not all AIOUs require all waves. Use ➖ (N/A) for waves that don't apply:

| AIOU Type | Typical Waves | N/A Waves |
|-----------|---------------|-----------|
| Type definitions | W0 only | W1-W6 |
| Utility functions | W0, W1 | W2-W6 |
| Data models | W0, W2 | W1, W3-W6 |
| Services | W0, W3 | W1, W2, W4-W6 |
| API endpoints | W0, W4 | W1-W3, W5-W6 |
| UI components | W0, W5 | W1-W4, W6 |
| Full features | W0-W6 | None |
