# Workflow Quick Reference

Complete map of all workflows in the Antigravity Ultimate SDLC Framework.

**Core Principle:** *"Do it right, or do it twice."*

---

## How to Navigate

1. **Run `/continue`** to auto-advance through phases (pauses at gates and council transitions)
2. **Run `/status`** to see your current position and next workflow
3. **Or find your position** in the tables below and run the next workflow manually

Each workflow completion message tells you exactly which workflow to run next.

---

## The Full Journey

```
/init → /planning-start → Planning Phases → Gates → /dev-scope-analysis → /dev-start →
Development Waves → [Per-Run Waves if multi-run] → /audit-start → Audit Phases →
/validate-start → Validation Phases → RELEASE
```

### Multi-Run Mode (Development Only)

For large projects, development work is divided into runs:
- **Development**: `/dev-scope-analysis` creates `run-tracker.md` before `/dev-start`
- Waves 0-6 repeat per run (only current run's AIOUs)
- Planning always executes as a single pass

---

## Planning Council (7 Workflows + 3 Gates)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| 0 | `/planning-start` | Discovery (Phase 1) | project-planner | `/planning-phase-1-5` |
| 1 | `/planning-phase-1-5` | Deliberation | product-visionary | `/planning-gate-1-5` |
| G | `/planning-gate-1-5` | **Gate 1.5** - Feature Completeness | orchestrator | `/planning-phase-2` |
| 2 | `/planning-phase-2` | Architecture | lead-architect | `/planning-feature-deep-dive` |
| 2.5 | `/planning-feature-deep-dive` | Feature Deep-Dive | requirements-analyst | `/planning-phase-3` |
| 3 | `/planning-phase-3` | Features | requirements-analyst | `/planning-phase-3-5` |
| 4 | `/planning-phase-3-5` | AIOU Decomposition | lead-architect | `/planning-gate-3-5` |
| G | `/planning-gate-3-5` | Gate 3.5 Verification | orchestrator | `/planning-supporting-specs` |
| 5 | `/planning-supporting-specs` | Supporting Specs (4-7) | security-architect + 3 | `/planning-phase-8` |
| 9 | `/planning-phase-8` | Launch Ready | orchestrator | `/planning-gate-8` |
| G | `/planning-gate-8` | Gate 8 Verification | orchestrator | `/dev-scope-analysis` |

> ⚡ **Gate 1.5** requires anti-truncation declaration before proceeding

---

## Development Council (7 Waves + 2 Gates)

### Scope Analysis (execute once)

| # | Workflow | Purpose | Agent | Next |
|---|----------|---------|-------|------|
| S | `/dev-scope-analysis` | Analyze AIOU scope, create run tracker | orchestrator | `/dev-start` |

### Per-Run Waves (repeat for each run in multi-run mode)

| # | Workflow | Wave Name | Agent | Next |
|---|----------|-----------|-------|------|
| 0 | `/dev-start` | Types & Interfaces | backend-specialist | `/dev-wave-1` |
| 1 | `/dev-wave-1` | Utilities & Helpers | backend-specialist | `/dev-wave-2` |
| 2 | `/dev-wave-2` | Data Layer | database-architect | `/dev-wave-3` |
| 3 | `/dev-wave-3` | Services | backend-specialist | `/dev-wave-4` |
| 4 | `/dev-wave-4` | API Layer | backend-specialist | `/dev-gate-i4` |
| G | `/dev-gate-i4` | Gate I4 Verification | orchestrator | `/dev-wave5-start` |
| 5 | `/dev-wave5-start` | UI Components | frontend-specialist | `/dev-wave-6` |
| 6 | `/dev-wave-6` | Integration | integrator | `/dev-gate-i8` |
| G | `/dev-gate-i8` | Gate I8 Verification | orchestrator | `/audit-start` or next run |

---

## Audit Council (3 Tracks, 11 Phases + 3 Gates)

### Testing Track (T1-T5)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| T1 | `/audit-start` | Inventory | gui-analyst | `/audit-t2` |
| T2 | `/audit-t2` | Functional Testing | functional-tester | `/audit-t3` |
| T3 | `/audit-t3` | GUI Analysis | gui-analyst | `/audit-gate-t3` |
| G | `/audit-gate-t3` | Gate T3 Verification | orchestrator | `/audit-t4` |
| T4 | `/audit-t4` | Integration Testing | integration-tester | `/audit-t5` |
| T5 | `/audit-t5` | Performance & Security | security-tester | `/audit-a1` |

### Audit Track (A1-A3)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| A1 | `/audit-a1` | Purpose Alignment | intent-analyst | `/audit-a2` |
| A2 | `/audit-a2` | Completeness | completeness-auditor | `/audit-gate-a2` |
| G | `/audit-gate-a2` | Gate A2 Verification | orchestrator | `/audit-a3` |
| A3 | `/audit-a3` | Quality Assessment | completeness-auditor | `/audit-gate-a3` |
| G | `/audit-gate-a3` | Gate A3 Verification | orchestrator | `/audit-e1` |

### Enhancement Track (E1-E3)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| E1 | `/audit-e1` | Opportunity Discovery | gap-detective | `/audit-e2` |
| E2 | `/audit-e2` | Creative Ideation | innovation-catalyst | `/audit-e3` |
| E3 | `/audit-e3` | Enhancement Proposals | experience-designer | `/validate-start` |

---

## Validation Council (5 Tracks, 19 Phases + 5 Gates)

### Validation Track (V1-V5)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| V1 | `/validate-start` | Intent Extraction | intent-analyst | `/validate-v2` |
| V2 | `/validate-v2` | Gap Analysis | gap-detective | `/validate-v3` |
| V3 | `/validate-v3` | Completeness Assessment | completeness-auditor | `/validate-v4` |
| V4 | `/validate-v4` | Prerequisite Verification | completeness-auditor | `/validate-v5` |
| V5 | `/validate-v5` | Correction Planning | correction-engineer | `/validate-gate-v5` |
| G | `/validate-gate-v5` | Gate V5 Verification | orchestrator | `/validate-c1` |

### Correction Track (C1-C4)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| C1 | `/validate-c1` | Targeted Corrections | correction-engineer | `/validate-c2` |
| C2 | `/validate-c2` | Edge Cases | correction-engineer | `/validate-c3` |
| C3 | `/validate-c3` | Verification Testing | functional-tester | `/validate-c4` |
| C4 | `/validate-c4` | Regression Validation | integration-tester | `/validate-gate-c4` |
| G | `/validate-gate-c4` | Gate C4 Verification | orchestrator | `/validate-p1` |

### Production Track (P1-P4)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| P1 | `/validate-p1` | Operational Assessment | operations-analyst | `/validate-p2` |
| P2 | `/validate-p2` | Failure Mode Analysis | resilience-engineer | `/validate-p3` |
| P3 | `/validate-p3` | Performance Optimization | performance-architect | `/validate-p4` |
| P4 | `/validate-p4` | Security Hardening | security-hardener | `/validate-gate-p4` |
| G | `/validate-gate-p4` | Gate P4 Verification | orchestrator | `/validate-e1` |

### Enhancement Track (E1-E4)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| E1 | `/validate-e1` | Feature Richness | innovation-catalyst | `/validate-e2` |
| E2 | `/validate-e2` | Innovation Opportunities | creative-explorer | `/validate-e3` |
| E3 | `/validate-e3` | Enhancement Implementation | backend-specialist | `/validate-e4` |
| E4 | `/validate-e4` | UX Polish | experience-designer | `/validate-gate-e4` |
| G | `/validate-gate-e4` | Gate E4 Verification | orchestrator | `/validate-s1` |

### Synthesis Track (S1-S2)

| # | Workflow | Phase Name | Agent | Next |
|---|----------|------------|-------|------|
| S1 | `/validate-s1` | Documentation Update | documentation-writer | `/validate-s2` |
| S2 | `/validate-s2` | Release Readiness | orchestrator | `/validate-gate-s2` |
| G | `/validate-gate-s2` | **FINAL GATE** | orchestrator | **RELEASE READY** |

---

## Summary Statistics

| Council | Phases/Waves | Gates | Scope Analysis | Total Workflows |
|---------|--------------|-------|----------------|-----------------|
| Planning | 8 | 3 | 0 | 11 |
| Development | 7 | 2 | 1 | 10 |
| Audit | 11 | 3 | 0 | 14 |
| Validation | 19 | 5 | 0 | 24 |
| Utility | 2 | 0 | 0 | 2 |
| **Total** | **47** | **13** | **1** | **61** |

---

## Gate Criteria Quick Reference

| Gate | Council | Key Criteria |
|------|---------|--------------|
| **Gate 1.5** ⚡ | Planning | All features identified, anti-truncation declaration signed |
| Gate 3.5 | Planning | All features have AIOUs, wave assignments complete |
| Gate 8 | Planning | All specs complete, architecture approved |
| Gate I4 | Development | All API endpoints, tests passing, security reviewed (per run) |
| Gate I8 | Development | All AIOUs implemented, build succeeds (per run) |
| Gate T3 | Audit | All screens documented, navigation mapped |
| Gate A2 | Audit | All features verified, gap analysis complete |
| Gate A3 | Audit | Quality scorecard, defects logged |
| Gate V5 | Validation | Intents documented, correction plan created |
| Gate C4 | Validation | All corrections verified, no regressions |
| Gate P4 | Validation | Ops ready, FMEA complete, security hardened |
| Gate E4 | Validation | Enhancements implemented, UX polished |
| Gate S2 | Validation | Documentation updated, release checklist complete |

> ⚡ **Gate 1.5** is critical for preventing feature truncation

---

## Architecture Principle

```
Workflow → Agent → Skills

- Workflows specify which agent(s) to use
- Agents have skills declared in their frontmatter
- Skills are automatically loaded when agent is invoked
```

Workflows do NOT directly load skills. This ensures consistent agent/skill relationships across the framework.

---

## Multi-Run System (Development Only)

For large projects, development work is divided into manageable runs:

### Development Runs
- `/dev-scope-analysis` analyzes AIOU effort and creates run divisions
- Run tracker: `council-state/development/run-tracker.md`
- All waves (0-6) execute per run (only that run's AIOUs)
- Planning always executes as a single pass (no planning runs)

### Run Tracking
Each run tracker includes:
- Feature/AIOU assignments per run
- Phase/wave completion matrix
- Gate status per run
- Completion verification checklist

### Integrity Rules (P0)
The framework enforces nine prohibition rules:
- **PRH-001**: No unauthorized feature truncation
- **PRH-002**: No test manipulation
- **PRH-003**: No service/component disabling
- **PRH-004**: No false attribution
- **PRH-005**: No premature completion claims
- **PRH-006**: No scope reduction without authorization
- **PRH-007**: No unilateral scope decisions
- **PRH-008**: No feature simplification (all inventoried components must be implemented)
- **PRH-009**: No connectivity omission (all documented interactions must be implemented)

---

## Utility Workflows

Standalone on-demand workflows. These do not change Active Council and are not part of the sequential pipeline.

| Workflow | Purpose | Pre-requisite |
|----------|---------|---------------|
| `/thoroughness-audit` | Audit features against 8 thoroughness criteria, generate gap report | scope-lock.md + FEAT specs |
| `/thoroughness-remediate` | Remediate gaps from audit — create DIVE files, update specs, generate code AIOUs | Audit report must exist |
