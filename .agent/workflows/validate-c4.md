---
description: Execute Correction Track C4 - Regression Validation. Ensure no regressions introduced by corrections.
skills_required:
  - regression-testing
  - test-execution
  - smoke-testing
  - root-cause-analysis
  - rarv-cycle
---

# /validate-c4 - Regression Validation

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- C3 (Verification Testing) must be complete

If prerequisites not met:
```
C3 not complete. Run /validate-c3 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: C4 - Regression Validation
- Set `Status`: in_progress

### Step 2: Regression Test Suite

Run full regression test suite:

1. **Full Test Suite**
   // turbo
   ```bash
   # Run all tests
   npm test  # or appropriate test command
   ```

2. **E2E Test Suite**
   // turbo
   ```bash
   # Run end-to-end tests
   npm run test:e2e  # or appropriate command
   ```

3. **Integration Tests**
   // turbo
   ```bash
   # Run integration tests
   npm run test:integration
   Display: Step 3: Regression Analysis
## C4: Regression Validation - Complete

**Test Results**:
- Full Suite: [Pass]/[Total]
- E2E Tests: [Pass]/[Total]
- Smoke Tests: [Pass]/[Total]

**Regressions Found**: [X]
**Regressions Fixed**: [Y]

**Next Step**: Run `/validate-gate-c4` to verify Gate C4 criteria
```

---
