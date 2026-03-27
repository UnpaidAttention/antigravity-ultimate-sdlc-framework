---
description: Execute Correction Track C3 - Verification Testing. Verify all corrections work as expected.
skills_required:
  - verification-testing
  - test-execution
  - verification layer-verification
  - regression-testing
  - rarv-cycle
---

# /validate-c3 - Verification Testing

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- C2 (Edge Case Implementation) must be complete

If prerequisites not met:
```
C2 not complete. Run /validate-c2 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: C3 - Verification Testing
- Set `Status`: in_progress

### Step 2: Verification Test Plan

For each correction:

Use **Display Template** from `council-validation.md` to show: Verification: [Correction Name]

### Step 3: Execute Verification Tests

1. **Unit Tests**
   - Run all unit tests
   - Verify coverage meets requirements
   - Document any failures

2. **Integration Tests**
   - Run integration test suite
   - Verify cross-component functionality
   - Document any failures

3. **Manual Verification**
   - Test each correction manually
   - Verify before/after matches expectation
   - Document any discrepancies

### Step 4: Failure Handling

If verification fails:
1. Document failure in correction-log.md
2. Return to C1/C2 to fix
3. Re-run verification

### Step 5: Phase Completion Criteria

- [ ] All corrections verified
- [ ] Unit test suite passes
- [ ] Integration test suite passes
- [ ] Manual verification complete
- [ ] No failures outstanding

### Step 6: Complete Phase

Use **Display Template** from `council-validation.md` to show: C3: Verification Testing - Complete

---
