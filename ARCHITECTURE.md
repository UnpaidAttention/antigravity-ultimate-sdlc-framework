# Antigravity Ultimate SDLC Framework - Architecture

Version: 1.0.0
Architecture Version: 5.0 (AG Kit Compatible)

## Overview

The Antigravity Ultimate SDLC Framework combines four specialized councils into a single, Antigravity-compliant development orchestration system.

## Cycle System

The framework operates through iterative **cycles** (Full, Feature, Patch, Maintenance, Improvement). Each cycle has its own state; completed cycles are archived to `.cycles/`.

```
/init (once) → Cycle 1 → /close-cycle → /new-cycle → Cycle 2 → ...
```

## Council Flow (Per Cycle)

```
Planning → Development → Audit → Validation → /close-cycle
```

**Note**: Patch/Maintenance cycles skip Audit. Abbreviated planning available for non-Full cycles.

## Governance Scaling

The framework adapts governance overhead to project size via three modes:

- **Lightweight** (<8 features): Combined planning, abbreviated audit/validation. Optimized for context efficiency — minimal ceremony, maximum productive capacity.
- **Standard** (8-25 features): Full pipeline with all phases, gates, and tracks. Multi-run available in Development.
- **Enterprise** (25+ features): Full pipeline plus mandatory ADRs, mandatory multi-run, external security scans, and penetration testing.

Mode is set in `config.yml → governance_mode`. See `.context/governance-modes.md` for details.

| Handoff Document | From | To |
|------------------|------|-----|
| planning-handoff.md | Planning | Development |
| development-handoff.md | Development | Audit |
| audit-handoff.md, defect-log.md | Audit | Validation |
| validation-handoff.md | Validation | /close-cycle |

## Directory Structure (Antigravity Flat Standard)

```
workspace-root/
├── ARCHITECTURE.md             # This file
├── GEMINI.md                   # IDE entry point
├── config.yml                  # Framework configuration
├── project-manifest.md         # Persistent project identity (all cycles)
├── project-context.md          # Current cycle state
├── progress.md                 # Current cycle history
├── product-concept.md          # Original product vision (if created)
│
├── .agent/
│   ├── agents/                 # 41 specialist agents (flat)
│   │   ├── frontend-specialist.md
│   │   ├── backend-specialist.md
│   │   ├── intent-analyst.md
│   │   └── ...
│   ├── rules/                  # Tiered rule files
│   │   ├── UNIVERSAL-RULES.md          # P0: Universal rules
│   │   ├── INTEGRITY-RULES.md          # P0: Integrity rules
│   │   ├── council-planning.md
│   │   ├── council-development.md
│   │   ├── council-audit.md
│   │   └── council-validation.md
│   ├── skills/                 # 289 skills (FLAT - per Antigravity standard)
│   │   ├── clean-code/SKILL.md
│   │   ├── react-design-patterns/SKILL.md
│   │   ├── intent-extraction/SKILL.md
│   │   ├── targeted-correction/SKILL.md
│   │   └── ... (280 total)
│   └── workflows/              # ~145 workflows (FLAT - per Antigravity standard)
│       ├── status.md
│       ├── planning-start.md
│       ├── new-cycle.md            # Start new cycle
│       ├── close-cycle.md          # Archive completed cycle
│       ├── adopt.md                # Onboard existing codebase
│       ├── patch-planning.md       # Abbreviated planning (patch)
│       ├── maintenance-planning.md # Abbreviated planning (maintenance)
│       ├── improvement-planning.md # Abbreviated planning (improvement)
│       └── ... (~145 total)
│
├── .context/                   # Auto-injected context (minimize size)
├── .reference/                 # On-demand reference docs (NOT auto-injected)
│
├── council-state/              # Per-cycle council state
│   ├── planning/
│   ├── development/
│   ├── audit/
│   └── validation/
│
├── specs/                      # Specifications (persist across cycles)
│   ├── features/
│   ├── feature-inventory.md    # Accumulated feature list
│   ├── aious/
│   └── adrs/
│
└── .cycles/                    # Archived cycle state
    ├── cycle-001-initial-build/
    ├── cycle-002-feature-auth/
    └── project-learnings.md    # Cross-cycle learnings
```

**Note:** Skills and workflows use FLAT directory structure per Antigravity documentation - no nested subdirectories.

## Rule Priority

```
P0: UNIVERSAL-RULES.md          ← Always active
P1: council-{name}.md  ← When council active
P2: Agent rules        ← When agent invoked
P3: Skill rules        ← When skill loaded
```

## Councils Summary

### Planning Council (8 Phases)
| Phase | Name | Output |
|-------|------|--------|
| 1 | Discovery | idea-intake.md |
| 1.5 | Deliberation | feature-candidates.md |
| 2 | Architecture | ADRs |
| 3 | Features | FEAT-XXX specs |
| 3.5 | AIOU Decomposition | **Gate 3.5** |
| 4-7 | Security, Testing, Infra, Sprint | Plans |
| 8 | Launch Ready | **Gate 8** → planning-handoff.md |

### Development Council (7 Waves)
| Wave | Focus | Output |
|------|-------|--------|
| 0 | Types & Interfaces | Type definitions |
| 1 | Utilities | Helper functions |
| 2 | Data Layer | Models, repositories |
| 3 | Services | Business logic |
| 4 | API Layer | **Gate I4** |
| 5 | UI Components | Frontend |
| 6 | Integration | **Gate I8** → development-handoff.md |

### Audit Council (3 Sequential Tracks)
| Track | Phases | Output |
|-------|--------|--------|
| Testing | T1-T5 | Test results |
| Audit | A1-A3 | Quality assessment |
| Enhancement | E1-E3 | Proposals |

**Output:** audit-handoff.md, defect-log.md, enhancement-log.md

### Validation Council (5 Sequential Tracks)
| Track | Phases | Output |
|-------|--------|--------|
| Validation | V1-V5 | Intent map, gaps |
| Correction | C1-C4 | Fixes applied |
| Production | P1-P4 | Hardening |
| Enhancement | E1-E4 | Improvements |
| Synthesis | S1-S2 | validation-handoff.md |

## Invocation Chain

```
User: "/planning-feature FEAT-001"
    ↓
1. Load workflow: .agent/workflows/planning-feature.md
2. Load rules: UNIVERSAL-RULES.md + council-planning.md
3. Load skills: From workflow's skills_required frontmatter (max 7)
4. Load agent: As specified in workflow's "Agent to Use" section
5. Generate output: specs/features/FEAT-001.md
6. Update state: project-context.md
```

## Core Principles

1. Evidence Before Assertion
2. Runtime Verification > Code Review
3. Root Cause > Symptom Fix
4. Selective Skill Loading
5. Agent Boundaries Are Sacred
6. Gates Block Progression
7. Zero TBD Tolerance
8. Security At Every Step
9. Handoffs Are Contracts
10. State Persistence Is Survival

## Quick Reference

| Command | Purpose |
|---------|---------|
| `/init` | Initialize new project |
| `/adopt` | Onboard existing codebase |
| `/new-cycle` | Start new development cycle |
| `/close-cycle` | Archive completed cycle |
| `/status` | Current state and cycle info |
| `/continue` | Auto-advance through phases |
| `/council [name]` | Switch council |
| `/[council]-start` | Enter council |
| `/patch-planning` | Abbreviated planning (patches) |
| `/maintenance-planning` | Abbreviated planning (maintenance) |
| `/improvement-planning` | Abbreviated planning (improvements) |
