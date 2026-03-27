# Track Workflow Protocol

Shared protocol for all track execution workflows (Audit T/A tracks, Validation V/C/P/E/S tracks). Individual track workflows reference this for common procedures.

## Track Step Execution Pattern

Every track step workflow follows this structure:

### 1. Prerequisites Check
- Read `project-context.md` → verify correct council and track position
- Read `council-state/{council}/current-state.md` → verify previous step complete
- Read `council-state/{council}/WORKING-MEMORY.md` → check for incomplete work

### 2. Load Context
- Read relevant handoff documents from previous councils
- Read specs, defect logs, or correction logs as needed for current track
- Load skills from workflow `skills_required` frontmatter

### 3. Execute Track-Specific Analysis
(This is the UNIQUE content per track step — the actual work)

### 4. Document Results
- Write findings to track-specific artifacts
- Update `council-state/{council}/WORKING-MEMORY.md`
- Update `council-state/{council}/current-state.md`

### 5. Transition
- Announce next workflow
- If approaching a gate: prepare gate evidence

## State Updates Per Track Step

| Event | File | Content |
|-------|------|---------|
| Step started | WORKING-MEMORY.md | Add to "In Progress" |
| Step completed | WORKING-MEMORY.md | Move to "Completed This Session" |
| Step completed | current-state.md | Mark step complete with timestamp |
| Step completed | project-context.md | Update current position |
| Track completed | progress.md | Append track summary |

## Track Ordering

### Audit Council (Sequential, No Parallelism)
```
T1 (Inventory) → T2 (Functional) → T3 (GUI) → Gate T3
→ T4 (Integration) → T5 (Performance & Security)
→ A1 (Purpose) → A2 (Completeness) → Gate A2
→ A3 (Quality) → Gate A3
```

### Validation Council (Sequential, Enhancement can parallel Production after C4)
```
V1 (Intent) → V2 (Gap Analysis) → V3 (Completeness) → V4 (Prerequisites) → V5 (Correction Plan) → Gate V5
→ C1 (Targeted) → C2 (Edge Cases) → C3 (Verification) → C4 (Regression) → Gate C4
→ P1 (Operational) → P2 (Failure Mode) → P3 (Performance) → P4 (Security) → Gate P4
→ E1 (Feature Richness) → E2 (Innovation) → E3 (Implementation) → E4 (UX Polish) → Gate E4
→ S1 (Documentation) → S2 (Release Ready) → Gate S2
```

## Session Boundary Rules

- Validation Council: checkpoint artifacts at track boundaries (V5, C4, P4, E4)
- Each checkpoint enables fresh-context resume for next track
- Never start a new track in the same session as finishing the previous track's gate (context rebuild needed)
