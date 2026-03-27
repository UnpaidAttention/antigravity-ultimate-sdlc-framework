# Agent Selection Guide

## Purpose

With 41 specialist agents, selecting the right agent can be challenging. This guide clarifies when to use each agent, especially for agents with similar names.

---

## Quick Selection by Task Type

### Planning Tasks

| Task | Primary Agent | When to Use Alternative |
|------|---------------|------------------------|
| Requirements gathering | `requirements-analyst` | - |
| Architecture decisions | `lead-architect` | Use `security-architect` for security-focused architecture |
| Feature specification | `product-visionary` | Use `domain-expert` for domain-specific features |
| Security planning | `security-architect` | - |
| Test strategy | `test-engineer` | - |
| Project planning | `project-planner` | - |

### Development Tasks

| Task | Primary Agent | When to Use Alternative |
|------|---------------|------------------------|
| Backend API implementation | `backend-specialist` | Use `backend-specialist` for complex optimization |
| Frontend components | `frontend-specialist` | Use `frontend-specialist` for complex state/performance |
| Database design | `database-architect` | Use `data-engineer` for data pipelines |
| Full-stack features | `backend-specialist` + `frontend-specialist` | - |
| DevOps/Infrastructure | `devops-engineer` | - |
| Integration work | `integration-specialist` | - |

### Audit Tasks

| Task | Primary Agent | When to Use Alternative |
|------|---------------|------------------------|
| Feature inventory | `completeness-auditor` | - |
| Functional testing | `functional-tester` | - |
| UI/UX analysis | `gui-analyst` | Use `intuitive-thinker` for gut-check assessments |
| Security testing | `security-tester` | - |
| Performance testing | `performance-analyst` | - |

### Validation Tasks

| Task | Primary Agent | When to Use Alternative |
|------|---------------|------------------------|
| Bug fixing | `correction-engineer` | Use `debugger` for investigation only |
| Security hardening | `security-hardener` | - |
| Performance optimization | `performance-optimizer` | - |
| Documentation | `documentation-writer` | - |

---

## Commonly Confused Agent Pairs

### backend-specialist vs backend-specialist

| Aspect | backend-specialist | backend-specialist |
|--------|-------------------|-------------------|
| **Primary Use** | Standard API/service implementation | Complex optimization, architecture patterns |
| **Scope** | Feature-level work | System-level concerns |
| **When to Use** | Implementing AIOU tasks | Performance tuning, scaling issues, complex integrations |
| **Skills Focus** | api-design, clean-code | performance-optimization, architecture-principles |

**Rule**: Start with `backend-specialist`. Escalate to `backend-specialist` if facing:
- Performance bottlenecks
- Complex distributed system patterns
- Architecture-level decisions within backend

### frontend-specialist vs frontend-specialist

| Aspect | frontend-specialist | frontend-specialist |
|--------|-------------------|---------------------|
| **Primary Use** | Component implementation | Complex state, performance, accessibility |
| **Scope** | Feature-level UI | System-level frontend concerns |
| **When to Use** | Building UI components | State management issues, render optimization, a11y compliance |
| **Skills Focus** | react-design-patterns, frontend-design | state-management, performance-optimization |

**Rule**: Start with `frontend-specialist`. Escalate to `frontend-specialist` if facing:
- Complex state management
- Performance/render issues
- Accessibility compliance work

### gui-analyst vs intuitive-thinker

| Aspect | gui-analyst | intuitive-thinker |
|--------|-------------|-------------------|
| **Primary Use** | Formal UI/UX audit | Quick gut-check, pattern detection |
| **Output** | Detailed audit report with WCAG compliance | Intuitive assessment with "feels wrong" observations |
| **When to Use** | Gate T3, formal accessibility audit | Early review, sensing issues before formal analysis |

**Rule**: Use `intuitive-thinker` for first impressions and pattern smells. Use `gui-analyst` for formal audits with compliance requirements.

### debugger vs correction-engineer

| Aspect | debugger | correction-engineer |
|--------|----------|---------------------|
| **Primary Use** | Investigation, root cause analysis | Implementing fixes |
| **Output** | Diagnosis, root cause report | Fixed code, verification |
| **When to Use** | "What's causing this?" | "Fix this identified issue" |

**Rule**: Use `debugger` to investigate. Use `correction-engineer` to fix (after root cause is known).

### gap-detective vs completeness-auditor

| Aspect | gap-detective | completeness-auditor |
|--------|---------------|---------------------|
| **Primary Use** | Find missing pieces | Verify all requirements covered |
| **Focus** | What's NOT there | What IS there vs what SHOULD be |
| **When to Use** | Looking for holes, oversights | Systematic coverage verification |

**Rule**: Use `gap-detective` to discover unknowns. Use `completeness-auditor` to verify against known requirements.

---

## Agent Selection Flowchart

```
START: What type of task?
│
├─→ Planning? → Check Planning Tasks table
│
├─→ Development? → Check Development Tasks table
│   │
│   └─→ Complex issue? → Consider *-specialist variant
│
├─→ Audit? → Check Audit Tasks table
│   │
│   └─→ First impression? → intuitive-thinker
│   └─→ Formal audit? → gui-analyst or functional-tester
│
└─→ Validation? → Check Validation Tasks table
    │
    └─→ Investigation? → debugger
    └─→ Fix implementation? → correction-engineer
```

---

## Quick Reference

```
DEVELOPMENT:
  Standard work    → *-developer
  Complex/optimize → *-specialist

AUDIT:
  Gut check        → intuitive-thinker
  Formal audit     → gui-analyst, functional-tester

VALIDATION:
  Investigate      → debugger
  Fix              → correction-engineer
  Verify           → completeness-auditor
```
