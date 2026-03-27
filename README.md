# Antigravity Ultimate SDLC Framework

A comprehensive AI-assisted software development lifecycle framework for [Google Antigravity IDE](https://idx.google.com/). Orchestrates four specialized councils through iterative development cycles — from initial builds through feature additions, patches, maintenance, and improvements.

**Core Principle:** *"Do it right, or do it twice."*

## What's Inside

| Component | Count | Description |
|-----------|-------|-------------|
| Workflows | ~166 | Process orchestrators — appear as `/` commands in Antigravity |
| Skills | ~236 | Passive knowledge modules loaded by workflows |
| Rule files | 7 | Always-active governance (universal, integrity, per-council) |
| Quality gates | 13 | Blocking checkpoints across all 4 councils |
| Cycle types | 5 | Full, Feature, Patch, Maintenance, Improvement |

---

## Prerequisites

- [Google Antigravity IDE](https://idx.google.com/) (workflows, skills, and rules are designed for Antigravity's agent system)
- A project directory to install into

---

## Installation

There are two installation methods. **Workspace-level is recommended** for the full framework experience.

### Method 1: Workspace-Level Install (Recommended)

Installs the complete framework into your project directory. Antigravity IDE automatically discovers all components from `.agent/` and `.context/` at the workspace root.

```bash
# Clone the repository
git clone https://github.com/UnpaidAttention/antigravity-ultimate-sdlc-framework.git

# Run the workspace installer
cd antigravity-ultimate-sdlc-framework
./install.sh /path/to/your/project
```

**What gets installed:**

```
your-project/
├── .agent/                  # Framework core (auto-discovered by Antigravity)
│   ├── workflows/           # ~166 workflow files → /commands in IDE
│   ├── skills/              # ~236 skill modules → auto-loaded by intent
│   ├── rules/               # 7 rule files → always active
│   └── agents/              # Agent persona definitions
├── .context/                # Auto-injected into every prompt
│   ├── framework-overview.md
│   ├── gate-criteria.md
│   ├── governance-modes.md
│   ├── state-management.md
│   ├── skill-loading-guide.md
│   ├── error-catalog.md
│   ├── project-presets.md
│   ├── workflow-conventions.md
│   └── handoff-schemas/     # Council handoff validation
├── .reference/              # On-demand reference (loaded when needed)
├── templates/               # Project initialization templates
├── assets/                  # Design system fonts (anti-slop)
├── config.yml               # Framework configuration (edit this!)
└── ARCHITECTURE.md          # Architecture overview
```

After installation, edit `config.yml` to set your project type:

```yaml
project_type: web-app    # web-app | cli-tool | library | api-service | ml-pipeline | mobile-app
```

### Method 2: Global-Level Install (Limited)

Installs a reduced set of framework components to `~/.gemini/` for use across all projects. This is limited by what Antigravity IDE supports at the global level.

```bash
cd antigravity-ultimate-sdlc-framework
./install-global.sh
```

**What gets installed:**

| Destination | Source | Description |
|-------------|--------|-------------|
| `~/.gemini/GEMINI.md` | `GEMINI.md` | Condensed single-file version of all rules |
| `~/.gemini/antigravity/global_workflows/` | `.agent/workflows/` | All framework workflows |
| `~/.gemini/antigravity/skills/` | `.agent/skills/` | All framework skills |

**What is NOT available globally:**
- `.context/` (auto-injected context documents)
- `.reference/` (on-demand reference documentation)
- Agents, templates, assets, `config.yml`
- Runtime state directories (these are per-project)

> **Recommendation:** Use workspace-level install for any serious project. Global install is best for having the workflows and skills available as a baseline when starting quick experiments.

### Manual Installation

If you prefer not to use the install scripts:

**Workspace-level (full):**
```bash
# Copy framework directories to your project root
cp -r .agent /path/to/your/project/.agent
cp -r .context /path/to/your/project/.context
cp -r .reference /path/to/your/project/.reference
cp -r templates /path/to/your/project/templates
cp -r assets /path/to/your/project/assets
cp config.yml /path/to/your/project/config.yml
cp ARCHITECTURE.md /path/to/your/project/ARCHITECTURE.md
```

**Global-level (limited):**
```bash
cp GEMINI.md ~/.gemini/GEMINI.md
mkdir -p ~/.gemini/antigravity/global_workflows
cp .agent/workflows/*.md ~/.gemini/antigravity/global_workflows/
cp -r .agent/skills ~/.gemini/antigravity/skills
```

---

## Quick Start

After installing at the workspace level, open your project in Antigravity IDE.

### New Project

```
/init
```

This creates `project-manifest.md`, `project-context.md`, and all runtime directories (`council-state/`, `handoffs/`, `specs/`, `.cycles/`). It also sets up your first development cycle.

### Existing Codebase

```
/adopt
```

This scans your existing code, generates a feature inventory, and onboards your project into the framework's cycle system.

### Start Building

```
/planning-start
```

Follow the workflow execution order below. Each workflow tells you the next step. Use `/continue` to auto-advance through phases (pauses at gates and council transitions).

### Complete a Cycle

```
/close-cycle    # Archive completed cycle
/new-cycle      # Start next cycle (choose type: Feature, Patch, Maintenance, Improvement)
```

---

## How It Works

### Cycle System

The framework operates through **cycles** — discrete development iterations, each with its own state:

```
/init (once) → Cycle 1 → /close-cycle → /new-cycle → Cycle 2 → /close-cycle → ...
```

| Cycle Type | Use Case | Councils | Planning |
|------------|----------|----------|----------|
| **Full** | Initial build, major versions | All 4 | Full 8 phases |
| **Feature** | Adding 1-5 features | All 4 | Full 8 phases |
| **Patch** | Bug fixes | Plan, Dev, Validate | Abbreviated |
| **Maintenance** | Dependencies, security, infra | Plan, Dev, Validate | Abbreviated |
| **Improvement** | Refactoring, performance | All 4 | Abbreviated |

### Council Flow (Per Cycle)

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│  PLANNING   │───▶│ DEVELOPMENT │───▶│    AUDIT    │───▶│ VALIDATION  │───▶ /close-cycle
│(8 or abbrev)│    │  (7 waves)  │    │ (3 tracks)  │    │ (5 tracks)  │
└─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘
      │                  │                  │                  │
      ▼                  ▼                  ▼                  ▼
  planning-         development-        audit-            validation-
  handoff.md        handoff.md          handoff.md        handoff.md
```

Patch and Maintenance cycles skip Audit Council. Abbreviated planning uses `/patch-planning`, `/maintenance-planning`, or `/improvement-planning`.

### Governance Modes

The framework scales governance to project size. Set automatically during `/init` or `/new-cycle` based on feature count, or override with `--mode`:

| Mode | Features | Planning | Audit | Validation |
|------|----------|----------|-------|------------|
| **Lightweight** | <8 | Combined (1 phase + 1 gate) | Abbreviated | Abbreviated |
| **Standard** | 8-25 | Full 8 phases, 3 gates | Full (3 tracks) | Full (5 tracks) |
| **Enterprise** | 25+ | Full + mandatory ADRs | Full + external scans | Full + pen testing |

### Three-Layer Architecture

```
┌──────────────────────────────────────────────────────────┐
│                       WORKFLOWS                           │
│   Process orchestrators — /commands in Antigravity IDE    │
└───────────────────────────┬──────────────────────────────┘
                            │ invoke
                            ▼
┌──────────────────────────────────────────────────────────┐
│                        AGENTS                             │
│   Role-based executors with assigned skills               │
└───────────────────────────┬──────────────────────────────┘
                            │ load
                            ▼
┌──────────────────────────────────────────────────────────┐
│                        SKILLS                             │
│   Passive knowledge modules — techniques and patterns     │
└──────────────────────────────────────────────────────────┘
```

- Workflows specify skills via `skills_required` frontmatter (max 7 per workflow)
- Skills are loaded by intent matching — you don't manually load them
- Rules in `.agent/rules/` are always active at their priority level

### Multi-Run System

For large projects, Development work is automatically divided into manageable runs (max 15 AIOUs per run, 45 effort units per run). Planning always executes as a single pass.

```
/dev-scope-analysis → Creates run-tracker.md
         ↓
┌────────────────────────────────────────────────┐
│ Run 1: AIOUs A-J       │ Run 2: AIOUs K-T      │
│ Waves 0-6 execute      │ Waves 0-6 execute     │
│ Gate I8 per run        │ Gate I8 per run       │
└────────────────────────────────────────────────┘
         ↓
Final consolidation → development-handoff.md
```

---

## Glossary

| Term | Definition |
|------|-----------|
| **AIOU** | **AI-Implementable Output Unit** — A discrete, testable unit of work decomposed from a feature. Each has acceptance criteria, a size estimate (XS-XL), a wave assignment (0-6), and dependencies. |
| **Council** | A major phase of the SDLC (Planning, Development, Audit, Validation), each with specialized agents and workflows. |
| **Wave** | A sequential development stage (0-6) within Development Council, ordered by dependency. |
| **Gate** | A blocking quality checkpoint — all criteria must pass before progression. |
| **Run** | A subset of AIOUs processed together in multi-run mode to prevent context overflow. |
| **RARV** | **Reason-Act-Reflect-Verify** — A decision cycle applied before significant actions. |
| **Handoff** | A formal document transferring work between councils, validated against a schema. |

---

## Workflow Execution Order

### Utility Workflows (Anytime)

| Command | Purpose |
|---------|---------|
| `/status` | View current project status and cycle info |
| `/continue` | Auto-advance through phases (pauses at gates and council transitions) |
| `/recover` | Recover from interrupted sessions |
| `/validate-framework` | Check framework integrity |

### 0. Project Setup & Cycle Management

| Command | Purpose |
|---------|---------|
| `/init` | Initialize new project (creates first cycle) |
| `/adopt` | Onboard existing codebase to framework |
| `/new-cycle` | Start a new development cycle |
| `/close-cycle` | Archive completed cycle, extract learnings |

### 1. Planning Council

**Full/Feature cycles:**

| Order | Command | Purpose |
|-------|---------|---------|
| 1 | `/planning-start` | Enter Planning Council |
| 2 | `/planning-discover` | Phase 1: Discovery |
| 3 | `/planning-phase-1-5` | Phase 1.5: Deliberation |
| 4 | `/planning-gate-1-5` | **GATE 1.5** — Feature Completeness |
| 5 | `/planning-phase-2` | Phase 2: Architecture |
| 6 | `/planning-phase-3` | Phase 3: Features |
| 7 | `/planning-phase-3-5` | Phase 3.5: AIOU Decomposition |
| 8 | `/planning-gate-3-5` | **GATE 3.5** |
| 9 | `/planning-supporting-specs` | Phases 4-7: Security, Testing, Infra, Sprint |
| 10 | `/planning-phase-8` | Phase 8: Launch Ready |
| 11 | `/planning-gate-8` | **GATE 8** — Planning complete |

**Abbreviated cycles:**

| Cycle Type | Command | Purpose |
|------------|---------|---------|
| Patch | `/patch-planning` | Analyze defects, create fix AIOUs |
| Maintenance | `/maintenance-planning` | Analyze updates, create maintenance AIOUs |
| Improvement | `/improvement-planning` | Analyze improvements, create behavioral contracts |

### 2. Development Council (Waves 0-6)

**Scope analysis (once):**

| Command | Purpose |
|---------|---------|
| `/dev-scope-analysis` | Analyze AIOU scope, create run tracker |

**Per-run waves (repeat for each run in multi-run mode):**

| Order | Command | Purpose |
|-------|---------|---------|
| 1 | `/dev-start` | Enter Development Council / Resume run |
| 2 | `/dev-wave-1` | Waves 0-1: Types & Utilities (combined) |
| 3 | `/dev-wave-2` | Wave 2: Data Layer |
| 4 | `/dev-wave-3` | Wave 3: Services |
| 5 | `/dev-wave-4` | Wave 4: API Layer |
| 6 | `/dev-gate-i4` | **GATE I4** — Services verified |
| 7 | `/dev-ui-research` | UI-R: Design research (once, after first Gate I4) |
| 8 | `/dev-ui-design-plan` | UI-P: Design plan (once, after UI-R) |
| 9 | `/dev-wave5-start` | Wave 5: UI Components |
| 10 | `/dev-ui-verify` | UI-V: Wiring verification (per run, after Wave 5) |
| 11 | `/dev-wave-6` | Wave 6: Integration |
| 12 | `/dev-gate-i8` | **GATE I8** — Run complete |
| 13 | `/dev-complete` | Mark Development complete (after all runs) |

> Waves 0 and 1 are combined into `/dev-wave-1` because Types and Utilities are tightly coupled.

**UI design phases (frontend projects only — once globally, between Gate I4 and Wave 5):**

| Phase | Command | Purpose |
|-------|---------|---------|
| UI-R | `/dev-ui-research` | Research design inspiration (Dribbble, Spline, Stitch, competitive analysis) |
| UI-P | `/dev-ui-design-plan` | Hierarchical route tree, page layouts, navigation architecture, feature interaction maps, CRUD completeness matrix, interactive element inventory |
| UI-V | `/dev-ui-verify` | Verify all routes render, all buttons wired through 4 layers, all CRUD operations work |

**UI maintenance workflows (existing projects, as needed):**

| Workflow | Command | Purpose |
|----------|---------|---------|
| UI Audit | `/dev-ui-audit` | Find and fill gaps (6 phases: scan, target, gaps, plan, fix, verify) |
| UI Polish | `/dev-ui-polish` | Remove AI slop, replace with distinctive design (6 phases) |
| UI Retheme | `/dev-ui-retheme` | New visual theme, same functionality (5 phases) |
| UI Redesign | `/dev-ui-redesign` | Full UI restart (archives and rebuilds) |

Each maintenance workflow has individually invocable phases. Run the orchestrator to auto-detect progress, or run phases manually.

### 3. Audit Council

| Order | Command | Purpose |
|-------|---------|---------|
| 1 | `/audit-start` | Enter Audit Council (includes T1: Inventory) |
| 2 | `/audit-t2` | T2: Functional Testing |
| 3 | `/audit-t3` | T3: GUI Analysis |
| 4 | `/audit-gate-t3` | **GATE T3** |
| 5 | `/audit-t4` | T4: Integration Testing |
| 6 | `/audit-t5` | T5: Performance & Security |
| 7 | `/audit-a1` | A1: Purpose Alignment |
| 8 | `/audit-a2` | A2: Completeness |
| 9 | `/audit-gate-a2` | **GATE A2** |
| 10 | `/audit-a3` | A3: Quality Assessment |
| 11 | `/audit-gate-a3` | **GATE A3** |
| 12 | `/audit-e1` | E1: Opportunity Discovery (recommended) |
| 13 | `/audit-e2` | E2: Creative Ideation (recommended) |
| 14 | `/audit-e3` | E3: Proposals (recommended) |
| 15 | `/audit-complete` | Mark Audit complete |

> Enhancement tracks (E1-E3) are recommended. To skip: `/audit-e1 --skip` creates a minimal report. Gate S2 accepts "Enhancement: Skipped with justification" as a PASS.

### 4. Validation Council

| Order | Command | Purpose |
|-------|---------|---------|
| 1 | `/validate-start` | Enter Validation Council (includes V1) |
| 2 | `/validate-v2` | V2: Gap Analysis |
| 3 | `/validate-v3` | V3: Completeness Assessment |
| 4 | `/validate-v4` | V4: Prerequisite Verification |
| 5 | `/validate-v5` | V5: Correction Planning |
| 6 | `/validate-gate-v5` | **GATE V5** |
| 7 | `/validate-c1` | C1: Targeted Corrections |
| 8 | `/validate-c2` | C2: Edge Cases |
| 9 | `/validate-c3` | C3: Verification Testing |
| 10 | `/validate-c4` | C4: Regression Validation |
| 11 | `/validate-gate-c4` | **GATE C4** |
| 12 | `/validate-p1` | P1: Operational Assessment |
| 13 | `/validate-p2` | P2: Failure Mode Analysis |
| 14 | `/validate-p3` | P3: Performance Optimization |
| 15 | `/validate-p4` | P4: Security Hardening |
| 16 | `/validate-gate-p4` | **GATE P4** |
| 17 | `/validate-e1` | E1: Feature Richness |
| 18 | `/validate-e2` | E2: Innovation Opportunities |
| 19 | `/validate-e3` | E3: Enhancement Implementation |
| 20 | `/validate-e4` | E4: UX Polish |
| 21 | `/validate-gate-e4` | **GATE E4** |
| 22 | `/validate-s1` | S1: Documentation Update |
| 23 | `/validate-s2` | S2: Release Readiness |
| 24 | `/validate-gate-s2` | **FINAL GATE** |
| 25 | `/validate-complete` | Cycle complete — run `/close-cycle` |

### Helper Workflows

| Command | Purpose |
|---------|---------|
| `/brainstorm` | Generate ideas |
| `/debug` | Debug issues |
| `/deploy` | Deploy application |
| `/test` | Run tests |
| `/council-switch` | Switch between councils |
| `/planning-adr` | Create Architecture Decision Record |
| `/dev-scope-analysis` | Analyze development scope, create run tracker |
| `/dev-test` | Run development tests |
| `/dev-build` | Build application |
| `/dev-verify-feature` | Verify complete feature implementation |
| `/dev-wave5-classify` | Classify Wave 5 AIOUs for model routing |
| `/dev-wave5-status` | Check Wave 5 progress |
| `/audit-defect` | Log a defect |
| `/validate-correct` | Apply a correction |

---

## Quality Gates

Gates are **blocking checkpoints**. A failed gate means STOP — fix the issue before proceeding.

| Gate | Council | What It Checks |
|------|---------|----------------|
| **1.5** | Planning | All features identified, anti-truncation verified |
| **3.5** | Planning | All features decomposed into AIOUs |
| **8** | Planning | All phases complete, no TBD items |
| **I4** | Development | Services complete, >80% coverage (per run) |
| **I8** | Development | All tests pass, build succeeds (per run) |
| **T3** | Audit | GUI analysis complete |
| **A2** | Audit | All features tested |
| **A3** | Audit | Quality scorecard generated |
| **V5** | Validation | Correction plan complete |
| **C4** | Validation | All corrections verified |
| **P4** | Validation | Security hardened |
| **E4** | Validation | UX polished |
| **S2** | Validation | **RELEASE READY** |

Gate 1.5 is critical for preventing feature truncation. It requires an anti-truncation declaration before proceeding to architecture.

---

## Integrity Rules

The framework enforces prohibition rules to prevent AI corner-cutting:

| Rule | Prohibition |
|------|-------------|
| PRH-001 | Unauthorized feature truncation |
| PRH-002 | Test manipulation to achieve passing |
| PRH-003 | Service/component disabling to bypass errors |
| PRH-004 | False attribution to "pre-existing code" |
| PRH-005 | Premature completion claims without verification |
| PRH-006 | Scope reduction without authorization |
| PRH-007 | Unilateral scope decisions (no MoSCoW, no priority categorization without user approval) |
| PRH-008 | Feature simplification ("basic version" when full spec exists) |
| PRH-009 | Connectivity omission (skipping cross-feature integration) |

---

## Rule Priority

| Priority | Source | Scope |
|----------|--------|-------|
| **P0** | `UNIVERSAL-RULES.md` | Always active |
| **P0** | `INTEGRITY-RULES.md` | Always active |
| **P1** | Council rules (e.g., `council-planning.md`) | When council active |
| **P2** | Workflow instructions | Current task |
| **P3** | Skill guidelines | When skill loaded |

When instructions conflict, higher priority wins.

---

## Frontend UI Development

The framework treats frontend UI as a distinct, multi-phase discipline — not an afterthought.

### New Project UI Flow

```
Gate I4 PASS → UI-R (research) → UI-P (design plan) → Wave 5 (implement) → UI-V (verify) → Wave 6
```

1. **`/dev-ui-research`** — Research design inspiration. Produces `ui-design-research.md`.
2. **`/dev-ui-design-plan`** — Creates hierarchical route tree, page layouts, feature interaction maps, CRUD completeness matrix, interactive element inventory, navigation architecture.
3. **Wave 5** — Implementation guided by design plan. Every element must be implemented through 4 layers: Render → Trigger → Response → Completion.
4. **`/dev-ui-verify`** — Systematic verification of every route, interaction flow, CRUD operation.

### The 4-Layer Interaction Depth Rule

Every interactive element must be complete through all 4 layers:

| Layer | What | Example: Actions Menu |
|-------|------|----------------------|
| **Render** | Element appears on screen | Three-dots icon shows |
| **Trigger** | Handler fires on interaction | Click opens dropdown |
| **Response** | Correct UI effect produced | Menu shows View/Edit/Delete items |
| **Completion** | Action resolves end-to-end | "Delete" → confirm → API call → row removed → toast |

Elements with only Layer 1 (visible but non-functional) are flagged as CRITICAL defects.

### Design Quality Enforcement

- **Banned**: Inter, Arial, Roboto, system-ui fonts; purple gradients; bento grids as default; "Orchestrate"/"Empower" copy
- **Required**: Distinctive typography, context-derived colors, purposeful motion, unique layouts
- **Verified at**: Gate I4, UI-V, Gate I8

---

## Directory Structure (After `/init`)

After running `/init`, your project will have this structure:

```
your-project/
├── .agent/                          # Framework (installed)
│   ├── agents/
│   ├── rules/
│   │   ├── UNIVERSAL-RULES.md       # P0: Always active
│   │   ├── INTEGRITY-RULES.md       # P0: Anti-corner-cutting
│   │   └── council-*.md             # P1: Council-specific
│   ├── skills/                      # ~236 skill modules
│   └── workflows/                   # ~166 workflow files
│
├── .context/                        # Auto-injected context (installed)
├── .reference/                      # On-demand reference (installed)
├── templates/                       # Initialization templates (installed)
├── assets/                          # Design system fonts (installed)
├── config.yml                       # Framework config (installed, edit this)
├── ARCHITECTURE.md                  # Architecture overview (installed)
│
├── project-manifest.md              # Persistent project identity (created by /init)
├── project-context.md               # Current cycle state (created by /init)
├── progress.md                      # Session history (created by /init)
│
├── council-state/                   # Per-cycle council progress (created by /init)
│   ├── planning/
│   ├── development/
│   ├── audit/
│   └── validation/
│
├── handoffs/                        # Council transition docs (created by /init)
├── specs/                           # Specifications (created by /init)
│   ├── features/
│   ├── aious/
│   └── adrs/
│
└── .cycles/                         # Archived cycle state (created by /init)
```

---

## Configuration

Edit `config.yml` after installation to customize:

- **`project_type`**: `web-app` | `cli-tool` | `library` | `api-service` | `ml-pipeline` | `mobile-app`
- **`governance_mode`**: `lightweight` | `standard` | `enterprise` (auto-set by feature count)
- **`quality.test_coverage`**: Unit (default 80%) and integration (default 70%) thresholds
- **`development.max_aious_per_run`**: Max AIOUs per run (default 15)
- **`development.tdd_default`**: TDD enforcement (default true)
- **`councils.*.models`**: Model assignments for each council phase

See `.context/project-presets.md` for per-project-type wave presets and verification layers.

---

## Supported Project Types

| Type | Wave Presets | Verification Layers |
|------|-------------|-------------------|
| `web-app` | Full stack (Types → Data → Services → API → UI → Integration) | 8 layers (UI through Restart) |
| `cli-tool` | CLI-focused (Types → Core → Commands → Integration) | 5 layers |
| `library` | Library-focused (Types → Core → API surface → Integration) | 5 layers |
| `api-service` | API-focused (Types → Data → Services → API → Integration) | 6 layers |
| `ml-pipeline` | ML-focused (Types → Data → Training → Evaluation → Serving) | 6 layers |
| `mobile-app` | Mobile-focused (Types → Data → Services → UI → Integration) | 7 layers |

---

## Key Features

**Lifecycle & Governance:**
- Iterative cycle system with 5 cycle types
- Governance scaling (Lightweight / Standard / Enterprise)
- Multi-run system for large projects
- 13 blocking quality gates
- 9 integrity prohibition rules (PRH-001 through PRH-009)

**Frontend UI Development:**
- Dedicated design research → planning → implementation → verification pipeline
- Feature interaction maps tracing every user action trigger → completion
- CRUD completeness matrix for every data entity
- 4-layer interaction depth verification
- Anti-slop enforcement (banned fonts, patterns, generic copy)
- UI maintenance workflows (audit, polish, retheme, redesign)

**Quality & Verification:**
- Test depth: happy path + error path + edge case per AIOU and per feature
- API response matrix for all endpoints
- Security test verification for every threat-model mitigation
- Cross-feature connectivity verification
- Performance load model (concurrent, not single-user)
- Adversarial plan review at gates

**Operational:**
- Context health protocol (checkpoints every 3 AIOUs)
- Session summary protocol
- Pre-commit secrets scanning
- RARV decision cycle (Reason-Act-Reflect-Verify)
- 8-layer verification stack
- Session recovery (`/recover`)

---

## Changelog

### 3.1.0 — UI Development & Quality Depth

- Added UI Design Phase System (`/dev-ui-research`, `/dev-ui-design-plan`, `/dev-ui-verify`)
- Added UI maintenance workflows (`/dev-ui-audit`, `/dev-ui-polish`, `/dev-ui-retheme`, `/dev-ui-redesign`)
- Added quality depth enforcement across all councils (AIOU criteria testability, API response matrix, test assertion quality, security test verification, connectivity verification depth, performance load model, adversarial plan review)
- Added operational improvements (context health protocol, verification loops, pre-commit secrets scanning, session summary protocol)
- Updated gates: I4, I8, 3.5, A2

### 3.0.0 — Iterative Lifecycle

- Added cycle system (Full, Feature, Patch, Maintenance, Improvement)
- Added `/new-cycle`, `/close-cycle`, `/adopt` workflows
- Added abbreviated planning (`/patch-planning`, `/maintenance-planning`, `/improvement-planning`)
- Added `project-manifest.md` persistent identity and `.cycles/` archive

### 2.3.0 — Multi-Run & Integrity

- Added multi-run system for Development Council
- Added Gate 1.5 (Feature Completeness) with anti-truncation declaration
- Added `INTEGRITY-RULES.md` with prohibition rules PRH-001 through PRH-006

### 2.2.0 — Cognitive Compatibility

- Added explicit skill loading from workflow frontmatter
- Added context budget tracking, circular reference prevention, handoff validation
- Created `/validate-framework` workflow and centralized error catalog

---

## License

MIT

---

## Contributing

Contributions are welcome. Please open an issue to discuss proposed changes before submitting a pull request.
