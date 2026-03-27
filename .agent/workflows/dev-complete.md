---
description: Complete Development Council and generate handoff to Audit Council.
skills_required:
  - verification-testing
  - test-patterns
  - documentation-standards
  - handoff-protocols
  - rarv-cycle
---

# /dev-complete - Complete Development Council

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Lens / Skills / Model
**Lens**: `[Architecture]` + `[Quality]` + `[Documentation]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-development.md`

## Purpose

Verify Development Council completion, generate handoff document, and prepare for Audit Council.

---

## Pre-Conditions

- Gate I8 (Integration Complete) must pass
- All AIOUs must be implemented
- All tests must pass
- Build must succeed

---

## Workflow

### Step 1: Verify Gate I8

Check all Gate I8 criteria:

- [ ] All AIOUs marked complete in `council-state/development/current-state.md`
- [ ] Build succeeds without errors
- [ ] All unit tests pass
- [ ] All integration tests pass
- [ ] Code coverage meets minimum threshold
- [ ] No critical linting errors
- [ ] Documentation is current
- [ ] Git repository is clean (all changes committed)

**If any criterion fails**: Stop and report what's missing.

### Step 2: Run Final Verification

Execute these commands:
// turbo
```bash
# Build
npm run build  # or equivalent

# Tests
npm run test

# Lint
npm run lint

# Coverage report
npm run test:coverage
```

### Step 3: Generate Handoff Document

```bash
git tag -a "development-complete" -m "Development Council complete - Gate I8 passed"
```

### Step 6: Report Completion


Use **Display Template** from `council-development.md` to show: Development Council Complete

---

## If Verification Fails

If build or tests fail:
1. Report specific failures
2. Keep Development Council active
3. Fix issues
4. Run `/dev-complete` again

---

## Notes

- This is a blocking checkpoint
- Software must be working before proceeding to Audit
- Tag allows rollback if needed
