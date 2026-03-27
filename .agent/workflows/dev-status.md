---
description: Quick status overview of development progress
skills_required:
  - status-reporting
  - progress-tracking
  - metrics-collection
  - systematic-evaluation
  - rarv-cycle
---

# Workflow: dev-status

Quick status overview of development progress.

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol, code review protocol per `council-development.md`

## When User Says
`/dev-status` or "What's the development status?"

## Instructions

Execute these steps:

### Step 1: Read Current State

Read these files:
- `project-context.md` - for current wave and AIOU statuses
- `progress.md` - for session notes and blockers
- `planning-handoff.md` - for AIOU specifications reference

If files don't exist, respond: "No development session found. Run `/dev-start` to begin."

### Step 2: Run Health Check

Run these commands:
// turbo
```bash
# Check git status
git status --short

# Run tests (if available)
npm test --passWithNoTests 2>/dev/null || echo "Tests: Check manually"
```

### Step 3: Determine Wave Progress

For each wave, determine status:
- **Complete**: All wave AIOUs implemented and verified
- **In Progress**: Currently working in this wave
- **Pending**: Haven't reached this wave yet

### Step 4: Check for Gates

If current wave is 3 or approaching I8 (gate phases):
- Note gate requirements
- Recommend running `/dev-gate-i4` or `/dev-gate-i8` before advancing

### Step 5: Display Status

Output this format:

Use **Display Template** from `council-development.md` to show: Development Status

### Step 6: Recommend Skills

Based on current wave, tell user which skills should be loaded:
- Look up in `.reference/skills-index.md`
- Note the agent for this wave
- Note the model for this wave

### Step 7: Ask User

End with: "Would you like to continue with [next AIOU] or work on something specific?"

## Notes
- Keep output concise
- Highlight blockers prominently
- If at gate wave, emphasize verification requirements
- Recommend parallel opportunities if multiple independent AIOUs exist
