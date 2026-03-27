---
description: Close and archive the current development cycle. Merges specs to project level, updates manifest, and prepares for next cycle.
skills_required:
  - documentation-standards
  - planning-orchestration
  - rarv-cycle
---

# /close-cycle - Close and Archive Current Cycle

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-development.md

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Purpose

Close the current development cycle by:
1. Verifying completion status (or confirming early closure)
2. Archiving all cycle state into `.cycles/`
3. Merging new specifications into project-level `specs/`
4. Extracting learnings for future cycles
5. Updating the project manifest
6. Preparing the workspace for the next cycle

---

## Workflow

### Step 1: Read Current State

Read these files:
- `project-context.md` — Current position, cycle info
- `project-manifest.md` — Project identity, cycle history
- `council-state/{active-council}/current-state.md` — Council progress

Extract:
- Cycle ID and type
- Current council and phase
- Whether all gates have passed
- Whether the cycle reached its terminal state

### Step 2: Verify Completion

**If cycle is complete** (Gate S2 passed for Full/Feature cycles, or appropriate final gate for abbreviated cycles):
- Display: "Cycle [ID] completed successfully. Proceeding to archive."
- Go to Step 3.

**If cycle is NOT complete:**
Use **Display Template** from `council-development.md` to show: Cycle Not Yet Complete

Wait for user choice. If "Close anyway", proceed to Step 3 with a note about early closure.

### Step 3: Generate Cycle Summary

Create a summary of what was accomplished in this cycle:

Use **Display Template** from `council-development.md` to show: Cycle Summary — [Cycle ID]

### Step 4: Archive Cycle State

Execute the same archive protocol as `/new-cycle` Auto-Archive:

#### 4a: Create Archive Directory

```bash
mkdir -p .cycles/{cycle-id}/council-state
mkdir -p .cycles/{cycle-id}/handoffs
mkdir -p .cycles/{cycle-id}/specs
```

#### 4b: Copy Specs Snapshot to Archive

```bash
cp -r specs/ .cycles/{cycle-id}/specs/
```

#### 4c: Move State Files to Archive

| Source (Root) | Destination (Archive) |
|---|---|
| `project-context.md` | `.cycles/{cycle-id}/cycle-context.md` |
| `progress.md` | `.cycles/{cycle-id}/progress.md` |
| `cycle-baseline.md` | `.cycles/{cycle-id}/cycle-baseline.md` |
| `council-state/planning/` | `.cycles/{cycle-id}/council-state/planning/` |
| `council-state/development/` | `.cycles/{cycle-id}/council-state/development/` |
| `council-state/audit/` | `.cycles/{cycle-id}/council-state/audit/` |
| `council-state/validation/` | `.cycles/{cycle-id}/council-state/validation/` |
| `handoffs/*` | `.cycles/{cycle-id}/handoffs/` |
| `.memory/` | `.cycles/{cycle-id}/.memory/` |
| `.metrics/` | `.cycles/{cycle-id}/.metrics/` |

**Do NOT move**: `project-manifest.md`, `product-concept.md`, `specs/`, `.agent/`, `.context/`, `.reference/`, `config.yml`, source code.

#### 4d: Save Cycle Summary

Write the cycle summary from Step 3 to `.cycles/{cycle-id}/CYCLE-SUMMARY.md`.

### Step 5: Merge Specs to Project Level

Ensure project-level `specs/` reflects all work done:

1. **Features**: All `FEAT-*.md` files should already be in `specs/features/` at root
2. **AIOUs**: All `AIOU-*.md` files should already be in `specs/aious/`
3. **ADRs**: All `ADR-*.md` files should already be in `specs/adrs/`
4. **Feature Inventory**: Update `specs/feature-inventory.md`:
   - Add any new features built in this cycle
   - Mark any features that were modified/updated
   - Note any features that were removed

If `specs/feature-inventory.md` doesn't exist, create it:

Use **Display Template** from `council-development.md` to show: Feature Inventory

### Step 6: Extract Learnings

If `.memory/semantic/patterns.md` or `.memory/semantic/anti-patterns.md` contain entries from this cycle:

1. Copy significant entries to a project-level learning file
2. Create/update `.cycles/project-learnings.md`:

Use **Display Template** from `council-development.md` to show: Project Learnings (Accumulated Across Cycles)

### Step 7: Update Project Manifest

Update `project-manifest.md`:

1. Move cycle from "Active" to "Completed" in Cycle History
2. Add completion date
3. Add cycle summary (1-2 sentences)
4. Update feature count
5. Update Known Technical Debt section if applicable
6. Clear Active Cycle field

### Step 8: Clean Up Root

After archiving, the root should be clean of cycle-specific state:

**Should exist at root**:
- `project-manifest.md` — Project identity
- `product-concept.md` — Original vision
- `specs/` — Accumulated specifications
- `.cycles/` — Archived cycles
- `.agent/`, `.context/`, `.reference/` — Framework
- `config.yml`, `GEMINI.md`, `README.md`, `ARCHITECTURE.md` — Framework docs
- Source code directories

**Should NOT exist at root** (archived to .cycles/):
- `project-context.md`
- `progress.md`
- `cycle-baseline.md`
- `council-state/` (with contents)
- `handoffs/` (with contents)
- `.memory/`
- `.metrics/`

If any state files remain due to errors, warn the user.

### Step 9: Display Completion

Use **Display Template** from `council-development.md` to show: Cycle Closed

---

## Arguments

| Argument | Effect |
|----------|--------|
| (none) | Interactive closure with verification |
| `--force` | Close without completion verification |

---

## Error Handling

### If state files already partially archived
- Check what's been moved vs what remains
- Complete the archival for remaining files
- Don't duplicate files in archive

### If .cycles/ directory creation fails
- Inform user of permission/space issues
- Suggest manual resolution

### If cycle-id can't be determined
- Fall back to timestamp-based naming: `cycle-YYYYMMDD-HHMM`
- Note in manifest that naming is approximate

---
