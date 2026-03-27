---
description: Execute Planning Phase 8 - Launch Ready. Final planning review and handoff preparation for Development Council.
skills_required:
  - handoff-protocols
  - completeness-matrix
  - verification-testing
  - documentation-standards
  - rarv-cycle
---

# /planning-phase-8 - Launch Ready

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## Prerequisites

- Phases 4-7 (Supporting Specs) must be complete

If prerequisites not met:
```
Phases 4-7 not complete. Run /planning-supporting-specs first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Active Council`: planning
- Set `Current Phase`: 8 - Launch Ready
- Set `Status`: in_progress

### Step 2: Final Review Checklist

Review all planning artifacts:

#### Requirements
- [ ] All requirements documented
- [ ] All requirements have acceptance criteria
- [ ] No orphan requirements

#### Architecture
- [ ] Architecture documented
- [ ] ADRs complete
- [ ] Technology decisions justified

#### Features & AIOUs
- [ ] All features have specs
- [ ] All AIOUs defined
- [ ] Wave assignments complete
- [ ] Dependencies mapped

#### Security
- [ ] Threat model complete
- [ ] Security requirements documented
- [ ] Compliance addressed

#### Testing
- [ ] Test strategy defined
- [ ] Coverage targets set
- [ ] Test frameworks selected

#### Infrastructure
- [ ] Deployment architecture defined
- [ ] CI/CD pipeline designed
- [ ] Monitoring planned

#### Sprint Planning
- [ ] Sprints organized
- [ ] Timeline created
- [ ] Estimates complete

### Step 3: Generate Planning Handoff

Create `handoffs/planning-handoff.md`:

Use **Display Template** from `council-planning.md` to show: Planning Handoff

### Step 4: Validate Handoff Completeness

Ensure all referenced files exist:
- specs/features/*.md
- specs/aious/*.md
- specs/adrs/*.md
- specs/wave-summary.md

### Step 5: Phase Completion Criteria

Before completing this phase, verify:
- [ ] Final review checklist complete
- [ ] planning-handoff.md generated
- [ ] All referenced artifacts exist
- [ ] No critical open questions

### Step 6: Complete Phase

When all criteria met:

1. Update `project-context.md`:
   - Set Phase 8 status: Complete

2. Update `council-state/planning/WORKING-MEMORY.md`:
   - Mark completed tasks
   - Record session learnings

3. Record metrics in `.metrics/tasks/planning/`

4. Display completion message:

```
## Phase 8: Launch Ready - Complete

**Artifacts Created**:
- handoffs/planning-handoff.md

**Next Step**: Run `/planning-gate-8` to verify gate criteria and transition to Development Council
```

---
