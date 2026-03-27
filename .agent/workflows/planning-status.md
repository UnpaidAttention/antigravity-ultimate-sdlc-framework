---
description: Quick status overview of current planning progress
skills_required:
  - status-reporting
  - progress-tracking
  - metrics-collection
  - systematic-evaluation
  - rarv-cycle
---

# Workflow: planning-status

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## When User Says
`/planning-status` or "What's the planning status?"

## Instructions

Execute these steps:

### Step 1: Read Current State

Read these files:
- `project-context.md` - for current phase and project info
- `progress.md` - for session notes and blockers

If files don't exist, respond: "No planning session found. Run `/planning-start` to begin."

### Step 2: Determine Phase Progress

For each phase, determine status:
- **Complete**: Phase deliverables exist and are finished
- **In Progress**: Currently in this phase
- **Pending**: Haven't reached this phase yet

### Step 3: Check for Gates

If current phase is 3.5 or 8 (gate phases):
- Note gate requirements
- Recommend running `/planning-verify` then `/planning-gate` before proceeding

### Step 4: Display Status

Output this format:

Use **Display Template** from `council-planning.md` to show: Planning Status

### Step 5: Recommend Skills

Based on current phase, tell user which skills should be loaded:
- Look up in `.reference/skills-index.md`
- Note the agent for this phase

### Step 6: Ask User

End with: "Would you like to continue with [current work] or work on something specific?"

## Notes
- Keep output concise
- Highlight blockers prominently
- If at gate phase, emphasize verification requirements
