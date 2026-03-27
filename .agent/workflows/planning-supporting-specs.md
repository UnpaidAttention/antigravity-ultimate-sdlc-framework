---
description: Execute Planning Phases 4-7 combined. Security, testing, infrastructure, and sprint planning in one session.
skills_required:
  - documentation-standards
  - rarv-cycle
---

# /planning-supporting-specs - Supporting Specifications (Phases 4-7)

## Purpose

Execute security analysis, testing strategy, infrastructure planning, and sprint planning as four sub-phases in a single workflow. Each sub-phase loads its own agent and domain skills.

---

## Prerequisites

- Gate 3.5 must be passed
- All AIOUs defined and wave-assigned

If prerequisites not met:
```
Gate 3.5 not passed. Run /planning-gate-3-5 first.
```

---

## Workflow

## Sub-Phase A: Security Analysis (Phase 4)

**Lens**: `[Security]` — Apply security analysis perspective.
**Load skills**: threat-modeling, security-patterns, risk-assessment

### A1: Asset Inventory

Identify and document:
- Data assets (user data, business data, credentials)
- System assets (servers, databases, APIs)
- Intellectual property

### A2: Threat Modeling (STRIDE)

| Threat | Description | Mitigation |
|--------|-------------|------------|
| **S**poofing | Identity impersonation | Authentication |
| **T**ampering | Data modification | Integrity checks |
| **R**epudiation | Denying actions | Audit logging |
| **I**nformation Disclosure | Data leaks | Encryption, access control |
| **D**enial of Service | System unavailability | Rate limiting, redundancy |
| **E**levation of Privilege | Unauthorized access | Authorization, least privilege |

For each component in architecture:
1. Identify applicable threats
2. Assess risk (likelihood x impact)
3. Define mitigations

For each high-risk threat, apply DREAD scoring (1-10 each):

| Factor | Score |
|--------|-------|
| **D**amage potential | ___ |
| **R**eproducibility | ___ |
| **E**xploitability | ___ |
| **A**ffected users | ___ |
| **D**iscoverability | ___ |
| **Risk Score** (sum/5) | ___ |

Priority: >=7 = Critical, 5-6 = High, 3-4 = Medium, 1-2 = Low

### A3: Security Requirements

Document:
- Authentication mechanism (JWT, OAuth, etc.)
- Authorization model (RBAC, ABAC, etc.)
- Data protection (at rest, in transit, encryption standards)
- Input validation requirements
- Logging & monitoring requirements
- Compliance requirements (GDPR, HIPAA, etc.)

### A4: Security Architecture

Define:
- Authentication mechanism
- Authorization model
- Encryption approach
- Secret management
- Security boundaries

### A5: Update AIOUs

Add security requirements to relevant AIOUs:
- Authentication AIOUs
- Authorization checks
- Input validation
- Encryption requirements

### Checkpoint A

Before proceeding to Sub-Phase B:
- [ ] Threat model complete
- [ ] Security requirements documented
- [ ] Security architecture defined
- [ ] Relevant AIOUs updated with security requirements
- [ ] Compliance requirements identified

**Save artifacts** and summarize key security decisions in WORKING-MEMORY.md.

---

## Sub-Phase B: Testing Strategy (Phase 5)

**Lens**: `[Quality]` — Apply testing and validation perspective.
**Swap skills**: test-strategy, test-patterns, coverage-planning

### B1: Define Test Levels

#### Unit Testing
- Coverage target: [e.g., 80%]
- Framework: [e.g., Jest, pytest]
- Mocking strategy

#### Integration Testing
- Scope: [API integration, service integration]
- Framework: [e.g., Supertest]
- Test database strategy

#### End-to-End Testing
- Scope: [Critical user journeys]
- Framework: [e.g., Playwright, Cypress]
- Test environment

#### Performance Testing
- Tools: [e.g., k6, Artillery]
- Benchmarks and load scenarios

#### Security Testing
- SAST tools, DAST approach, penetration testing scope

### B2: Test Coverage Matrix

Map tests to requirements:

| Requirement | Unit | Integration | E2E | Security |
|-------------|------|-------------|-----|----------|
| FEAT-001 | X | X | X | |
| FEAT-002 | X | X | | X |

### B3: Test Data Strategy

Define:
- Test data sources
- Data generation approach
- Data cleanup procedures
- Sensitive data handling

### B4: CI/CD Test Integration

Plan:
- Which tests run on commit
- Which tests run on PR
- Which tests run on deploy
- Test parallelization

### Checkpoint B

Before proceeding to Sub-Phase C:
- [ ] Test levels defined
- [ ] Coverage targets set
- [ ] Test frameworks selected
- [ ] Test coverage matrix created
- [ ] Test data strategy defined
- [ ] CI/CD integration planned

**Save artifacts** and summarize key testing decisions in WORKING-MEMORY.md.

---

## Sub-Phase C: Infrastructure (Phase 6)

**Lens**: `[Operations]` — Apply infrastructure and deployment perspective.
**Swap skills**: infrastructure-design, cicd-patterns, monitoring-observability

### C1: Deployment Architecture

#### Environments
- Development, Staging, Production
- Environment parity strategy

#### Infrastructure Components
- Compute (servers, containers, serverless)
- Database (managed, self-hosted)
- Cache, Storage, CDN, Load balancing

#### Cloud/Hosting
- Provider and region selection
- Cost estimation

### C2: CI/CD Pipeline

Design pipeline stages:
```
Build → Test → Security Scan → Deploy Staging → Verify → Deploy Prod
```

- Build configuration
- Deployment automation
- Rollback procedures

### C3: Monitoring & Observability

Plan:
- Logging (centralized), Metrics (application, infrastructure)
- Tracing (distributed), Alerting (thresholds, escalation)
- Dashboards

### C4: Disaster Recovery

Define:
- Backup strategy
- Recovery time objective (RTO) and recovery point objective (RPO)
- Failover procedures

### C5: Infrastructure as Code

Plan:
- IaC tool (Terraform, Pulumi, etc.)
- Repository structure
- Environment configuration
- Secret management

### Checkpoint C

Before proceeding to Sub-Phase D:
- [ ] Deployment architecture documented
- [ ] CI/CD pipeline designed
- [ ] Monitoring strategy defined
- [ ] Disaster recovery plan created
- [ ] Infrastructure as Code approach selected
- [ ] Cost estimation completed

**Save artifacts** and summarize key infrastructure decisions in WORKING-MEMORY.md.

---

## Sub-Phase D: Sprint Planning (Phase 7)

**Lens**: `[Requirements]` — Apply planning and prioritization perspective.
**Swap skills**: sprint-planning, estimation, risk-assessment

### D1: Estimate AIOUs

For each AIOU, estimate:
- Complexity: Simple / Medium / Complex
- Effort: Story points or hours
- Risk: Low / Medium / High

### D2: Sprint Organization

Organize AIOUs by wave into sprints:

Use **Display Template** from `council-planning.md` to show: Sprint 1: Foundation

### D3: Timeline

Create development timeline:
```
Week 1-2:  Sprint 1 (Foundation)
Week 3-4:  Sprint 2 (Data Layer)
Week 5-6:  Sprint 3 (Services)
Week 7-8:  Sprint 4 (API) + Gate I4
Week 9-10: Sprint 5 (UI)
Week 11:   Sprint 6 (Integration) + Gate I8
Week 12:   Buffer / Bug fixes
```

### D4: Risk Mitigation

For high-risk AIOUs:
- Identify mitigation strategies
- Plan spike/POC work
- Allocate buffer time

### D5: Dependencies Check

Verify:
- Sprint dependencies are respected
- No sprint depends on future sprint work
- Parallel work is identified

### Checkpoint D

Before completing:
- [ ] All AIOUs estimated
- [ ] Sprints defined
- [ ] Timeline created
- [ ] Risks identified with mitigations
- [ ] Dependencies validated

**Save artifacts** and summarize key sprint decisions in WORKING-MEMORY.md.

---

## Completion

When all four sub-phases are complete:

1. Update `project-context.md`:
   - Set Phase 4-7 status: Complete

2. Update `council-state/planning/WORKING-MEMORY.md`:
   - Mark all sub-phases completed
   - Record session learnings

3. Record metrics in `.metrics/tasks/planning/`

4. Display completion message:

Use **Display Template** from `council-planning.md` to show: Phases 4-7: Supporting Specs - Complete

---
