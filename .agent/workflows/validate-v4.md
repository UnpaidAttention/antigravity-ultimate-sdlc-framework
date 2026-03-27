---
description: Execute Validation Track V4 - Prerequisite Verification. Verify all prerequisites for corrections are in place.
skills_required:
  - prerequisite-verification
  - dependency-analysis
  - blocker-resolution
  - systematic-validation
  - rarv-cycle
---

# /validate-v4 - Prerequisite Verification

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- V3 (Completeness Assessment) must be complete

If prerequisites not met:
```
V3 not complete. Run /validate-v3 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: V4 - Prerequisite Verification
- Set `Status`: in_progress

### Step 2: Identify Correction Prerequisites

For each gap/incompleteness identified:

1. **Dependency Analysis**
   - What must exist before this can be fixed?
   - What other fixes depend on this?
   - What order should corrections follow?

2. **Resource Assessment**
   - Are required APIs/services available?
   - Is test data available?
   - Are credentials/access configured?

3. **Blocker Identification**
   - What blocks this correction?
   - Can blockers be removed?
   - What's the mitigation plan?

### Step 3: Create Dependency Graph

Document correction dependencies:

Use **Display Template** from `council-validation.md` to show: Correction Dependencies

### Step 4: Phase Completion Criteria

- [ ] All correction prerequisites identified
- [ ] Dependency graph created
- [ ] Blockers documented with resolutions
- [ ] Correction order determined

### Step 5: Complete Phase

```
## V4: Prerequisite Verification - Complete

**Corrections Identified**: [X]
**Blockers Found**: [Y]
**Blockers Resolved**: [Z]

**Next Step**: Run `/validate-v5` to continue to Correction Planning
```

---
