# Antigravity Ultimate SDLC Framework - Comprehensive Guide

This guide provides detailed documentation for users and contributors of the Antigravity Ultimate SDLC Framework. It covers architecture, component creation, compliance requirements, and operational workflows.

---

## Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [The Three-Layer Hierarchy](#the-three-layer-hierarchy)
3. [Skills: The Knowledge Layer](#skills-the-knowledge-layer)
4. [Agents: The Execution Layer](#agents-the-execution-layer)
5. [Workflows: The Orchestration Layer](#workflows-the-orchestration-layer)
6. [Council System](#council-system)
7. [Quality Gates](#quality-gates)
8. [Creating New Components](#creating-new-components)
9. [Antigravity Compliance](#antigravity-compliance)
10. [Migration Guide](#migration-guide)
11. [Troubleshooting](#troubleshooting)

---

## Architecture Overview

The Antigravity Ultimate SDLC Framework is an AI-assisted software development system that guides projects from requirements to release through four specialized councils:

```
Requirements → Planning Council → Development Council → Audit Council → Validation Council → Release
```

### Core Statistics

| Component | Count | Location |
|-----------|-------|----------|
| Skills | 288 | `.agent/skills/<name>/SKILL.md` |
| Agents | 44 | `.agent/agents/<name>.md` |
| Workflows | 143 | `.agent/workflows/<name>.md` |
| Quality Gates | 13 | Embedded in council workflows |

### Design Philosophy

1. **Separation of Concerns**: Each layer (workflows, agents, skills) has a distinct responsibility
2. **Progressive Disclosure**: Start with high-level workflows, dive into details as needed
3. **Quality Gates**: Mandatory checkpoints ensure standards are met before progression
4. **Handoff Contracts**: Each council produces a handoff document for the next council
5. **Session Continuity**: State files enable pause/resume across sessions

---

## The Three-Layer Hierarchy

The framework uses a strict three-layer hierarchy that must be followed:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ LAYER 1: WORKFLOWS (Orchestration)                                          │
│                                                                             │
│ - Process orchestrators triggered by slash commands                         │
│ - Specify which AGENT handles the task                                      │
│ - Define the sequence of operations                                         │
│ - Manage state transitions                                                  │
│                                                                             │
│ Example: /planning-start, /dev-wave-3, /audit-t2                            │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
                                   │ invokes
                                   ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ LAYER 2: AGENTS (Execution)                                                 │
│                                                                             │
│ - Role-based executors with specialized expertise                           │
│ - Have a list of SKILLS in their frontmatter                                │
│ - Define available tools and model preferences                              │
│ - Provide domain-specific guidance                                          │
│                                                                             │
│ Example: requirements-analyst, backend-specialist, intent-analyst           │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
                                   │ loads
                                   ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ LAYER 3: SKILLS (Knowledge)                                                 │
│                                                                             │
│ - Passive knowledge modules providing techniques and patterns               │
│ - Contain "how to" information, not execution logic                         │
│ - Referenced by agents, not directly invoked                                │
│ - Follow Antigravity-compliant frontmatter format                           │
│                                                                             │
│ Example: requirements-engineering, clean-code, tdd-workflow                 │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Key Rules

| Rule | Correct | Incorrect |
|------|---------|-----------|
| Workflow invocation | Workflow → Agent | Workflow → Skill |
| Skill access | Workflow specifies skills via `skills_required` | Agent frontmatter loads all skills |
| Skill behavior | Skills are passive | Skills invoke agents |
| Agent tools | Listed in frontmatter | Inherited from skills |

**Note**: The workflow's `skills_required` field is the source of truth for skill loading, not the agent's frontmatter. Agent frontmatter lists skills the agent *may* use; the workflow specifies which to load *now*.

---

## Skills: The Knowledge Layer

Skills are passive knowledge modules that provide techniques, patterns, and domain expertise. They do not execute actions directly - they inform agents on how to perform tasks.

### Skill Structure

```
.agent/skills/
├── requirements-engineering/
│   └── SKILL.md
├── clean-code/
│   └── SKILL.md
├── tdd-workflow/
│   └── SKILL.md
└── ...
```

### Skill Frontmatter (Antigravity Format)

```yaml
---
name: skill-name
description: Use when [triggering conditions]. Applies to [situations].
---
```

**Rules:**
- **Only two fields allowed**: `name` and `description`
- **Max total length**: 1024 characters (combined)
- **Name format**: Use letters, numbers, and hyphens only
- **Description format**: Third person, starts with "Use when..."
- **Focus**: Triggering conditions, not process descriptions

### Good vs Bad Descriptions

| Quality | Example |
|---------|---------|
| **Good** | `Use when gathering, analyzing, or documenting software requirements. Applies to initial discovery, stakeholder interviews, and specification documents.` |
| **Bad** | `A skill for requirements engineering that helps with documentation.` |
| **Bad** | `I help you gather requirements through structured interviews.` |
| **Bad** | `requirements-engineering provides techniques for eliciting requirements from stakeholders through interviews, workshops, and document analysis.` |

### Skill Content Structure

```markdown
---
name: skill-name
description: Use when [conditions]. Applies to [situations].
---

# Skill Name

## Overview

Brief description of what this skill covers (2-3 sentences).

## When to Use

- Trigger condition 1
- Trigger condition 2
- When NOT to use (anti-patterns)

## Core Concepts

Key terminology and foundational ideas.

## Techniques

### Technique 1

Detailed explanation with examples.

### Technique 2

Detailed explanation with examples.

## Patterns

Common patterns with code examples where applicable.

## Anti-Patterns

What to avoid and why.

## Quick Reference

Tables, checklists, or quick lookups for common operations.

## Examples

Real-world application examples.

## Related Skills

Links to complementary skills.
```

---

## Agents: The Execution Layer

Agents are role-based executors that combine tools, model preferences, and skills to perform specialized tasks.

### Agent Structure

```
.agent/agents/
├── requirements-analyst.md
├── backend-specialist.md
├── frontend-specialist.md
├── lead-architect.md
├── intent-analyst.md
└── ...
```

### Agent Frontmatter

```yaml
---
name: agent-name
description: Brief description of the agent's role and expertise
tools: Read, Grep, Glob, Bash, Write, Edit, WebFetch, Task
model: claude-opus-4-20250514
skills:
  - skill-name-1
  - skill-name-2
  - skill-name-3
  - skill-name-4
  - skill-name-5
  - skill-name-6
  - skill-name-7
  - skill-name-8
---
```

**Fields:**

| Field | Required | Description |
|-------|----------|-------------|
| `name` | Yes | Agent identifier (use hyphens) |
| `description` | Yes | Role and expertise summary |
| `tools` | Yes | Comma-separated list of allowed tools |
| `model` | Yes | Model to use (`claude-opus-4-20250514`, `claude-sonnet-4-20250514`, `inherit`) |
| `skills` | Yes | List of 8-15 relevant skill names |

### Agent Content Structure

```markdown
---
name: agent-name
description: Brief description
tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
skills:
  - skill-1
  - skill-2
  ...
---

# Agent Name

## Role and Purpose

Detailed description of what this agent does and when it should be used.

## Primary Responsibilities

1. Responsibility 1
2. Responsibility 2
3. Responsibility 3

## Key Capabilities

- Capability 1
- Capability 2
- Capability 3

## Working Methods

### Approach 1

How the agent approaches certain tasks.

### Approach 2

Alternative approaches for different situations.

## Collaboration

How this agent works with other agents in the system.

## Quality Standards

What standards this agent maintains.

## Output Artifacts

What this agent produces.
```

### Agent-Skill Mapping Guidelines

| Agent Type | Skill Categories to Include |
|------------|----------------------------|
| Analyst | Requirements, documentation, communication, domain-modeling |
| Architect | Architecture, patterns, design principles, security |
| Developer | Clean code, testing, specific technologies, integration |
| Tester | Testing patterns, edge cases, validation, verification |
| Validator | Intent extraction, gap analysis, completeness checking |

---

## Workflows: The Orchestration Layer

Workflows are process orchestrators that define the sequence of operations and specify which agent handles each task.

### Workflow Structure

```
.agent/workflows/
├── init.md
├── status.md
├── planning-start.md
├── planning-phase-2.md        # Direct phase entry
├── planning-gate-3-5.md
├── dev-start.md
├── dev-wave-3.md              # Direct wave entry
├── audit-start.md
├── audit-t2.md                # Direct track entry
├── validate-start.md
└── ...
```

### Workflow Frontmatter

```yaml
---
description: Brief description of what this workflow accomplishes (max 250 chars)
---
```

### Workflow Content Structure

```markdown
---
description: Start the Planning Council Phase 1 Discovery
---

# Workflow Name

## Agent to Use

Use the `agent-name` agent to execute this workflow.

## Context

- Read: `path/to/context/file.md`
- Reference: `path/to/reference/file.md`

## Prerequisites

- Condition 1 must be met
- State file must exist at X location

## Process

1. Step 1 description
2. Step 2 description
3. Step 3 description

## Outputs

- Output artifact 1
- Output artifact 2

## State Updates

Update the following state files:
- `council-state/X/current-state.md`
- `project-context.md`

## Next Steps

After completing this workflow:
- Option A: Run `/next-workflow`
- Option B: Run `/alternative-workflow`
```

### Key Workflow Pattern: "Agent to Use"

Every workflow MUST include an "Agent to Use" section:

```markdown
## Agent to Use

Use the `requirements-analyst` agent to execute this workflow.
```

This pattern ensures:
1. Clear responsibility assignment
2. Proper skill loading through the agent
3. Consistent invocation hierarchy

---

## Council System

The framework operates through four sequential councils, each with specific phases and responsibilities.

### Planning Council (8 Phases)

**Purpose**: Transform requirements into implementation-ready specifications.

| Phase | Name | Agent | Primary Output |
|-------|------|-------|----------------|
| 1 | Discovery | requirements-analyst | Requirements document |
| 1.5 | Deliberation | product-visionary | MVP scope definition |
| 2 | Architecture | lead-architect | Architecture Decision Records |
| 3 | Features | requirements-analyst | FEAT-XXX specifications |
| 3.5 | AIOU Decomposition | lead-architect | AIOU specifications |
| 4 | Security | security-architect | Threat model |
| 5 | Testing Strategy | technical-validator | Test plan |
| 6 | Infrastructure | devops-engineer | Deployment plan |
| 7 | Sprint Planning | lead-architect | Sprint assignments |
| 8 | Launch Ready | lead-architect | Planning handoff |

**Gates**: 3.5 (AIOU complete), 8 (Launch ready)

### Development Council (7 Waves)

**Purpose**: Implement specifications through structured wave execution.

| Wave | Name | Agent | Primary Output |
|------|------|-------|----------------|
| 0 | Types & Interfaces | backend-specialist | Type definitions |
| 1 | Utilities & Helpers | backend-specialist | Utility functions |
| 2 | Data Layer | database-architect | Database/storage |
| 3 | Services | backend-specialist | Business logic |
| 4 | API Layer | backend-specialist | API endpoints |
| 5 | UI Components | frontend-specialist | Frontend UI |
| 6 | Integration | integrator | Full system |

**Gates**: I4 (API complete), I8 (All complete)

### Audit Council (3 Tracks)

**Purpose**: Comprehensive quality assessment.

| Track | Phases | Focus |
|-------|--------|-------|
| Testing (T) | T1-T5 | Feature inventory, functional testing, GUI audit, integration, performance |
| Audit (A) | A1-A3 | Purpose alignment, gap analysis, quality scoring |
| Enhancement (E) | E1-E3 | Feature ideation, brainstorming, innovation |

**Gates**: T3 (GUI complete), A2 (Gaps identified), A3 (Quality scored)

### Validation Council (5 Tracks)

**Purpose**: Defect correction and production hardening.

| Track | Phases | Focus |
|-------|--------|-------|
| Validation (V) | V1-V5 | Intent mapping, gap detection, completeness, verification |
| Correction (C) | C1-C4 | Targeted fixes, edge cases, verification, regression |
| Production (P) | P1-P4 | Operational assessment, FMEA, performance, security |
| Enhancement (E) | E1-E4 | Feature richness, UX polish |
| Synthesis (S) | S1-S2 | Documentation, release readiness |

**Gates**: V5, C4, P4, E4, S2 (Final release)

### Council Handoffs

Each council produces a handoff document that serves as the contract for the next council:

```
planning-handoff.md → Development Council input
development-handoff.md → Audit Council input
audit-handoff.md → Validation Council input
validation-handoff.md → Release readiness confirmation
```

---

## Quality Gates

Quality gates are mandatory checkpoints that prevent progression until all criteria pass.

### Gate Verification Process

1. Run the appropriate `/X-gate` command
2. System evaluates all criteria
3. If all pass: progression allowed
4. If any fail: remediation required before retry

### Gate Criteria Summary

| Gate | Council | Criteria |
|------|---------|----------|
| 3.5 | Planning | All features decomposed into AIOUs with acceptance criteria |
| 8 | Planning | All specs complete, handoff ready, security checklist passed |
| I4 | Development | API complete, tests passing, security scan clean |
| I8 | Development | All AIOUs complete, 80%+ coverage, E2E tests pass |
| T3 | Audit | All screens documented, accessibility tested |
| A2 | Audit | Gap analysis complete, traceability matrix done |
| A3 | Audit | Quality scorecard generated, all critical defects logged |
| V5 | Validation | Correction plan ready, all intents documented |
| C4 | Validation | All corrections verified, no regressions |
| P4 | Validation | Security hardening complete, OWASP addressed |
| E4 | Validation | UX polish complete, enhancements verified |
| S2 | Validation | Documentation updated, release checklist complete |

---

## Creating New Components

### Creating a New Skill

1. **Create the directory and file:**
   ```bash
   mkdir -p .agent/skills/my-new-skill
   touch .agent/skills/my-new-skill/SKILL.md
   ```

2. **Write Antigravity-compliant content:**
   ```markdown
   ---
   name: my-new-skill
   description: Use when [specific conditions]. Applies to [situations].
   ---

   # My New Skill

   ## Overview
   ...

   ## When to Use
   ...

   ## Techniques
   ...
   ```

3. **Add to relevant agent(s):**
   Edit the agent's frontmatter to include the new skill:
   ```yaml
   skills:
     - existing-skill-1
     - existing-skill-2
     - my-new-skill  # Add here
   ```

### Creating a New Agent

1. **Create the file:**
   ```bash
   touch .agent/agents/my-new-agent.md
   ```

2. **Write agent content:**
   ```markdown
   ---
   name: my-new-agent
   description: Specializes in [domain] with expertise in [areas]
   tools: Read, Grep, Glob, Bash, Write, Edit
   model: inherit
   skills:
     - relevant-skill-1
     - relevant-skill-2
     - relevant-skill-3
     # Include 8-15 skills
   ---

   # My New Agent

   ## Role and Purpose
   ...

   ## Primary Responsibilities
   ...

   ## Key Capabilities
   ...
   ```

3. **Reference in workflows:**
   Update or create workflows that use this agent:
   ```markdown
   ## Agent to Use

   Use the `my-new-agent` agent to execute this workflow.
   ```

### Creating a New Workflow

1. **Create the file:**
   ```bash
   touch .agent/workflows/my-new-workflow.md
   ```

2. **Write workflow content:**
   ```markdown
   ---
   description: Brief description of workflow purpose
   ---

   # My New Workflow

   ## Agent to Use

   Use the `appropriate-agent` agent to execute this workflow.

   ## Process

   1. Step 1
   2. Step 2
   3. Step 3

   ## Outputs

   - Expected output 1
   - Expected output 2
   ```

---

## Antigravity Compliance

All components must follow Antigravity format requirements to ensure compatibility and discoverability.

### Skill Compliance Checklist

- [ ] Frontmatter contains ONLY `name` and `description`
- [ ] Total frontmatter length under 1024 characters
- [ ] Name uses only letters, numbers, and hyphens
- [ ] Description starts with "Use when..."
- [ ] Description is in third person
- [ ] Description focuses on triggers, not process
- [ ] No invalid fields (version, priority, allowed-tools, etc.)

### Invalid Frontmatter Fields (DO NOT USE)

These fields are NOT supported in skill frontmatter:

- `allowed-tools`
- `version`
- `priority`
- `auto_load`
- `category`
- `applies_to`
- `source`
- `metadata`
- `license`
- `color`
- `displayName`
- `bundle`
- `user-invocable`
- `hooks`

### Agent Compliance Checklist

- [ ] Required fields present: name, description, tools, model, skills
- [ ] Skills list contains 8-15 items
- [ ] Model is valid (claude-opus-4-*, claude-sonnet-4-*, gemini-*, inherit)
- [ ] Tools list matches agent capabilities

### Workflow Compliance Checklist

- [ ] Frontmatter contains `description`
- [ ] "Agent to Use" section present
- [ ] Agent name matches existing agent file
- [ ] Process steps are clear and actionable

---

## Migration Guide

### Migrating from Old Skill Format

If your skills have invalid frontmatter fields, follow these steps:

1. **Identify invalid fields:**
   ```bash
   grep -r "^allowed-tools:" .agent/skills/
   grep -r "^version:" .agent/skills/
   grep -r "^priority:" .agent/skills/
   ```

2. **Remove invalid fields:**
   Edit each affected file to keep only `name` and `description`.

3. **Update description format:**
   Change: `"A skill that does X"`
   To: `"Use when [conditions]. Applies to [situations]."`

### Migrating from "Skills to Load" Pattern

If your workflows directly load skills:

1. **Identify the pattern:**
   ```markdown
   ## Skills to Load
   - skill-1
   - skill-2
   ```

2. **Replace with "Agent to Use":**
   ```markdown
   ## Agent to Use

   Use the `appropriate-agent` agent to execute this workflow.
   ```

3. **Ensure agent has skills:**
   Verify the specified agent has the necessary skills in its frontmatter.

---

## Troubleshooting

### Common Issues

| Issue | Cause | Solution |
|-------|-------|----------|
| Skill not loaded | Not in agent's skills list | Add skill to agent frontmatter |
| Invalid frontmatter error | Using unsupported fields | Remove all fields except `name` and `description` |
| Agent not found | Typo in workflow | Verify agent name matches `.agent/agents/<name>.md` |
| Gate failing | Criteria not met | Review gate criteria, complete required items |
| State file missing | `/init` not run | Run `/init` to create state files |
| Handoff incomplete | Previous council incomplete | Complete current council before transitioning |

### Validation Commands

**Check skill frontmatter:**
```bash
# Find skills with invalid fields
grep -l "^allowed-tools:\|^version:\|^priority:" .agent/skills/*/SKILL.md
```

**Check agent skills exist:**
```bash
# List all skills referenced by agents
grep -h "^  - " .agent/agents/*.md | sort | uniq
```

**Check workflow agents exist:**
```bash
# Find agents referenced in workflows
grep -r "Use the \`" .agent/workflows/*.md
```

### Getting Help

1. Check the README.md for quick reference
2. Review this guide for detailed information
3. Examine existing components for examples
4. Reference `.context/framework-overview.md` for complete documentation

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 3.0.0 | 2026-02 | Iterative Lifecycle Release: cycle system (Full/Feature/Patch/Maintenance/Improvement), /new-cycle, /close-cycle, /adopt, project-manifest.md, .cycles/ archive, abbreviated planning workflows, cycle-type gate adaptation |
| 2.3.0 | 2026-02 | Multi-Run & Integrity Release: Development multi-run system, Gate 1.5 anti-truncation, INTEGRITY-RULES.md (PRH-001 through PRH-006) |
| 2.2.0 | 2026-01 | Cognitive Compatibility Release: GEMINI→UNIVERSAL-RULES rename, skill loading from workflow, context budget tracking, error catalog |
| 2.0.0 | 2024 | Agent-centric architecture, Antigravity compliance, three-layer hierarchy |
| 1.0.0 | 2024 | Initial unified framework |

---

## Quick Reference Card

### Layer Hierarchy
```
Workflow → Agent → Skills
   ↓         ↓        ↓
Orchestrate Execute Inform
```

### Essential Commands
```bash
/init                 # Start new project
/adopt                # Onboard existing codebase
/new-cycle            # Start new development cycle
/close-cycle          # Archive completed cycle
/status               # Check current state
/continue             # Auto-advance through phases
/planning-start       # Begin planning (Phase 1)
/dev-start            # Begin development (Wave 0)
/audit-start          # Begin audit (T1)
/validate-start       # Begin validation (V1)
```

### File Locations
```
Skills:    .agent/skills/<name>/SKILL.md
Agents:    .agent/agents/<name>.md
Workflows: .agent/workflows/<name>.md
State:     council-state/<council>/current-state.md
```

### Frontmatter Templates

**Skill:**
```yaml
---
name: skill-name
description: Use when [conditions]. Applies to [situations].
---
```

**Agent:**
```yaml
---
name: agent-name
description: Role description
tools: Read, Grep, Glob, Bash, Write, Edit
model: inherit
skills:
  - skill-1
  - skill-2
---
```

**Workflow:**
```yaml
---
description: Workflow purpose
---
```
