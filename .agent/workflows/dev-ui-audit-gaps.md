---
description: "Phase 3 of UI Audit: Gap analysis — compare existing UI inventory against target state to identify missing routes, unwired components, and CRUD gaps."
skills_required:
  - frontend-design
  - ui-ux-pro-max
  - verification-testing
  - component-patterns
  - rarv-cycle
---

# /dev-ui-audit-gaps - Phase 3: Gap Analysis

## Lens / Skills / Model
**Lens**: `[UX]` + `[Quality]` | **Model**: Claude Opus 4
> Apply RARV cycle, session protocol per `council-development.md`

## Prerequisites

- Phase 1 complete: `council-state/development/ui-audit-existing-inventory.md` exists
- Phase 2 complete: `council-state/development/ui-audit-target-state.md` exists

If prerequisites not met:
```
Phase 3 requires both the existing inventory (Phase 1) and target state (Phase 2).
Run /dev-ui-audit-scan and /dev-ui-audit-target first.
```

---

## Workflow

### Step 3.1: Compare Routes

For every route in the Target Route Tree, check against the Existing Route Tree:
- Does the route exist?
- Does the component exist?
- Does it render actual content (not an empty shell)?

### Step 3.2: Compare Interactions

For every interaction in the Target Feature Interaction Maps, check against the Existing Interaction Inventory:
- Does the trigger element exist?
- Does it have a handler with logic?
- Does the full flow work (trigger→completion)?

### Step 3.3: Compare CRUD Operations

For every cell in the Target CRUD Matrix, check if the operation is implemented:
- API call exists?
- UI for the operation exists?
- Full flow works (form/button → API → response → UI update)?

---

## Output Artifact

Save to `council-state/development/ui-audit-report.md`:

```markdown
# UI Completeness Gap Analysis

## Route Gaps
| Target Route | Exists? | Component Exists? | Renders Content? | Status |
|-------------|---------|-------------------|-----------------|--------|
| /path | Yes/No | Yes/No | Yes/No/Partial | OK/MISSING/INCOMPLETE |

## Interaction Gaps
| Feature | Interaction | Target | Current State | Gap |
|---------|------------|--------|---------------|-----|
| [Feature] | [Action] | [Expected behavior] | [What currently happens] | UNWIRED/MISSING/OK |

## CRUD Gaps
| Entity | Create | Read List | Read Detail | Update | Delete | Search | Filter | Sort |
|--------|--------|-----------|-------------|--------|--------|--------|--------|------|
| [Entity] | OK/GAP | OK/GAP | OK/GAP | OK/GAP | OK/GAP | OK/GAP | OK/GAP | OK/GAP |

## Summary
- Routes: [X] target | [Y] exist | [Z] missing | [W] incomplete
- Interactions: [X] target | [Y] fully wired | [Z] render-only | [W] missing
- CRUD operations: [X] target | [Y] complete | [Z] missing
```

---

## Completion Condition

- Every target route has been checked against existing inventory
- Every target interaction has been verified for wiring status
- Every CRUD operation has been checked for completeness
- Gap counts are accurate and documented
- `council-state/development/ui-audit-report.md` exists and is complete

---

## Next Step

```
## Phase 3 Complete: Gaps Identified

**Route gaps**: [Z] missing, [W] incomplete out of [X] target
**Interaction gaps**: [Z] unwired, [W] missing out of [X] target
**CRUD gaps**: [Z] missing out of [X] target

Gap analysis saved to: council-state/development/ui-audit-report.md

Next step: Run /dev-ui-audit-plan to create the implementation plan.
```

---
