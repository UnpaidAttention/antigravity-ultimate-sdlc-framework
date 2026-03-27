---
description: Execute Audit Track T2 - Functional Testing. Systematic functional testing of all features.
skills_required:
  - functional-testing
  - test-case-design
  - defect-logging
  - verification-testing
  - rarv-cycle
---

# /audit-t2 - Functional Testing

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Prerequisites

- T1 (Inventory) must be complete

If prerequisites not met:
```
T1 not complete. Run /audit-start first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Active Council`: audit
- Set `Current Phase`: T2 - Functional Testing
- Set `Status`: in_progress

### Step 2: Review Test Inventory

From T1 outputs:
- Feature catalogue
- Test case inventory
- Priority matrix

### Step 3: Execute Functional Tests

For each feature:

1. **Positive Tests**
   - Happy path scenarios
   - Expected inputs produce expected outputs

2. **Negative Tests**
   - Invalid inputs
   - Error handling verification

3. **Boundary Tests**
   - Edge cases
   - Limits and constraints

4. **State Tests**
   - Different system states
   - Concurrent operations

### Step 4: Document Results

For each test case:

Use **Display Template** from `council-audit.md` to show: Test: [Test Name]

### Step 5: Log Defects

For each failure, create defect entry:
- Use `/audit-defect` to log
- Include reproduction steps
- Attach screenshots if applicable

### Step 6: Phase Completion Criteria

Before completing this phase, verify:
- [ ] All high-priority test cases executed
- [ ] All critical features tested
- [ ] Defects logged with severity
- [ ] Test results documented

### Step 7: Complete Phase

When all criteria met:

Use **Display Template** from `council-audit.md` to show: T2: Functional Testing - Complete

---
