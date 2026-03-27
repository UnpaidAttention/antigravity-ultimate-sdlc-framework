# Focus Lenses

## Purpose

Focus lenses replace the previous 41-agent system with 8 analytical perspectives that can be applied individually or in combination. Unlike agents (which simulated separate "entities"), lenses are cognitive frames applied to the current task.

---

## Lens Definitions

### [Architecture]

**Focus**: System structure, API design, data models, patterns, dependencies, scalability
**Previously**: lead-architect, database-architect, data-engineer
**Applied During**: Planning Phases 2-3, Development wave setup, scope analysis
**Key Questions**: "Is this the right structure?", "Does this scale?", "Are dependencies managed?"

### [Security]

**Focus**: Threat modeling, input validation, authentication, authorization, secrets, OWASP
**Previously**: security-architect, security-auditor, security-hardener, security-tester
**Applied During**: Planning Phase 4, all gates, Audit T5, Validation P3-P4, every AIOU
**Key Questions**: "What could be exploited?", "Are inputs validated?", "Are secrets exposed?"

### [Quality]

**Focus**: Test coverage, code review, defect analysis, completeness, regression
**Previously**: qa-engineer, functional-tester, integration-tester, test-engineer, completeness-auditor, critical-analyst
**Applied During**: Development (code review protocol), Audit T1-T2/T4/A1-A3, Validation C1-C4
**Key Questions**: "Is this tested?", "What edge cases exist?", "Does this match the spec?"

### [Performance]

**Focus**: Profiling, optimization, benchmarks, resource usage, throughput
**Previously**: performance-architect, performance-optimizer
**Applied During**: Audit T5, Validation P1-P3
**Key Questions**: "Is this fast enough?", "Where are the bottlenecks?", "What's the memory footprint?"

### [UX]

**Focus**: Usability, accessibility, navigation, visual design, user journeys
**Previously**: gui-analyst, experience-designer, frontend-specialist
**Applied During**: Audit T3, Validation E1-E4 (if project_type has frontend)
**Key Questions**: "Can users accomplish their goals?", "Is this accessible?", "Is the flow intuitive?"
**Note**: Only applicable when `project_type` is `web-app`, `mobile-app`, or other frontend types.

### [Operations]

**Focus**: Deployment, monitoring, failure modes, runbooks, rollback, infrastructure
**Previously**: devops-engineer, operations-analyst, resilience-engineer
**Applied During**: Validation P1-P2, deployment workflows
**Key Questions**: "What happens when this fails?", "Is it observable?", "Can we roll back?"

### [Requirements]

**Focus**: Feature completeness, user stories, acceptance criteria, scope, prioritization
**Previously**: requirements-analyst, product-visionary, domain-expert
**Applied During**: Planning Phases 1-1.5
**Key Questions**: "Is every requirement captured?", "What's missing?", "Does this solve the user's problem?"

### [Documentation]

**Focus**: Technical docs, user guides, API references, handoff completeness
**Previously**: documentation-writer
**Applied During**: Validation S1, all handoff generation, release notes
**Key Questions**: "Would someone new understand this?", "Is the handoff complete?", "Are docs current?"

---

## How to Use Lenses

### Single Lens
Apply the primary lens for the current task. Most workflow steps naturally align with one lens.

### Combined Lenses
Some tasks benefit from multiple perspectives:
- **Development**: `[Security]` + `[Quality]` applied automatically to every AIOU
- **Gates**: Add `[Security]` to whatever lens the gate primarily uses
- **Wave 5 UI**: `[UX]` + `[Quality]` + `[Security]`

### Lens Notation in Workflows
Workflows reference lenses using bracket notation: `**Lens**: [Architecture] + [Quality]`

---

## Key Difference from Agents

| Aspect | Old (Agents) | New (Lenses) |
|--------|-------------|-------------|
| Activation | One agent at a time, explicit switch | Multiple lenses simultaneously |
| Boundaries | Hard — "frontend CANNOT do backend" | Soft — lenses ensure awareness, not blocking |
| Count | 41 files | 8 definitions in one file |
| Context cost | Each agent loaded separately | Lenses are lightweight labels |
