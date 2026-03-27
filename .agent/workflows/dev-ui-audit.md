---
description: Non-destructive audit of existing UI. Orchestrates 6 phases to identify missing routes, unwired components, incomplete interactions — then plans and builds only what's missing. Does NOT delete existing code.
skills_required:
  - frontend-design
  - ui-ux-pro-max
  - verification-testing
  - component-patterns
  - rarv-cycle
---

# /dev-ui-audit - UI Completeness Audit (Non-Destructive)

## Purpose

Audit an existing UI for completeness gaps — missing routes, unwired buttons, incomplete interactions, absent CRUD operations — without deleting or replacing any existing code. Builds only what's missing.

**Use when**: The project already has UI components but they're incomplete. Pages exist but sub-pages don't. Buttons render but do nothing. Features are partially implemented.

**Key difference from `/dev-ui-redesign`**: This workflow PRESERVES all existing UI code. It finds gaps and fills them. Redesign archives and rebuilds.

---

## Lens / Skills / Model
**Lens**: `[UX]` + `[Quality]` | **Model**: Claude Opus 4
> Apply RARV cycle, session protocol per `council-development.md`

## Phases

| # | Phase | Command | Artifact | Description |
|---|-------|---------|----------|-------------|
| 1 | Inventory Existing UI | `/dev-ui-audit-scan` | `council-state/development/ui-audit-existing-inventory.md` | Scan routes, components, design system |
| 2 | Build Target State | `/dev-ui-audit-target` | `council-state/development/ui-audit-target-state.md` | Define what SHOULD exist from specs |
| 3 | Gap Analysis | `/dev-ui-audit-gaps` | `council-state/development/ui-audit-report.md` | Compare existing vs. target |
| 4 | Implementation Plan | `/dev-ui-audit-plan` | `council-state/development/ui-audit-plan.md` | Prioritized plan for closing gaps |
| 5 | Implement Gaps | `/dev-ui-audit-fix` | Code changes, tests | Build missing routes, wire components |
| 6 | Verify Completeness | `/dev-ui-audit-verify` | `council-state/development/ui-audit-verification.md` | Full UI-V verification pass |

---

## Execution Model — ONE Phase Per Invocation

**CRITICAL: Execute exactly ONE phase, then STOP and return control to the user.**

Do NOT cascade into the next phase after completing one. When a phase finishes:
1. Display the phase's completion summary
2. Tell the user the exact command to run next
3. STOP — do not detect the next incomplete phase and run it automatically

The user controls when each phase begins by invoking this orchestrator again or running the phase command directly.

---

## Auto-Resume Detection

Check for phase artifacts in order and route to the first incomplete phase:

1. If `council-state/development/ui-audit-existing-inventory.md` does NOT exist → run `/dev-ui-audit-scan`
2. If `council-state/development/ui-audit-target-state.md` does NOT exist → run `/dev-ui-audit-target`
3. If `council-state/development/ui-audit-report.md` does NOT exist → run `/dev-ui-audit-gaps`
4. If `council-state/development/ui-audit-plan.md` does NOT exist → run `/dev-ui-audit-plan`
5. If `council-state/development/ui-audit-verification.md` does NOT exist:
   - If implementation items remain in `ui-audit-plan.md` → run `/dev-ui-audit-fix`
   - If all items complete → run `/dev-ui-audit-verify`
6. If all artifacts exist → audit complete, display summary

After determining the next phase: execute ONLY that phase, display its completion summary, then STOP.

---

## Prerequisites

- Project has existing frontend code (pages, components exist)
- Backend APIs are functional (Gate I4 passed or equivalent)
- Feature specs exist in `specs/features/` (the agent needs to know what SHOULD exist)

If prerequisites not met:
```
UI Audit requires existing frontend code and feature specs.
Ensure Gate I4 has passed and specs/features/ contains feature specifications.
```

---

## Completion Condition

- All target routes exist and render content
- All target interactions are fully wired (4 layers)
- All CRUD operations are complete for all entities
- UI-V verification passes (0 CRITICAL, 0 HIGH)
- No existing code was deleted (only new code added, existing code connected)

---

## Summary Template

```
## UI Audit Complete

**Gaps Found**: [N] routes, [N] unwired components, [N] incomplete pages
**Gaps Fixed**: [N]/[N]
**Existing Code Preserved**: All original components untouched
**New Code Added**: [N] files created, [N] files modified

Next step: Run /dev-ui-polish to audit design quality and remove AI slop.
```

---
