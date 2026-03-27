---
description: Initialize Wave 5 UI development with model classification and layer ordering
skills_required:
  - react-design-patterns
  - tailwind-patterns
  - component-patterns
  - frontend-design
  - ui-ux-pro-max
  - rarv-cycle
---

# Workflow: dev-wave5-start

---

## Lens / Skills / Model
**Lens**: `[UX]` + `[Quality]` | **Model**: Gemini 3 Pro
> Apply RARV cycle, session protocol, code review protocol per `council-development.md`

### Additional Lens: `[UX]` — activated when `project_type` has frontend

**Additional Lens**: `[UX]` — activated when `project_type` has frontend

**Action Required**: Read and incorporate this agent's perspective for UX work.
---

Initialize Wave 5 (UI) development with multi-model support, ensuring all AIOUs are properly classified for optimal model routing.

## Trigger

`/dev-wave5-start` or when transitioning to Wave 5 after Gate I4 passes

## Prerequisites

- Waves 0-4 complete
- Gate I4 passed
- `planning-handoff.md` available with Wave 5 AIOUs
- **UI Design Phases complete**: `council-state/development/ui-design-research.md` AND `council-state/development/ui-design-plan.md` must exist. If not: run `/dev-ui-research` then `/dev-ui-design-plan` first.

## Instructions

### Step 1: Verify Prerequisites

1. Read `project-context.md` - confirm current wave is 4 or about to be 5
2. Verify Gate I4 passed (Waves 0-3 complete, tests passing)
3. Verify UI Design Phases complete:
   - Check `council-state/development/ui-design-research.md` exists
   - Check `council-state/development/ui-design-plan.md` exists
   - If either missing: STOP with `"UI Design Phases incomplete. Run /dev-ui-research and /dev-ui-design-plan before Wave 5."`
4. If prerequisites not met, STOP and report what's missing

### Step 1.5: Load Design Plan & Visual Identity

**This step is MANDATORY before any UI implementation begins.**

The UI Design Phases (UI-R and UI-P) have already created the design artifacts. This step loads them.

1. Read `design-system.md` — the complete design system (colors, typography, spacing, component standards)
2. Read `council-state/development/ui-design-plan.md` — page layouts, navigation architecture, interactive element inventory
3. Read `council-state/development/ui-design-research.md` — design research and visual references

4. **Verify design system against ANTI-SLOP-RULES (P0)**:
   - No banned fonts (Inter, Arial, Roboto, system-ui)
   - No purple as primary color
   - No generic hero split layouts as default
   - If violations found: fix `design-system.md` before proceeding

5. Display summary:
```
Design system loaded: [font count] fonts, [color count] colors, [spacing steps] spacing tokens
Design plan loaded: [page count] pages, [route count] routes, [element count] interactive elements
All Wave 5 AIOUs will implement against these design artifacts.
```

**If `design-system.md` does NOT exist** (edge case — UI-P should have created it):
STOP — UI Design Plan phase did not complete correctly. Run `/dev-ui-design-plan` before proceeding.

#### AI-Assisted Design Enhancement (Uses MCP tools if available)

After MCP discovery (Step 1.7), use available MCP servers to ENHANCE the existing design artifacts (not replace them). The canonical design system is `design-system.md` created by UI-P.

**If Stitch MCP is available and user approved:**

1. **Generate visual prototypes**: Use Stitch to generate reference screens based on the loaded design system — these serve as visual targets during implementation
2. **Validate design direction**: Compare Stitch output against `design-system.md` tokens — do the generated screens match the intended design?
3. **Extract supplementary references**: If Stitch produces useful visual patterns, save as reference in `council-state/development/stitch-references/` (supplementary, NOT a replacement for `design-system.md`)

**If Spline MCP is available and user approved (3D elements):**

1. **Identify 3D opportunities**: Review `ui-design-plan.md` for components that benefit from 3D elements (hero sections, product viewers, interactive backgrounds, data visualizations)
2. **Create 3D scenes**: Use Spline MCP to create, configure materials, and add animations
3. **Generate runtime code**: Export React/Next.js integration code via `@splinetool/runtime`
4. **Integrate with design system**: Ensure 3D elements use the same color palette and motion language as `design-system.md`

**If shadcn/ui MCP is available and user approved:**

1. **Discover components**: Use shadcn/ui MCP to browse available components and blocks from configured registries
2. **Plan component usage**: Map AIOU requirements to available shadcn components, cross-referencing `ui-design-plan.md` interactive element inventory
3. **Install components**: Use MCP tools to install needed components into the project
4. **Customize to design system**: Override default shadcn styles with `design-system.md` tokens

**If no MCP design tools available:**

Proceed with manual coding using the loaded UI skills (react-design-patterns, tailwind-patterns, etc.) and the design artifacts from UI-P.

---

### Step 1.7: MCP Discovery (MANDATORY)

**Execute the UI MCP Discovery Protocol** defined in `council-development.md § UI MCP Discovery Protocol`.

1. **Scan** for available UI design MCP servers in the environment
2. **Present** detection results to the user with options
3. **Record** user's MCP choices in `wave5-context.md` under `## MCP Configuration`

This step determines which AI-assisted design tools are available for the rest of Wave 5. All subsequent AIOU workflows reference the MCP configuration recorded here.

Example `wave5-context.md` MCP section:
```markdown
## MCP Configuration
- **Stitch MCP**: Available ✅ | User approved: YES
- **shadcn/ui MCP**: Available ✅ | User approved: YES
- **Spline MCP**: Not detected ❌
- **Playwright MCP**: Available ✅ | Used for: Visual QA
- **Browser Extension**: Available ✅ | Used for: Screenshots
```

---

### Step 2: Load Wave 5 AIOUs

**SCOPE**: In multi-run mode, load only current run's AIOUs.

1. Read `planning-handoff.md`
2. **If multi-run mode**: Filter AIOUs to only those assigned to current run (from run-tracker.md)
3. Extract all Wave 5 (Phase I6) AIOUs for this scope
4. Count total AIOUs for this wave/run

### Step 3: Check Classification Status

For each Wave 5 AIOU, check if UI Classification fields exist:
- **UI Model**: VISUAL | LOGIC | HYBRID
- **UI Layer**: 1-7
- **UI Dependencies**: Other Wave 5 AIOUs
- **Classification Rationale**: Explanation

**If ALL AIOUs have classification**: Proceed to Step 5
**If ANY AIOU missing classification**: Run `/dev-wave5-classify` first

### Step 4: Run Classification (If Needed)

If classification is missing:
1. Tell user: "Wave 5 AIOUs are not classified. Running classification now..."
2. Execute `/dev-wave5-classify`
3. After classification complete, continue to Step 5

### Step 5: Build Execution Order

Sort Wave 5 AIOUs by:
1. **UI Layer** (ascending: 1 → 7)
2. **UI Dependencies** (dependencies first)
3. **UI Model grouping** (optional optimization)

Create execution queue:

Use **Display Template** from `council-development.md` to show: Wave 5 Execution Order

### Step 6: Create Wave 5 Context File

Create or update `wave5-context.md`:

Use **Display Template** from `council-development.md` to show: Wave 5 (UI) Context

### Step 7: Load Wave 5 Skills

Load the Wave 5 UI skills (from `.reference/skills-index.md`):
```
Read .agent/skills/react-design-patterns/SKILL.md
Read .agent/skills/nextjs-best-practices/SKILL.md
Read .agent/skills/tailwind-patterns/SKILL.md
Read .agent/skills/frontend-design/SKILL.md
Read .agent/skills/component-patterns/SKILL.md
Read .agent/skills/state-management/SKILL.md
Read .agent/skills/ui-ux-pro-max/SKILL.md
Read .agent/skills/mobile-design/SKILL.md
```

**Lens**: `[UX]` + `[Quality]`
**Model**: Gemini 3 Pro (superior visual capabilities)

### Step 8: Check for Visual Assets

Run `/dev-visual-assets check` to identify:
- Available mockups for Wave 5 components
- Design tokens provided
- Style guide references

### Step 9: Create Git Checkpoint

```bash
git add -A && git commit -m "Pre-Wave 5: UI development starting"
git tag pre-wave-5
```

### Step 10: Announce Wave 5 Start

Output:

Use **Display Template** from `council-development.md` to show: Wave 5 (UI) Initialized

## Model Selection Rules

| UI Model | Use | Strengths |
|----------|-----|-----------|
| **VISUAL** | Gemini 3 Pro | Visual fidelity, animations, mockup-to-code, creative ideation |
| **LOGIC** | Claude Opus 4.5 | Complex state, forms, validation, error handling, agentic workflows |
| **HYBRID** | Both | Start with Gemini for visual, refine with Claude for logic |

## Notes

- Wave 5 is unique: it supports multi-model routing
- One AIOU at a time to ensure proper model switching
- Layer order is critical: lower layers must complete first
- If classification was done in Planning Council, use those assignments
- If classification was not done, `/dev-wave5-classify` handles it
- HYBRID AIOUs require two passes: visual prototype, then logic refinement
