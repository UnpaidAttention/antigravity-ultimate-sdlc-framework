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
