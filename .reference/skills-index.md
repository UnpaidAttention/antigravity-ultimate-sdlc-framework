# Skills Index

Maps each phase/wave/track to the skills that should be loaded.

---

## How Skills Are Loaded

**Important**: Skills are loaded from the workflow's `skills_required` frontmatter, not from the agent's `skills:` field. See UNIVERSAL-RULES.md 0.8.

```
┌─────────────┐      ┌─────────────┐      ┌─────────────┐
│  WORKFLOW   │─────▶│    AGENT    │─────▶│   SKILLS    │
│             │      │             │      │             │
│ skills_     │      │ Provides    │      │ Loaded from │
│ required:   │      │ domain      │      │ .agent/     │
│ in YAML     │      │ expertise   │      │ skills/     │
└─────────────┘      └─────────────┘      └─────────────┘
```

Each workflow specifies which skills to load in its `skills_required` YAML frontmatter (max 7). Agent frontmatter lists skills the agent *may* use as a reference pool; the workflow determines which to load *now*.

---

## How to Use This Index

When starting a phase:
1. Look up the phase in this index to understand what skills are relevant
2. The workflow's `skills_required` frontmatter specifies which skills to load (max 7)
3. If no `skills_required` exists, use UNIVERSAL-RULES.md 0.8 defaults

---

## Cross-Cutting Enhancement Skills

**These skills apply to ALL councils and phases. Load at session start.**

| Skill | Purpose | Location |
|-------|---------|----------|
| `rarv-cycle` | Reason-Act-Reflect-Verify for every action | `.agent/skills/rarv-cycle/SKILL.md` |
| `structured-prompting` | Consistent context for subagents | `.agent/skills/structured-prompting/SKILL.md` |
| `memory-system` | Three-tier learning system | `.agent/skills/memory-system/SKILL.md` |
| `efficiency-metrics` | Track metrics per task | `.agent/skills/efficiency-metrics/SKILL.md` |
| `parallel-code-review` | 3-reviewer blind review (code agents) | `.agent/skills/parallel-code-review/SKILL.md` |

**Also read**: `.agent/rules/CONSTITUTION.md` for self-critique principles.

---

## Planning Council Skills

### Phase 1: Discovery
**Agent**: requirements-analyst
**Skills**:
- requirements-engineering
- brainstorming
- documentation-standards
- concise-planning
- writing-plans

### Phase 1.5: Deliberation
**Agent**: product-visionary, lead-architect
**Skills**:
- feature-deliberation
- risk-assessment
- critical-analysis

### Phase 2: Architecture
**Agent**: lead-architect
**Skills**:
- architecture
- architecture-principles
- plan-writing
- api-patterns
- software-architecture
- senior-architect

### Phase 2.5: Feature Deep-Dive
**Agent**: requirements-analyst
**Skills**:
- feature-deep-dive
- requirements-engineering
- multi-perspective-analysis
- documentation-standards

### Phase 3: Features
**Agent**: requirements-analyst, lead-architect
**Skills**:
- requirements-engineering
- api-patterns
- database-design
- component-patterns

### Phase 3.5: AIOU Decomposition (GATE)
**Agent**: lead-architect
**Skills**:
- aiou-decomposition
- planning-orchestration

### Phases 4-7: Supporting Specs (`/planning-supporting-specs`)

**Sub-Phase A (Security)** — Agent: security-architect
- threat-modeling, security-patterns, risk-assessment
- Also available: vulnerability-scanner, ethical-hacking-methodology, pentest-checklist, top-web-vulnerabilities

**Sub-Phase B (Testing)** — Agent: technical-validator
- test-strategy, testing-patterns, coverage-planning
- Also available: test-driven-development, playwright-skill

**Sub-Phase C (Infrastructure)** — Agent: devops-engineer
- infrastructure-design, cicd-patterns, monitoring-observability
- Also available: deployment-procedures, docker-expert, vercel-deployment, azure-functions, aws-serverless, gcp-cloud-run, github-workflow-automation

**Sub-Phase D (Sprint Planning)** — Agent: project-planner
- sprint-planning, estimation, risk-assessment
- Also available: planning-orchestration, aiou-decomposition

### Phase 8: Launch Ready (GATE)
**Agent**: lead-architect
**Skills**:
- documentation-standards
- planning-orchestration

---

## Development Council Skills

### Wave 0: Types & Interfaces
**Agent**: backend-specialist
**Skills**:
- typescript-expert
- clean-code
- architecture
- javascript-mastery

### Wave 1: Utilities & Helpers
**Agent**: backend-specialist
**Skills**:
- clean-code
- error-handling
- coding-style

### Wave 2: Data Layer
**Agent**: database-architect
**Skills**:
- database-design
- database-patterns
- prisma-expert
- neon-postgres
- firebase

### Wave 3: Services
**Agent**: backend-specialist
**Skills**:
- api-patterns
- integration-patterns
- error-handling
- clean-code
- graphql
- stripe-integration
- clerk-auth
- hubspot-integration
- plaid-fintech

### Wave 4: API Layer (GATE I4)
**Agent**: backend-specialist
**Skills**:
- api-design
- api-patterns
- security-planning
- prompt-engineering
- rag-implementation
- llm-app-patterns

### Wave 5: UI Components
**Agent**: frontend-specialist
**Skills**:
- react-design-patterns
- react-performance-optimization
- nextjs-best-practices
- tailwind-patterns
- frontend-design
- component-patterns
- state-management
- ui-ux-pro-max
- mobile-design
- 3d-web-experience
- canvas-design
- d3-visualization
- web-design-guidelines
- theme-factory
- scroll-experience
- core-components

### Wave 6: Integration (GATE I8)
**Agent**: integrator, qa-engineer
**Skills**:
- integration-patterns
- testing-patterns
- tdd-workflow
- playwright-skill
- verification-before-completion
- using-git-worktrees

---

## Audit Council Skills

### Testing Track

#### T1: Inventory
**Agent**: gui-analyst
**Skills**:
- audit-orchestration
- navigation-flow

#### T2: Functional Testing
**Agent**: functional-tester
**Skills**:
- functional-testing
- edge-case-discovery
- systematic-evaluation
- playwright-skill
- test-fixing

#### T3: GUI Analysis (GATE)
**Agent**: gui-analyst
**Skills**:
- usability-audit
- accessibility-testing
- navigation-flow
- ui-ux-pro-max

#### T4: Integration Testing
**Agent**: integration-tester
**Skills**:
- integration-testing
- regression-testing

#### T5: Performance & Security
**Agent**: performance-optimizer, security-auditor
**Skills**:
- performance-testing
- performance-profiling
- security-testing
- vulnerability-scanner
- ethical-hacking-methodology
- sql-injection-testing
- xss-html-injection
- broken-authentication
- scanning-tools
- burp-suite-testing

### Audit Track

#### A1: Purpose Alignment
**Agent**: intent-analyst
**Skills**:
- purpose-alignment
- critical-analysis

#### A2: Completeness (GATE)
**Agent**: completeness-auditor
**Skills**:
- gap-analysis
- completeness-matrix

#### A3: Quality Assessment (GATE)
**Agent**: completeness-auditor
**Skills**:
- systematic-evaluation
- audit-orchestration

### Enhancement Track

#### E1: Opportunity Discovery
**Agent**: gap-detective
**Skills**:
- feature-ideation
- creative-ideation

#### E2: Creative Ideation
**Agent**: innovation-catalyst
**Skills**:
- brainstorming
- creative-ideation
- innovation-ideation

#### E3: Proposals
**Agent**: experience-designer
**Skills**:
- feature-richness
- innovation-ideation

---

## Validation Council Skills

### Validation Track

#### V1: Intent Extraction
**Agent**: intent-analyst
**Skills**:
- intent-extraction
- multi-lens-analysis

#### V2: Gap Analysis
**Agent**: gap-detective
**Skills**:
- gap-detection
- gap-analysis

#### V3: Completeness Assessment
**Agent**: completeness-auditor
**Skills**:
- completeness-matrix
- prerequisite-analysis

#### V4: Prerequisite Verification
**Agent**: completeness-auditor
**Skills**:
- prerequisite-analysis
- validation-perfection-orchestration

#### V5: Correction Planning (GATE)
**Agent**: intent-analyst
**Skills**:
- correction-planning
- validation-perfection-orchestration

### Correction Track

#### C1: Targeted Corrections
**Agent**: correction-engineer
**Skills**:
- targeted-correction
- systematic-debugging
- test-fixing
- verification-before-completion

#### C2: Edge Cases
**Agent**: correction-engineer
**Skills**:
- edge-case-handling
- edge-case-discovery

#### C3: Verification Testing
**Agent**: correction-engineer
**Skills**:
- verification-testing
- runtime-verification

#### C4: Regression Validation (GATE)
**Agent**: correction-engineer, qa-engineer
**Skills**:
- regression-validation
- regression-testing

### Production Track

#### P1: Operational Assessment
**Agent**: operations-analyst
**Skills**:
- operational-assessment

#### P2: Failure Mode Analysis
**Agent**: resilience-engineer
**Skills**:
- error-handling

#### P3: Performance Optimization
**Agent**: performance-architect
**Skills**:
- performance-optimization
- performance-profiling

#### P4: Security Hardening (GATE)
**Agent**: security-hardener
**Skills**:
- security-hardening
- vulnerability-scanner
- ethical-hacking-methodology
- pentest-checklist
- red-team-tools
- cloud-penetration-testing

### Enhancement Track

#### E1: Feature Richness
**Agent**: innovation-catalyst
**Skills**:
- feature-richness

#### E2: Innovation Opportunities
**Agent**: innovation-catalyst
**Skills**:
- innovation-ideation
- creative-ideation
- marketing-ideas
- marketing-psychology
- launch-strategy

#### E3: Enhancement Implementation
**Agent**: correction-engineer
**Skills**:
- clean-code

#### E4: UX Polish (GATE)
**Agent**: experience-designer
**Skills**:
- ux-polish
- ui-ux-pro-max

### Synthesis Track

#### S1: Documentation Update
**Agent**: documentation-writer
**Skills**:
- documentation-update
- documentation-standards

#### S2: Release Readiness (GATE)
**Agent**: lead-architect
**Skills**:
- release-readiness
- validation-perfection-orchestration
- finishing-a-development-branch

---

## Thoroughness Workflows (Utility)

### /thoroughness-audit
**Agent**: N/A (standalone utility — does not change Active Council)
**Skills**:
- thoroughness-audit
- gap-analysis
- feature-deep-dive
- completeness-matrix
- systematic-evaluation
- verification-testing
- rarv-cycle

### /thoroughness-remediate
**Agent**: N/A (standalone utility — does not change Active Council)
**Skills**:
- correction-planning
- feature-deep-dive
- aiou-decomposition
- gap-analysis
- documentation-standards
- rarv-cycle

---

## Specialized Domain Skills

### AI/LLM Development
**Use when building AI-powered features**
**Skills**:
- prompt-engineering
- prompt-engineer
- prompt-library
- prompt-caching
- rag-engineer
- rag-implementation
- llm-app-patterns
- context-window-management
- conversation-memory
- agent-memory-systems
- agent-tool-builder
- agent-evaluation
- ai-agents-architect
- autonomous-agent-patterns
- autonomous-agents
- crewai
- langgraph
- langfuse
- voice-agents
- voice-ai-development
- computer-use-agents
- claude-code-guide

### Marketing & Growth
**Use when launching or marketing products**
**Skills**:
- marketing-ideas
- marketing-psychology
- launch-strategy
- pricing-strategy
- copywriting
- content-creator
- social-content
- email-sequence
- page-cro
- form-cro
- popup-cro
- signup-flow-cro
- onboarding-cro
- competitor-alternatives
- seo-audit
- schema-markup
- programmatic-seo

### Document Processing
**Use when handling documents**
**Skills**:
- pdf
- pdf-official
- docx
- docx-official
- pptx
- pptx-official
- xlsx
- xlsx-official

### Bot Development
**Use when building chatbots/integrations**
**Skills**:
- slack-bot-builder
- discord-bot-architect
- telegram-bot-builder
- telegram-mini-app

### E-commerce & Fintech
**Use when building payment/commerce features**
**Skills**:
- stripe-integration
- plaid-fintech
- shopify-apps
- shopify-development

### Game Development
**Use when building games**
**Skills**:
- game-development
- canvas-design
- 3d-web-experience
- algorithmic-art
