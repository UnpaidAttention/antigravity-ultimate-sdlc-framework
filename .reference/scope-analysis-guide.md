# Scope Analysis Guide

**Purpose**: Reference documentation for run sizing heuristics used by the `/dev-scope-analysis` workflow. Planning always executes as a single pass.

---

## Overview

Development scope analysis divides large projects into manageable runs to prevent:
- AIOU truncation (completing only a portion of assigned work)
- Context overload (losing track of remaining implementation work)
- Quality degradation (rushing to finish too much at once)

The goal is to create run sizes that are:
- **Completable**: Can be finished with full attention to quality
- **Trackable**: Progress is clearly visible in run tracker
- **Verifiable**: Gates can validate completeness per run

---

## Development Scope Analysis

### When to Run

Execute `/dev-scope-analysis` after:
1. Planning Council complete
2. planning-handoff.md validated
3. Before `/dev-start` begins

### Input

- `planning-handoff.md` with all AIOU specifications
- AIOU sizes (XS, S, M, L)
- Wave assignments per AIOU

### Output

- `council-state/development/run-tracker.md`
- Run assignments with AIOU groupings
- Effort distribution across runs

---

### Development Effort Calculation

#### AIOU Size to Effort Units

| Size | Description | LOC Range | Effort Units |
|------|-------------|-----------|--------------|
| XS | Trivial change | <50 LOC | 1 unit |
| S | Small task | 50-150 LOC | 2 units |
| M | Medium task | 150-400 LOC | 4 units |
| L | Large task | 400-800 LOC | 8 units |

> Note: LOC is a rough guide. Actual effort depends on complexity, not just size.

#### Calculating Total Effort

```
Total Effort = (XS_count × 1) + (S_count × 2) + (M_count × 4) + (L_count × 8)
```

Example:
- 20 XS AIOUs = 20 units
- 15 S AIOUs = 30 units
- 10 M AIOUs = 40 units
- 5 L AIOUs = 40 units
- **Total: 130 units**

---

### Development Run Sizing Heuristics

#### Effort Units Per Run

| Total Project Effort | Target Per Run | Expected Runs |
|---------------------|----------------|---------------|
| < 30 units | All in one run | 1 |
| 30-60 units | 20-25 units | 2-3 |
| 60-120 units | 25-30 units | 3-5 |
| 120-250 units | 30-40 units | 4-7 |
| 250+ units | 35-45 units | 7-10 |

#### Constraints

| Constraint | Value | Rationale |
|------------|-------|-----------|
| Minimum AIOUs per run | 3 | Avoid excessive fragmentation |
| Maximum AIOUs per run | 15 | Prevent tracking overload and context dilution |
| Minimum effort per run | 10 units | Meaningful progress per run |
| Maximum effort per run | 45 units | Prevent quality degradation |
| Maximum L-sized AIOUs per run | 2 | Large items need deep focus |

---

### Context Checkpoint Recommendations for Large Runs

Runs with >10 AIOUs risk context degradation — the agent loses track of earlier decisions and patterns as the session accumulates content. The scope analysis should flag large runs and recommend mandatory context checkpoints.

**When to flag**: If any run has >10 AIOUs OR >35 effort units, add a checkpoint note to that run's section in run-tracker.md:

```
**Context Checkpoints**: Mandatory at Gate I4 and after every 5 Wave 5 AIOUs.
Agent must: save state to WORKING-MEMORY.md → end session → start fresh session → reload from state files.
```

**Checkpoint mechanics** (executed by the agent during the run):
1. Write all completed work, key decisions, and established patterns to WORKING-MEMORY.md
2. Note exact position: current wave, current AIOU, next action
3. End session (clear context)
4. Start new session, read WORKING-MEMORY.md and run-tracker.md to resume
5. Continue from the documented position

**The run tracker records checkpoint events**: Add a `Checkpoints` row to each run's section tracking when context checkpoints were performed.

**This is already how inter-run boundaries work** — state persists in files, not conversation history. Context checkpoints extend this pattern to intra-run boundaries for large runs.

---

### Development Grouping Principles

#### Primary Rule: Feature Cohesion

**Keep all AIOUs for a feature in the same run.**

Correct:
```
Run 1: FEAT-001 (all 5 AIOUs) + FEAT-002 (all 3 AIOUs)
Run 2: FEAT-003 (all 4 AIOUs) + FEAT-004 (all 6 AIOUs)
```

Incorrect:
```
Run 1: FEAT-001 (AIOUs 1-3)
Run 2: FEAT-001 (AIOUs 4-5) + FEAT-002 (AIOUs 1-2)
```

Splitting a feature's AIOUs across runs:
- Breaks wave dependencies within the feature
- Complicates testing (can't test partial feature)
- Creates integration issues

#### Secondary Principles

1. **Layer Completeness**
   - Each run should produce working, testable code
   - Include full wave 0-6 progression for included features
   - End each run with runnable, verifiable functionality

2. **Dependency Order**
   - Foundation features (auth, core utils) in earlier runs
   - Dependent features in later runs
   - Don't schedule Feature B before Feature A if B depends on A

3. **L-Size Distribution**
   - Spread L-sized AIOUs across runs
   - Maximum 3 L-sized AIOUs per run
   - Balance with smaller AIOUs for progress visibility

4. **Testing Feasibility**
   - Each run should be independently testable
   - Group features that can be tested together
   - Avoid orphan features that can't be tested without later runs

---

## Scope Analysis Workflow Steps

```
1. READ planning-handoff.md
2. EXTRACT all AIOUs with sizes and wave assignments
3. CALCULATE total effort units
4. DETERMINE target effort per run from heuristics
5. GROUP AIOUs by feature (keep features together)
6. ORDER by dependency (foundation first)
7. DISTRIBUTE L-sized AIOUs across runs
8. BALANCE effort across runs (no run >1.5x another)
9. CREATE run-tracker.md from template
10. PRESENT summary for user confirmation
```

---

## Edge Cases

### Too Few Features/AIOUs

If total features < 5 or total effort < 30 units:
- Create single run
- Still use run tracker for verification
- Benefits: consistent process, clear completion criteria

### Too Many Features/AIOUs

If calculated runs > 10:
- Reassess project scope
- Consider phased delivery (MVP + enhancements)
- May indicate project should be split into multiple projects

### Uneven Distribution

If one run would be >2x the size of another:
- Rebalance by moving features/AIOUs
- Accept slight domain mixing over severe imbalance
- Document reasoning for non-ideal grouping

### Circular Dependencies

If Feature A needs B needs C needs A:
- All three must be in same run
- If this creates oversized run, break the cycle in architecture
- Document the constraint in run tracker

---

## Frontend UI Development Awareness

For projects with `project_type` web-app or mobile-app:

**UI Design Phases are separate from run effort budgets.** The scope analysis does NOT include UI design research and planning in per-run effort calculations. These phases execute once globally, between the first Gate I4 pass and the first Wave 5.

**Run sequencing with UI phases:**
```
Run 1: W0→W4 → Gate I4 → [UI-R → UI-P] → W5 → UI-V → W6 → Gate I8
Run 2: W0→W4 → Gate I4 → (UI phases already done) → W5 → UI-V → W6 → Gate I8
```

**No change to feature cohesion rules.** Features still stay together in runs. The UI design phases create project-wide design artifacts (design system, navigation architecture, interactive element inventory) that ALL runs' Wave 5 work references.

**Run tracker additions for frontend projects:**
- Include UI Design Phases tracking section
- Include UI-V column in wave progress tables
- Include per-run UI-V verification status

---

## Re-Analysis Protocol

### When to Re-Analyze

Request re-analysis if during execution:
- A run is taking significantly longer than expected
- Quality is degrading due to run size
- New features/AIOUs are discovered
- Dependencies change significantly

### Re-Analysis Steps

1. Complete current run (don't abandon mid-run)
2. Request `/dev-scope-reanalysis`
3. Analyze remaining (incomplete) runs only
4. Subdivide or reorganize as needed
5. Update run tracker with new assignments
6. Continue with next run

### What NOT to Do

- Do not re-analyze to reduce scope (that's truncation)
- Do not re-analyze mid-run (complete or explicitly pause)
- Do not change completed runs (history is locked)
