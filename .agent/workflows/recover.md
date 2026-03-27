---
description: Recover from interrupted session. Diagnoses state, identifies incomplete work, and guides resumption.
skills_required:
  - state-diagnosis
  - conflict-resolution
  - recovery-procedures
  - session-management
  - rarv-cycle
---

# /recover - Session Recovery Workflow

---
## Lens Selection

**Agent Selection by Council** (read from project-context.md `Active Council` field):

| Active Council | Lead Agent |
|----------------|------------|
| Planning | `[Requirements]` |
| Development | `[Architecture]` + `[Quality]` |
| Audit | `[UX]` + `[Quality]` |
| Validation | `[Requirements]` + `[Quality]` |
| (unknown/missing) | `[Requirements]` (fallback) |

**If project-context.md is corrupted or unreadable**: Use `[Requirements]` lens as fallback.

---

## Purpose

Recover from an interrupted session by:
1. Diagnosing current state
2. Identifying incomplete work
3. Resolving state conflicts
4. Guiding safe resumption

---

## When to Use

- Session crashed or was forcibly terminated
- Context window overflowed mid-task
- User returns after extended break
- State files appear inconsistent
- WORKING-MEMORY.md shows in-progress tasks from previous session
- State files from a previous cycle appear to be interfering (run `/new-cycle` instead if starting fresh work)

---

## Recovery Steps

### Step 1: Gather State Information

Read all state files and compare:

Use **Display Template** from `the active council rules file` to show: State Diagnosis

### Step 2: Identify Conflicts

Check for inconsistencies:

| Check | Expected | Actual | Conflict? |
|-------|----------|--------|-----------|
| project-context.md phase matches current-state.md | Same phase | [actual] | YES/NO |
| WORKING-MEMORY.md tasks align with phase | All tasks for current phase | [actual] | YES/NO |
| progress.md last entry matches project-context.md | Same phase | [actual] | YES/NO |
| In-progress tasks in WORKING-MEMORY.md | None (clean end) or few | [actual] | YES/NO |

### Step 3: Diagnose Interruption Type

Based on state analysis:

**Type A: Clean Exit**
- No in-progress tasks
- State files consistent
- Action: Resume normally with `/status`

**Type B: Mid-Task Interruption**
- In-progress tasks in WORKING-MEMORY.md
- State files consistent
- Action: Verify task completion, then resume

**Type C: State Conflict**
- State files inconsistent
- Action: Resolve conflict, then resume

**Type D: Unknown State**
- Files missing or corrupted
- Action: Manual recovery required

### Step 4: Execute Recovery

#### For Type A (Clean Exit)

Use **Display Template** from `the active council rules file` to show: Recovery: Clean Exit Detected

#### For Type B (Mid-Task Interruption)

Use **Display Template** from `the active council rules file` to show: Recovery: Interrupted Task Detected

#### For Type C (State Conflict)

Use **Display Template** from `the active council rules file` to show: Recovery: State Conflict Detected

#### For Type D (Unknown State)

Use **Display Template** from `the active council rules file` to show: Recovery: Unknown State - Manual Recovery Required

#### For Type E (Mid-Run Recovery)

When recovering in multi-run mode (run-tracker.md exists with multiple runs):

Use **Display Template** from `the active council rules file` to show: Recovery: Mid-Run Interruption Detected

### Step 5: Update State After Recovery

After recovery action determined:

1. **Update WORKING-MEMORY.md**:
   - Clear stale in-progress tasks
   - Add recovery note to Session Learnings

2. **Update progress.md**:
   - Add recovery session entry
   - Document what was recovered

3. **Commit state**:
   ```bash
   git add project-context.md progress.md council-state/
   git commit -m "recovery: restored state after interrupted session"
   ```

### Step 6: Resume Normal Operation

Use **Display Template** from `the active council rules file` to show: Recovery Complete — resuming normal operation.

Route to the appropriate next workflow based on the recovery type and current council state.

---

## Flow Diagram

```
/recover
  │
  ├─→ Gather state from all files
  │
  ├─→ Identify conflicts/interruption type
  │
  ├─→ Type A (clean): Resume normally
  │
  ├─→ Type B (mid-task): Verify completion, resume
  │
  ├─→ Type C (conflict): Resolve, resume
  │
  ├─→ Type D (unknown): Manual recovery
  │
  └─→ Type E (mid-run): Scope to current run, resume from last AIOU
```
