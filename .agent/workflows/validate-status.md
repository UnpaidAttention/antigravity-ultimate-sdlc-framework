---
description: Quick status overview of current validation progress
skills_required:
  - status-reporting
  - progress-tracking
  - metrics-collection
  - systematic-evaluation
  - rarv-cycle
---

# Workflow: validate-status

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply session protocol per `council-validation.md`
---

Quick status overview of current validation progress.

## When User Says
`/validate-status` or "What's the validation status?"

## Instructions

Execute these steps:

### Step 1: Read Current State

Read these files:
- `validation-context.md` - for current phase and track
- `progress.md` - for recent activity
- `intent-map.md` - count documented intents
- `correction-log.md` - count corrections made/verified
- `enhancement-proposals.md` - count proposals

### Step 2: Calculate Progress

For each track, determine status:
- **Not started**: Haven't entered this track yet
- **In progress**: Currently in this track
- **Complete**: All phases in track finished

Count metrics:
- Features identified (from intent-map.md)
- Intents documented (completed entries in intent-map.md)
- Gaps found (from gap analysis in intent-map.md)
- Corrections made (from correction-log.md)
- Corrections verified (verified entries in correction-log.md)
- Enhancements proposed (from enhancement-proposals.md)

### Step 3: Display Status

Output this format:

Use **Display Template** from `council-validation.md` to show: Validation Status

## Notes
- Keep output concise
- Highlight any blockers if present
- If files don't exist, report "Session not initialized - run /validate-start"
