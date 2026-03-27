---
description: Revert to a previous phase checkpoint
skills_required:
  - rollback-procedures
  - checkpoint-management
  - documentation-standards
  - systematic-evaluation
  - rarv-cycle
---

# Planning Rollback

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## When to Use
- Current phase has gone in wrong direction
- Major requirement change invalidates recent work
- User requests to restart from earlier phase
- Unrecoverable errors in deliverables

## Prerequisites
- `project-context.md` must exist with phase history
- `progress.md` should have checkpoint notes

## CRITICAL: Confirmation Required

**This workflow will discard work. Always confirm with user before proceeding.**

Ask: "This will rollback to Phase [X]. The following will be discarded: [list]. Continue? (yes/no)"

## Steps

1. **Identify Current State**
   - Read `project-context.md` for current phase
   - Read `progress.md` for recent work
   - List deliverables created since target rollback point

2. **Select Rollback Target**
   User specifies target phase, or choose from:
   - Previous phase (Phase N-1)
   - Last quality gate (3.5 or start)
   - Specific phase by number

3. **Document What Will Be Lost**
   Use **Display Template** from `council-planning.md` to show: Rollback Impact Assessment

4. **Get Explicit Confirmation**
   - Present impact assessment to user
   - Require explicit "yes" to proceed
   - If user declines, abort rollback

5. **Execute Rollback**

   a. **Archive current state** (safety backup):
   ```
   Create: archive/rollback-[timestamp]/
   Copy: All deliverables being discarded
   Copy: Current project-context.md
   Copy: Current progress.md
   ```

   b. **Update project-context.md**:
   - Set current phase to target
   - Clear completed phases after target
   - Reset status to "in_progress"

   c. **Update progress.md**:
   - Add rollback entry with timestamp
   - Note reason for rollback
   - Note what was archived

   d. **Remove or archive affected deliverables**:
   - Move to archive folder, don't delete

6. **Verify Rollback**
   - Confirm project-context.md shows correct phase
   - Confirm progress.md documents rollback
   - Confirm archived files are accessible

7. **Resume Work**
   - Load skills for target phase
   - Announce: "Rolled back to Phase [X]. Ready to resume."

## Output Format

Use **Display Template** from `council-planning.md` to show: Rollback Complete

## Recovery

If rollback was a mistake:
- Archived files are preserved in `archive/rollback-[timestamp]/`
- Can manually restore from archive
- Update project-context.md and progress.md accordingly
