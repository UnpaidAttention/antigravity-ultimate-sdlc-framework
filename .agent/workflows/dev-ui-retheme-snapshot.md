---
description: "Phase 1 of UI Retheme: Document current theme — extract design system tokens, screenshot every major page, create git safety tag. Produces current-theme-snapshot artifact."
skills_required:
  - frontend-design
  - ui-ux-pro-max
  - component-patterns
  - rarv-cycle
---

# /dev-ui-retheme-snapshot - Phase 1: Document Current Theme

## Lens / Skills / Model
**Lens**: `[UX]` + `[Quality]` | **Model**: Gemini 3 Pro
> Apply RARV cycle, session protocol per `council-development.md`

## Prerequisites

- UI is functionally complete (all routes, interactions, CRUD operations work)
- Tests pass (baseline for regression detection)
- Git working tree is clean

If prerequisites not met:
```
Phase 1 requires a functionally complete UI with passing tests and clean git state.
Run /dev-ui-audit first if there are functional gaps.
```

---

## Workflow

### Step 1.1: Extract Current Design System

1. Read `design-system.md` if it exists
2. If no formal design system: scan the codebase and extract:
   - CSS variables (custom properties from `:root` or theme files)
   - Tailwind config values (colors, fonts, spacing, extend blocks)
   - Font families, sizes, weights, and line heights
   - Color values (primary, secondary, accent, semantic, neutrals)
   - Spacing scale
   - Border radii, shadows, transitions
   - Component patterns (button styles, card styles, input styles)
3. Document all extracted values with their source file paths

### Step 1.2: Screenshot Current State

If Playwright MCP or screenshot tool available:
- Capture every major page at desktop (1920px) and mobile (375px)
- Save to `council-state/development/retheme-before/`

If no screenshot tool available:
- Note that manual screenshots are recommended before proceeding
- List every major page URL/route for user reference

This creates the "before" reference for Phase 5 comparison.

### Step 1.3: Create Baseline Safety Tag

```bash
git add -A && git commit -m "Pre-retheme: baseline checkpoint"
git tag pre-retheme-baseline
```

This tag provides a one-command recovery path: `git checkout pre-retheme-baseline`

---

## Output Artifact

Save to `council-state/development/current-theme-snapshot.md`:

```markdown
# Current Theme Snapshot

## Design System Source
- **Source file(s)**: [file paths]
- **Framework**: [Tailwind / CSS Variables / Styled Components / etc.]

## Color Palette
| Token | Value | Usage |
|-------|-------|-------|
| --primary | #XXXXXX | Primary actions, links |
| --secondary | #XXXXXX | Secondary elements |
| ... | ... | ... |

## Typography
| Role | Font Family | Size | Weight | Line Height |
|------|-------------|------|--------|-------------|
| Display | ... | ... | ... | ... |
| Body | ... | ... | ... | ... |
| Mono | ... | ... | ... | ... |

## Spacing Scale
[Extracted spacing values]

## Borders & Shadows
| Token | Value |
|-------|-------|
| border-radius | ... |
| shadow-sm | ... |
| shadow-md | ... |

## Component Patterns
### Buttons
[Current button styles — colors, radii, padding, variants]

### Cards
[Current card styles]

### Inputs
[Current input styles]

### Navigation
[Current nav styles]

## Screenshots
- Location: council-state/development/retheme-before/
- Pages captured: [list]
- Captured at: [timestamp]

## Safety Tag
- Tag: `pre-retheme-baseline`
- Recovery: `git checkout pre-retheme-baseline`
```

---

## Completion Condition

- All design tokens and visual properties have been extracted and documented
- Screenshots captured (or manual screenshot instruction provided)
- Git tag `pre-retheme-baseline` created
- `council-state/development/current-theme-snapshot.md` exists and is complete

---

## Next Step

```
## Phase 1 Complete: Current Theme Documented

**Design system**: [formal/informal/extracted]
**Colors**: [N] tokens documented
**Fonts**: [font names]
**Screenshots**: [N] pages captured
**Safety tag**: pre-retheme-baseline

Snapshot saved to: council-state/development/current-theme-snapshot.md

Next step: Run /dev-ui-retheme-direction to research the new theme direction.
```

---
