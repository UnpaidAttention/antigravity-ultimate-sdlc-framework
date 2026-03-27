---
description: Execute Production Track P1 - Operational Assessment. Assess operational readiness for production.
skills_required:
  - operational-readiness
  - monitoring-observability
  - deployment-procedures
  - documentation-standards
  - rarv-cycle
---

# /validate-p1 - Operational Assessment

## Lens / Skills / Model
**Lens**: `[Operations] + [Performance]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- Gate C4 must be passed

If prerequisites not met:
```
Gate C4 not passed. Run /validate-gate-c4 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Track`: Production
- Set `Current Phase`: P1 - Operational Assessment
- Set `Status`: in_progress

### Step 2: Deployment Readiness

Assess deployment requirements:

Use **Display Template** from `council-validation.md` to show: Deployment Checklist

### Step 3: Monitoring & Observability

Assess monitoring setup:

Use **Display Template** from `council-validation.md` to show: Monitoring Assessment

### Step 4: Operational Procedures

Document operational procedures:

- Deployment procedure
- Rollback procedure
- Incident response procedure
- Backup/restore procedure

### Step 5: Phase Completion Criteria

- [ ] Deployment readiness assessed
- [ ] Monitoring setup verified
- [ ] Operational procedures documented
- [ ] Issues identified and documented

### Step 6: Complete Phase

```
## P1: Operational Assessment - Complete

**Readiness Score**: [X]/10
**Critical Issues**: [Y]
**Blocking Issues**: [Z]

**Next Step**: Run `/validate-p2` to continue to Failure Mode Analysis
```

---
