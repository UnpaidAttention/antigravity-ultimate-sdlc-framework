---
description: Execute Synthesis Track S2 - Release Readiness. Final release checklist and preparation.
skills_required:
  - release-readiness
  - gate-verification
  - handoff-protocols
  - systematic-evaluation
  - rarv-cycle
---

# /validate-s2 - Release Readiness

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- S1 (Documentation Update) must be complete

If prerequisites not met:
```
S1 not complete. Run /validate-s1 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: S2 - Release Readiness
- Set `Status`: in_progress

### Step 2: Release Checklist

Complete final release checklist:

Use **Display Template** from `council-validation.md` to show: Release Readiness Checklist

### Step 3: Generate Validation Handoff

Create `handoffs/validation-handoff.md`:

Use **Display Template** from `council-validation.md` to show: Validation Handoff

### Step 4: Final Review

Conduct final review:

1. **Regression Check**
   - Run full test suite
   - Verify no new issues

2. **Smoke Test**
   - Critical paths work
   - No obvious issues

3. **Sign-off Collection**
   - Technical lead approval
   - Product owner approval

### Step 5: Phase Completion Criteria

- [ ] Release checklist complete
- [ ] Validation handoff generated
- [ ] Final regression check passed
- [ ] All sign-offs obtained

### Step 6: Complete Phase

```
## S2: Release Readiness - Complete

**Release Status**: READY
**All Gates Passed**: ✅
**Handoff Generated**: validation-handoff.md

**Next Step**: Run `/validate-gate-s2` for FINAL certification
```

---
