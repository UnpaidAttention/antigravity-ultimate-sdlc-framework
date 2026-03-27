---
description: Execute Validation Track V2 - Gap Analysis. Identify gaps between intent and implementation.
skills_required:
  - gap-analysis
  - systematic-evaluation
  - intent-analysis
  - categorization
  - rarv-cycle
---

# /validate-v2 - Gap Analysis

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- V1 (Intent Extraction) must be complete

If prerequisites not met:
```
V1 not complete. Run /validate-start first to complete Intent Extraction.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: V2 - Gap Analysis
- Set `Status`: in_progress

### Step 2: Gap Analysis Process

For each documented intent from V1:

1. **Implementation Review**
   - Locate the implementing code
   - Trace execution paths
   - Identify state changes

2. **Gap Identification**
   - Does implementation match intent?
   - Are edge cases covered?
   - Are error conditions handled?

3. **Gap Documentation**
   ```markdown
   | Gap ID | Feature | Intent | Actual Behavior | Severity |
   |--------|---------|--------|-----------------|----------|
   | GAP-001 | [Feature] | [Expected] | [Actual] | [Critical/High/Medium/Low] |
   Display: Step 3: Gap Categorization
## V2: Gap Analysis - Complete

**Gaps Identified**: [X]
**Critical Gaps**: [Y]
**High Priority Gaps**: [Z]

**Next Step**: Run `/validate-v3` to continue to Completeness Assessment
```

---
