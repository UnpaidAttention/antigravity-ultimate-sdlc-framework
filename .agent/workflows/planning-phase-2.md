---
description: Execute Planning Phase 2 - Architecture. Define system architecture, create ADRs, and establish technical foundation.
skills_required:
  - architecture-principles
  - decision-making
  - documentation-standards
  - system-design
  - rarv-cycle
---

# /planning-phase-2 - Architecture

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Opus 4
> Apply RARV cycle, session protocol per council-planning.md

## Prerequisites

- Phase 1.5 (Deliberation) must be complete
- Feature scope confirmed (scope-lock.md generated at Gate 1.5)

If prerequisites not met:
```
Phase 1.5 not complete. Run /planning-phase-1-5 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Active Council`: planning
- Set `Current Phase`: 2 - Architecture
- Set `Status`: in_progress

### Step 2: Review Inputs

Read and understand:
- `specs/scope-lock.md` — complete feature list from Phase 1.5
- Technical constraints
- Non-functional requirements
- Existing system context (if any)

### Step 3: High-Level Architecture

Define:

1. **System Components**
   - Major modules/services
   - Their responsibilities
   - Boundaries and interfaces

2. **Data Architecture**
   - Data models (conceptual)
   - Storage approach
   - Data flow

3. **Integration Points**
   - External systems
   - APIs (internal and external)
   - Third-party services

4. **Technology Stack**
   - Languages and frameworks
   - Databases
   - Infrastructure

### Step 4: Create Architecture Decision Records (ADRs)

For each significant decision, create ADR in `specs/adrs/`:

Use **Display Template** from `council-planning.md` to show: ADR-XXX: [Decision Title]

### Step 4B: Generate Database Design Document

> **Governance check**: Read `config.yml → governance_mode`. If `lightweight`, SKIP this step. If `standard` or `enterprise`, this step is MANDATORY.

1. Read `templates/database-design-template.md` for required structure
2. Read the database technology ADR (created in Step 4) for technology selection
3. Read `specs/scope-lock.md` for feature inventory driving data requirements
4. Generate `specs/architecture/database-design.md`:
   - **Section 1 (Overview)**: Derive entity groups from feature scope
   - **Section 2 (Schema Design)**: Define tables for each data entity implied by features in scope-lock.md. For each table: columns, types, constraints, indexes, estimated row count, lifecycle.
   - **Section 3 (Relationships)**: Define all FK relationships with cardinality and cascade behavior
   - **Section 4 (Enums)**: Define all enumeration types
   - **Section 5 (Time-Series)**: If monitoring/metrics features exist, define partitioning and retention
   - **Section 6 (Caching)**: Define cache keys, TTLs, invalidation triggers based on access patterns
   - **Section 7 (Migration)**: Specify tooling per ADR, naming convention, rollback approach
   - **Section 8 (Security)**: RLS policies, roles, connection security, PII handling
   - Flag areas needing more feature detail with `[REQUIRES FEAT SPEC: ...]`
5. Cross-reference: Verify every feature in scope-lock.md has at least one table supporting its data needs
6. Update WORKING-MEMORY.md with Database Design status

### Step 5: Architecture Diagrams

Create diagrams for:
- System context (C4 Level 1)
- Container diagram (C4 Level 2)
- Data flow diagram
- Deployment architecture

### Step 6: Technical Risks

Document:
- Architecture risks
- Mitigation strategies
- Spike/POC needs

### Step 7: Phase Completion Criteria

Before completing this phase, verify:
- [ ] High-level architecture defined
- [ ] Technology stack selected with rationale
- [ ] ADRs created for major decisions
- [ ] Architecture diagrams created
- [ ] Technical risks documented
- [ ] Database Design Document created (or N/A if Lightweight mode)
- [ ] Every feature in scope-lock.md has supporting data model

### Step 8: Complete Phase

When all criteria met:

1. Update `project-context.md`:
   - Set Phase 2 status: Complete

2. Update `council-state/planning/WORKING-MEMORY.md`:
   - Mark completed tasks
   - Record session learnings

3. Record metrics in `.metrics/tasks/planning/`

4. Display completion message:

Use **Display Template** from `council-planning.md` to show: Phase 2: Architecture - Complete

---
