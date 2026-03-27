---
description: "Phase 1 of UI Audit: Inventory existing UI — scan routes, components, interactive elements, and design system tokens. Produces existing inventory artifact."
skills_required:
  - frontend-design
  - ui-ux-pro-max
  - component-patterns
  - rarv-cycle
---

# /dev-ui-audit-scan - Phase 1: Inventory Existing UI

## Lens / Skills / Model
**Lens**: `[UX]` + `[Quality]` | **Model**: Claude Opus 4
> Apply RARV cycle, session protocol per `council-development.md`

## Prerequisites

- Project has existing frontend code (pages, components exist)
- Feature specs exist in `specs/features/`

If prerequisites not met:
```
Phase 1 requires existing frontend code and feature specs.
Ensure the project has pages/components and specs/features/ is populated.
```

---

## Workflow

### Step 1.1: Scan Existing Routes

1. Read the project's router configuration (React Router, Next.js pages/app directory, Vue Router, etc.)
2. Extract every declared route with its component
3. Build an **Existing Route Tree** showing what currently exists

### Step 1.2: Scan Existing Components

1. Search frontend directories for all component files
2. For each page component: identify interactive elements (buttons, forms, modals, menus, dropdowns)
3. For each interactive element: check if it has a handler (onClick, onSubmit, onChange) with actual logic (not empty functions)
4. Build an **Existing Interaction Inventory** documenting what's wired vs. what's rendered but non-functional

### Step 1.3: Scan Existing Design System

1. Check for `design-system.md` or equivalent (tailwind.config, theme file, CSS variables)
2. Extract current color palette, typography, spacing values
3. Document the existing design system (even if informal)

---

## Output Artifact

Save to `council-state/development/ui-audit-existing-inventory.md`:

```markdown
# UI Audit — Existing Inventory

## Existing Route Tree
| Route | Component | Renders Content? | Notes |
|-------|-----------|-----------------|-------|
| /path | ComponentName | Yes/No/Partial | ... |

## Existing Interaction Inventory
| Page | Element | Type | Has Handler? | Handler Has Logic? | Status |
|------|---------|------|-------------|-------------------|--------|
| /path | Button text | button/form/modal/etc | Yes/No | Yes/No/Empty | WIRED/UNWIRED/MISSING |

## Existing Design System
- **Color palette**: [extracted values]
- **Typography**: [fonts, sizes, weights]
- **Spacing**: [spacing scale]
- **Source**: [file path(s)]

## Summary
- Routes: [N] total
- Interactive elements: [N] total ([X] wired, [Y] unwired, [Z] missing handlers)
- Design system: [formal/informal/none]
```

---

## Completion Condition

- All router configurations have been scanned
- Every page component has been inventoried for interactive elements
- Each interactive element has a wired/unwired/missing status
- Design system tokens are documented
- `council-state/development/ui-audit-existing-inventory.md` exists and is complete

---

## Next Step

```
## Phase 1 Complete: Existing UI Inventoried

**Routes found**: [N]
**Interactive elements**: [N] ([X] wired, [Y] unwired)
**Design system**: [status]

Inventory saved to: council-state/development/ui-audit-existing-inventory.md

Next step: Run /dev-ui-audit-target to build the target state.
```

---
