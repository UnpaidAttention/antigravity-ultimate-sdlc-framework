# Workflow Dependencies

## Purpose

Define explicit dependencies between phases, waves, and tracks to prevent out-of-order execution.

---

## Dependency Rules

### Rule 1: Phase Prerequisites

A phase cannot start until its prerequisites are complete.

### Rule 2: Gate Blocking

Gates block ALL subsequent phases until passed.

### Rule 3: Council Prerequisites

Each council requires the previous council's handoff document.

---

## Planning Council Dependencies

```
Phase 1 (Discovery)
    │
    ▼
Phase 1.5 (Deliberation)
    │
    ▼
GATE 1.5 (Feature Completeness) ──► blocks if fails
    │
    ▼
Phase 2 (Architecture)
    │
    ▼
Phase 3 (Features)
    │
    ▼
Phase 3.5 (AIOU) ──────► GATE 3.5 (blocks if fails)
    │
    ▼
Phases 4-7 (Supporting Specs: Security → Testing → Infra → Sprint)
    │
    ▼
Phase 8 (Launch Ready) ──► GATE 8 (blocks if fails)
    │
    ▼
OUTPUT: planning-handoff.md
```

### Explicit Prerequisites

| Phase | Requires | Produces |
|-------|----------|----------|
| 1 | Project start | idea-intake.md |
| 1.5 | idea-intake.md | feature-candidates.md |
| **Gate 1.5** | feature-candidates.md | Gate pass/fail |
| 2 | Gate 1.5 passed | ADRs |
| 3 | ADRs | FEAT-XXX specs |
| 3.5 | FEAT-XXX specs | AIOU specs |
| 4-7 | AIOU specs + Gate 3.5 | Security, Test, Infra, Sprint specs |
| 8 | All above | planning-handoff.md |

**Note**: Planning executes as a single pass through all phases.

---

## Development Council Dependencies

```
REQUIRES: planning-handoff.md

/dev-scope-analysis ───────────────► NEW: creates run-tracker.md
    │
    ├── IF single run: proceed to Wave 0
    └── IF multi-run: Waves 0-6 repeat per run
    │
    ▼
[PER RUN - if multi-run mode]
Wave 0 (Types)
    │
    ▼
Wave 1 (Utilities) ─────► depends on Wave 0
    │
    ▼
Wave 2 (Data Layer) ────► depends on Waves 0-1
    │
    ▼
Wave 3 (Services) ──────► depends on Waves 0-2
    │
    ▼
Wave 4 (API Layer) ─────► depends on Waves 0-3 ──► GATE I4
    │
    ▼
Wave 5 (UI Components) ─► depends on Waves 0-4
    │
    ▼
Wave 6 (Integration) ───► depends on ALL waves ──► GATE I8
    │
    └── IF more runs: return to Wave 0 for next run
    └── IF final run: OUTPUT: development-handoff.md
```

### Explicit Prerequisites

| Wave | Requires | Can Start When |
|------|----------|----------------|
| **Scope Analysis** | planning-handoff.md | Council start |
| 0 | planning-handoff.md (+ run-tracker.md) | After scope analysis |
| 1 | Wave 0 complete | Wave 0 types exist |
| 2 | Waves 0-1 complete | Utilities available |
| 3 | Waves 0-2 complete | Data layer ready |
| 4 | Waves 0-3 complete | Services ready |
| 5 | Waves 0-4 complete | API ready |
| 6 | Waves 0-5 complete | All components ready |

**Multi-Run Note**: All waves repeat per run. Each run works only on its assigned AIOUs.

---

## Audit Council Dependencies

```
REQUIRES: development-handoff.md

PHASE GROUP 1: TESTING (must complete first)
│
├─ T1 (Inventory)
│    │
│    ▼
├─ T2 (Functional Testing) ──► depends on T1
│    │
│    ▼
├─ T3 (GUI Analysis) ────────► depends on T2 ──► GATE T3
│    │
│    ▼
├─ T4 (Integration Testing) ─► depends on T3
│    │
│    ▼
└─ T5 (Performance/Security) ► depends on T4
     │
     ▼
PHASE GROUP 2: ANALYSIS (starts after T5)
│
├─ A1 (Purpose Alignment) ───► REQUIRES T5 complete
│    │
│    ▼
├─ A2 (Completeness) ────────► depends on A1 ──► GATE A2
│    │
│    ▼
└─ A3 (Quality Assessment) ──► depends on A2 ──► GATE A3
     │
     ▼
PHASE GROUP 3: ENHANCEMENT (optional, can parallel late Analysis)
│
├─ E1 (Opportunity Discovery) ► Can start after A1
├─ E2 (Creative Ideation) ────► depends on E1
└─ E3 (Proposals) ────────────► depends on E2
     │
     ▼
OUTPUT: audit-handoff.md, defect-log.md
```

### Explicit Prerequisites

| Phase | Hard Prerequisite | Can Start When |
|-------|-------------------|----------------|
| T1 | development-handoff.md | Council start |
| T2 | T1 inventory | Features catalogued |
| T3 | T2 tests | Functional tests complete |
| T4 | T3 GUI analysis | GUI analysis complete |
| T5 | T4 integration tests | Integration tests complete |
| A1 | **T5 complete** | Testing phase group done |
| A2 | A1 alignment | Purpose alignment done |
| A3 | A2 completeness | Completeness verified |
| E1 | A1 complete | (Optional phase group) |

**CRITICAL**: A1 cannot start until T5 is complete. The phase groups are NOT parallel.

---

## Validation Council Dependencies

```
REQUIRES: audit-handoff.md, defect-log.md

PHASE GROUP 1: VALIDATION
│
├─ V1 (Intent Extraction)
│    │
│    ▼
├─ V2 (Gap Analysis) ────────► depends on V1
│    │
│    ▼
├─ V3 (Completeness) ────────► depends on V2
│    │
│    ▼
├─ V4 (Prerequisites) ───────► depends on V3
│    │
│    ▼
└─ V5 (Correction Planning) ─► depends on V4 ──► GATE V5
     │
     ▼
PHASE GROUP 2: CORRECTION (starts after V5)
│
├─ C1 (Targeted Corrections) ► REQUIRES V5 complete
│    │
│    ▼
├─ C2 (Edge Cases) ──────────► depends on C1
│    │
│    ▼
├─ C3 (Verification Testing) ► depends on C2
│    │
│    ▼
└─ C4 (Regression Validation) ► depends on C3 ──► GATE C4
     │
     ▼
PHASE GROUP 3: PRODUCTION (starts after C4)
│
├─ P1 (Operational Assessment)
├─ P2 (Failure Mode Analysis)
├─ P3 (Performance Optimization)
└─ P4 (Security Hardening) ──► GATE P4
     │
     ▼
PHASE GROUP 4: ENHANCEMENT (can parallel Production)
│
├─ E1-E4
└─► GATE E4
     │
     ▼
PHASE GROUP 5: SYNTHESIS
│
├─ S1 (Documentation Update)
└─ S2 (Release Readiness) ───► GATE S2 (FINAL)
     │
     ▼
OUTPUT: validation-handoff.md
```

---

## Dependency Checking Protocol

Before starting any phase, execute this verification:

### Step 1: Identify Prerequisites
Look up current phase in tables above. Note the "Requires" column.

### Step 2: Verify Prerequisites Complete

**How to verify each type of prerequisite**:

| Prerequisite Type | Verification Method | PASS if |
|-------------------|---------------------|---------|
| Previous phase complete | Read `council-state/{council}/current-state.md` | Phase shows "Complete" |
| Gate passed | Read `council-state/{council}/current-state.md` | Gate shows "PASSED" with timestamp |
| Handoff document | Check file exists: `handoffs/{council}-handoff.md` | File exists AND has content |
| Artifact file | Check file exists at specified path | File exists AND is non-empty |
| Run tracker | Check if `council-state/{council}/run-tracker.md` exists | If multi-run: file exists; if single-run: file may not exist |

### Step 3: Handle Verification Results

```
IF all prerequisites verified:
  → Proceed with phase
  → Log "Prerequisites verified for [Phase]" in WORKING-MEMORY.md

IF ANY prerequisite NOT verified:
  → STOP
  → Log which prerequisite failed in WORKING-MEMORY.md
  → Inform user: "Cannot start [Phase]. Missing prerequisite: [X]"
  → Suggest: "Run [previous workflow] first"
```

### Prerequisite Verification Template

```markdown
## Prerequisite Check - [Target Phase]

| Prerequisite | Verification | Status |
|--------------|--------------|--------|
| [Prereq 1] | [How verified] | ✅ PASS / ❌ FAIL |
| [Prereq 2] | [How verified] | ✅ PASS / ❌ FAIL |

**Result**: All prerequisites met: YES/NO
**Action**: Proceed / Stop and complete [missing prereq]
```

---

## Quick Reference

```
PLANNING (single pass):
  1 → 1.5 → Gate 1.5 → 2 → 3 → 3.5 → Gate 3.5 → 4-7 → 8 → Gate 8

DEVELOPMENT:
  - Scope Analysis → creates run-tracker.md
  - Per run: 0 → 1 → 2 → 3 → 4 → Gate I4 → 5 → 6 → Gate I8
  - Multi-run: Repeat all waves for each run

AUDIT:
  - Phase Group 1: Testing FIRST (T1 → T2 → T3 → T4 → T5)
  - Phase Group 2: Analysis SECOND (A1 requires T5 complete)
  - Phase Group 3: Enhancement optional/parallel

VALIDATION:
  - Phase Group 1: Validation FIRST (V1 → ... → V5)
  - Phase Group 2: Correction SECOND (C1 requires V5)
  - Phase Groups 3-4: Production/Enhancement can parallel after C4
  - Phase Group 5: Synthesis LAST
```
