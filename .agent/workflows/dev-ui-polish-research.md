---
description: Phase 3 of UI Polish — research distinctive design alternatives for each slop finding category using design skills and search tools.
skills_required:
  - frontend-design
  - ui-ux-pro-max
  - component-patterns
  - documentation-standards
  - rarv-cycle
---

# /dev-ui-polish-research - Phase 3: Research Design Alternatives

---

## Lens / Skills / Model
**Lens**: `[UX]` + `[Quality]` | **Model**: Gemini 3 Pro
> Apply RARV cycle, session protocol per `council-development.md`

## Prerequisites

- `council-state/development/ui-slop-report.md` must exist (Phase 2 complete)
- `design-system.md` exists (even if informal)

If prerequisite not met:
```
Slop report not found. Run /dev-ui-polish-report first.
Phase 3 requires the structured report from Phase 2.
```

---

## Instructions

For each finding category in the slop report, research replacements that:
1. Match the project's purpose and audience
2. Are distinctive (could NOT be confused with generic AI output)
3. Are cohesive with each other (form a consistent design language)
4. Are technically feasible (available Google Fonts, compatible with the framework)

### Step 1: Understand Project Identity

Read `project-context.md`, `design-system.md`, and any product concept docs. Answer:
- What does this product do?
- Who is the target audience?
- What emotion should it evoke?
- What existing brand identity exists (if any)?

### Step 2: Typography Alternatives

Use `ui-ux-pro-max` search tool and `frontend-design` skill typography system.

Research distinctive font pairings (minimum: display + body + mono):
- Display font: Must have character; avoid top-10 most-used Google Fonts
- Body font: Must be highly readable; can be more neutral but not Inter/Roboto/Arial
- Mono font: For code blocks / technical content if applicable
- Document: font name, weight range, Google Fonts availability, character set support
- Provide at least 2-3 pairing options ranked by fit

### Step 3: Color Alternatives

Use `frontend-design` skill color system.

Colors must be derived from the PRODUCT's meaning, not decoration:
- Primary: derived from what the product does and who uses it
- Secondary: complements primary, serves a specific UI purpose
- Accent: for highlights, notifications, interactive elements
- Neutral scale: for backgrounds, text, borders
- Semantic colors: success, warning, error, info (these can be standard)
- Document: hex values, HSL values, contrast ratios against backgrounds
- Provide at least 2 palette options ranked by fit

### Step 4: Layout Alternatives

Reference `ui-design-research.md` if it exists, or research per `/dev-ui-research` methodology.

For each flagged page layout:
- Research alternatives justified by the page's content purpose
- Each page should have a layout driven by its content hierarchy, not a generic template
- Consider: information density, user task flow, visual rhythm, content types
- Provide specific structural alternatives (not just "make it different")

### Step 5: Component Style Alternatives

For each flagged component pattern:
- Research replacements that create intentional visual contrast
- Consider: border radius strategy (mix sharp + rounded), elevation system, color application
- Ensure alternatives work together as a cohesive system
- Reference existing component libraries for inspiration but adapt to project identity

### Step 6: Copy Alternatives

For each flagged text pattern:
- Draft replacement copy that is concrete and specific to the product
- Replace buzzwords with measurable value propositions
- Replace generic CTAs with action-specific language
- Ensure tone matches project identity

---

## Output

Save research results to `council-state/development/ui-polish-alternatives.md`:

```markdown
# Design Alternatives Research

## Research Date: [date]
## Project Identity Summary
[Product purpose, audience, emotion, brand identity]

## Typography Alternatives

### Option A: [Display Font] + [Body Font] + [Mono Font]
- Display: [font name] — [weights], [why it fits]
- Body: [font name] — [weights], [why it fits]
- Mono: [font name] — [why it fits]
- Google Fonts: [all available? links]
- Fit score: [HIGH/MEDIUM]

### Option B: ...

## Color Alternatives

### Palette A: [Name/Theme]
- Primary: [hex] [hsl] — [derived from what?]
- Secondary: [hex] [hsl] — [purpose]
- Accent: [hex] [hsl] — [purpose]
- Neutrals: [scale]
- Contrast check: [passes WCAG AA? AA/AAA]

### Palette B: ...

## Layout Alternatives
[Per flagged page: current → proposed, with rationale]

## Component Style Alternatives
[Per flagged pattern: current → proposed, with rationale]

## Copy Alternatives
[Per flagged text: current → proposed replacement]
```

---

## Completion Condition

- Alternatives researched for every finding category in the slop report
- Typography: at least 2 font pairing options with availability confirmed
- Colors: at least 2 palette options with contrast ratios verified
- Layout: specific structural alternatives for each flagged page
- All alternatives are cohesive (work together as a design system)
- Results saved to `council-state/development/ui-polish-alternatives.md`

---

## Next Step

```
## Phase 3 Complete: Design Alternatives Researched

**Typography options**: [N] font pairings researched
**Color options**: [N] palette options researched
**Layout/component/copy alternatives**: documented

**Results saved to**: council-state/development/ui-polish-alternatives.md

**Next step**: Run `/dev-ui-polish-plan` to create the specific remediation plan from researched alternatives.
```

---
