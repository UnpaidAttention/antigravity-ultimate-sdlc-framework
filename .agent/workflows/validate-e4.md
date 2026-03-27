---
description: Execute Enhancement Track E4 - UX Polish. Final user experience polish and refinement.
skills_required:
  - ux-polish
  - accessibility-standards
  - ui-ux-analysis
  - visual-consistency
  - rarv-cycle
---

# /validate-e4 - UX Polish

## Lens / Skills / Model
**Lens**: `[UX]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- E3 (Enhancement Implementation) must be complete

If prerequisites not met:
```
E3 not complete. Run /validate-e3 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: E4 - UX Polish
- Set `Status`: in_progress

### Step 2: UX Review Checklist

Complete UX polish checklist:

Use **Display Template** from `council-validation.md` to show: UX Polish Checklist

### Step 3: Polish Implementation

For each polish item, capture before/after evidence:

Use **Display Template** from `council-validation.md` to show: Polish: [Item]

### Step 4: Final UX Walkthrough

Conduct final UX walkthrough using the browser extension to navigate all paths:

1. **Happy Path** - Main user journey smooth
2. **Error Path** - Errors handled gracefully
3. **Edge Cases** - Unusual scenarios handled
4. **Empty States** - Empty views appropriate
5. **First Use** - Onboarding clear

Use browser extension to navigate each path, capturing screenshots at each step via `browser.capture_screenshot_and_save`. Record the full walkthrough as a WebP video artifact (automatic with browser extension). If browser extension unavailable, use Playwright MCP or request user to perform the walkthrough.

### Step 5: Phase Completion Criteria

- [ ] UX checklist complete
- [ ] All polish items addressed
- [ ] Final walkthrough passed
- [ ] Screenshots updated

### Step 6: Complete Phase

```
## E4: UX Polish - Complete

**Polish Items Addressed**: [X]
**UX Score**: [Y]/10
**Accessibility Score**: [Z]/10

**Next Step**: Run `/validate-gate-e4` to verify Gate E4 criteria
```

---
