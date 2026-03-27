---
description: Execute Correction Track C2 - Edge Case Implementation. Handle edge cases and boundary conditions.
skills_required:
  - edge-case-handling
  - tdd-methodology
  - boundary-testing
  - verification-testing
  - rarv-cycle
---

# /validate-c2 - Edge Case Implementation

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- C1 (Targeted Corrections) must be complete

If prerequisites not met:
```
C1 not complete. Run /validate-c1 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: C2 - Edge Case Implementation
- Set `Status`: in_progress

### Step 2: Edge Case Categories

Address edge cases by category:

#### Input Edge Cases
- Empty inputs
- Maximum length inputs
- Special characters
- Invalid formats
- Null/undefined values

#### State Edge Cases
- Race conditions
- Concurrent modifications
- Session expiry
- Network failures

#### Boundary Edge Cases
- List limits (0, 1, max)
- Pagination boundaries
- Date/time boundaries
- Numeric limits

#### User Edge Cases
- First-time users
- Returning users
- Multiple sessions
- Permission changes

### Step 3: Edge Case Documentation

For each edge case handled:

Use **Display Template** from `council-validation.md` to show: Edge Case: [Name]

### Step 4: Phase Completion Criteria

- [ ] All identified edge cases addressed
- [ ] Tests added for each edge case
- [ ] Documentation updated
- [ ] No regression in existing functionality

### Step 5: Complete Phase

Use **Display Template** from `council-validation.md` to show: C2: Edge Case Implementation - Complete

---
