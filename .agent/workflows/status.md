---
description: Display current project and council status across the unified framework.
skills_required:
  - status-reporting
  - progress-tracking
  - metrics-collection
  - systematic-evaluation
  - rarv-cycle
---

# /status - Show Status

---

## Lens / Skills / Model
**Lens**: none (read-only utility) | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per the active council rules file

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Purpose

Display the current state of the project across all four councils.

---

## Workflow

### Step 1: Check Initialization

Check if `project-context.md` exists:
- **If not exists**:
  - Check if `project-manifest.md` exists:
    - **If manifest exists**: Display "No active cycle. Run `/new-cycle` to start a new development cycle."
    - **If neither exists**: Display "Project not initialized. Run `/init` to start a new project, or `/adopt` to onboard an existing codebase."
- **If exists**: Continue to Step 2

### Step 2: Load State

Read these files:
- `project-context.md` - Main state (includes Cycle Information section)
- `project-manifest.md` - Project identity and cycle history (if exists)
- `progress.md` - Session history
- Council-specific state (based on active council):
  - Planning: `council-state/planning/current-state.md`
  - Development: `council-state/development/current-state.md`
  - Audit: `council-state/audit/current-state.md`
  - Validation: `council-state/validation/current-state.md`

### Step 3: Display Status

Display using the format below.

---

## Status Display Format

Use **Display Template** from `the active council rules file` to show: Project Status
Planning → Development → Audit → Validation → CLOSE CYCLE
   [X]         [ ]         [ ]       [ ]
```

Note: For Patch/Maintenance cycles, Audit is skipped:
```
Planning → Development → Validation → CLOSE CYCLE
   [X]         [ ]          [ ]
Use **Display Template** to show: [Active Council Name] Details

---

## Council-Specific Details

### If Planning Council Active:

Show:
- Phase checklist (1 through 8)
- Current phase details
- Features defined count
- ADRs written count
- AIOUs created count

### If Development Council Active:

Show:
- Wave checklist (0 through 6)
- Current wave AIOUs
- AIOUs completed vs total
- Build status
- Test status

### If Audit Council Active:

Show:
- Track status (Testing, Audit, Enhancement)
- Current phase within track
- Defect counts by severity
- Quality score if available

### If Validation Council Active:

Show:
- Track status (all 5 tracks)
- Corrections pending/completed
- Verification status
- Release readiness percentage

---

## If No Active Council

If project is initialized but no council is active:

Use **Display Template** from `the active council rules file` to show: Project Status

## If No Active Cycle

If `project-manifest.md` exists but `project-context.md` does not (between cycles):

Use **Display Template** from `the active council rules file` to show: Project Status

---

## Notes

- Always read fresh state from files
- Show blockers prominently if any exist
- Include relevant next command to run
