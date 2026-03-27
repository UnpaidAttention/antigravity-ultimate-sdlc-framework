---
description: Execute Validation Track V3 - Completeness Assessment. Build completeness matrix against requirements.
skills_required:
  - completeness-matrix
  - multi-lens-analysis
  - traceability
  - systematic-evaluation
  - rarv-cycle
---

# /validate-v3 - Completeness Assessment

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- V2 (Gap Analysis) must be complete

If prerequisites not met:
```
V2 not complete. Run /validate-v2 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: V3 - Completeness Assessment
- Set `Status`: in_progress

### Step 2: Build Completeness Matrix

Create `council-state/validation/completeness-matrix.md`:

Use **Display Template** from `council-validation.md` to show: Completeness Matrix

### Step 3: Multi-Lens Analysis

Apply multiple analysis perspectives:

1. **User Lens**: Can users accomplish their goals?
2. **Developer Lens**: Is the code maintainable?
3. **Operations Lens**: Is it deployable and monitorable?
4. **Security Lens**: Are security requirements met?
5. **Performance Lens**: Are performance targets met?

### Step 4: Phase Completion Criteria

- [ ] Completeness matrix built for all features
- [ ] Requirement traceability documented
- [ ] Multi-lens analysis complete
- [ ] Missing items identified and documented

### Step 5: Complete Phase

```
## V3: Completeness Assessment - Complete

**Features Analyzed**: [X]
**Overall Completeness**: [Y]%
**Items Needing Work**: [Z]

**Next Step**: Run `/validate-v4` to continue to Prerequisite Verification
```

---
