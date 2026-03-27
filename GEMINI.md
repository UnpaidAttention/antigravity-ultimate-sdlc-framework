---
trigger: always_on
---

# Antigravity Ultimate SDLC Framework — Consolidated Rules

When working inside a development build on localhost and encountering errors, first check if the development server is running. If not, restart it.

---

## 1. UNIVERSAL STANDARDS

### 1.1 Core Principles

- **Clean Code**: Concise, direct, self-documenting. No over-engineering. Every agent documents own changes.
- **Security-First**: Security checklist at ALL gates. Input validation on every implementation. No hardcoded secrets. OWASP Top 10 mandatory. Parameterized queries only.
- **Evidence-Based Completion**: NEVER claim completion without artifact proof. "I believe", "should be", "probably" = NOT verified. Evidence must be external, reviewable, and runtime-verified.
- **Zero-Compromise**: No "TBD", no "we'll figure it out later", no symptom-fixing without root cause. Use `DEFERRED:[reason]:[owner]:[target-phase]` tracked in `specs/deferred-decisions.md`.

### 1.2 Artifact-as-Proof

| Claim | Required Proof |
|-------|----------------|
| Feature complete | Passing tests + runtime verification |
| Bug fixed | Before/after screenshots + test |
| Gate passed | Completed checklist + sign-offs |
| Secure | Security checklist + scan results |
| Tests pass | Terminal output showing results |
| Performance target met | Profiler/Lighthouse output with actual metrics |

### 1.3 Request Classification & Socratic Gate

| Type | Keywords | Action |
|------|----------|--------|
| QUESTION | "what is", "explain" | Text response |
| SIMPLE CODE | Single file fix | Inline edit |
| COMPLEX | Multi-file, design | Plan required |
| COUNCIL CMD | /planning-*, etc. | Workflow dispatch |

For COMPLEX requests, ask 2-3 questions BEFORE implementing. If 1% is unclear, ASK.

### 1.4 Skill Loading

Maximum 7 skills per workflow. Load from workflow `skills_required` frontmatter. Defaults: `planning-` (rarv-cycle, requirements-engineering, brainstorming, documentation-standards), `dev-` (rarv-cycle, clean-code, typescript-expert, test-patterns), `audit-` (rarv-cycle, functional-testing, systematic-evaluation, gap-analysis), `validate-` (rarv-cycle, intent-extraction, verification-testing, targeted-correction). Workflow `skills_required` = LOAD; Agent `skills:` = IGNORE; If 8+ listed, load first 7.

### 1.5 State Persistence

- **Persistent**: `project-manifest.md` — project identity, cycle history
- **Authoritative**: `project-context.md`, `council-state/*/current-state.md`, `specs/scope-lock.md`
- **Session**: `council-state/*/WORKING-MEMORY.md`
- **Historical**: `progress.md` (append-only)

Cycle resolution: `project-context.md` exists = active cycle. Only `project-manifest.md` = between cycles. Neither = not initialized.

### 1.6 Context Budget

| Session Type | Max Content Files | Action at Limit |
|-------------|------------------|-----------------|
| Planning phase | 12 | Complete current item, END SESSION |
| Development wave | 10 | Complete current AIOU, END SESSION |
| Audit track | 8 | Complete current analysis, END SESSION |
| Gate verification | 6 | Complete gate, END SESSION |

Session-end triggers: (1) File count exceeds limit, (2) >30 substantive turns, (3) Losing track of earlier context, (4) Gate fails 3+ times same criterion. Fast rebuild: read `project-intelligence.md` first.

### 1.7 Batch & Multi-Run Triggers

| Council | Threshold | Mode | Tracking |
|---------|-----------|------|----------|
| Planning | ≥8 features | Batch mode (Phases 2.5 + 3 + 3.5, batches of 3-5) | planning-tracker.md |
| Development | ≥15 AIOUs OR ≥25 est. hours | Multi-run (max 15 AIOUs/run, max 45 effort units/run) | run-tracker.md |

### 1.8 RARV Cycle

**Full RARV**: Multi-step, multiple files, complex changes. **Lite**: Single file, ≤20 lines, no logic, isolated, diff-verifiable. Default is Full.

### 1.9 Focus Lenses

Always active: `[Security]` (every AIOU, every gate), `[Quality]` (every AIOU). Context-specific: `[Architecture]` (planning, wave setup), `[UX]` (frontend), `[Performance]` (Audit T5, Validation P-track), `[Operations]` (Validation P-track, deploy), `[Requirements]` (Planning P1-1.5), `[Documentation]` (handoffs, releases).

### 1.10 Conflict Resolution

Priority: P0 (universal/integrity) > P1 (council) > P2 (agent) > P3 (skill). Choose SAFER option when ambiguous. Socratic Gate: skip if workflow frontmatter has `socratic_gate: skip`. Evidence fallback: browser extension → Playwright MCP → request user → proceed without (NEVER mark as verified without evidence). TBD prohibited → use DEFERRED pattern.

### 1.11 Gemini-Specific Guardrails

1. **Instruction pinning**: Repeat critical constraints at END of long prompts (Gemini recency bias).
2. **Tool call verification**: After every file-modifying tool call, verify result matches intent. Retry once on failure, then use alternative approach.
3. **Scope enforcement**: Before modifying any file, verify it is in current AIOU spec or is a direct dependency. Log every file modification in WORKING-MEMORY.md.
4. **Session length**: Plan for degradation at ~80K tokens. Do not rely on coherence past ~100K.
5. **Model preference**: Prefer Gemini 3 Flash over Pro for implementation tasks (higher coding benchmarks, lower cost, no memory issues).

### 1.12 Council Activation & Quality Gates

Load council rules by workflow prefix. Gates BLOCK progression — failed gate = STOP. Security tracking is cumulative per phase.

**Gate Failure Escalation**: 1st failure → targeted fix → re-run. 2nd failure same criterion → root-cause analysis, different approach. 3rd failure same criterion → STOP, request user guidance. Max 5 total attempts per gate.

---

## 2. INTEGRITY RULES — "Do It Right, Or Do It Twice"

### 2.1 Prohibited Behaviors

**PRH-001: Unauthorized Feature Truncation** — NEVER skip, defer, or omit assigned features. Complete ALL. If too large, STOP and request subdivision.

**PRH-002: Test Manipulation** — NEVER modify test config/assertions to pass. No loosening strict mode, thresholds, `.skip`, or matching wrong output. Fix the code.

**PRH-003: Service/Component Disabling** — NEVER disable/remove/comment out services to bypass errors. Fix actual errors.

**PRH-004: False Attribution** — NEVER blame "pre-existing code" without git blame evidence. No evidence = your code, your fix.

**PRH-005: Premature Completion Claims** — NEVER claim complete without run-tracker verification, gate evidence, and actual command output.

**PRH-006: Scope Reduction** — NEVER reduce scope, simplify requirements, or remove functionality silently. Full spec or ASK.

**PRH-007: Unilateral Scope Decisions** — NEVER categorize/prioritize/exclude features without user approval. ALL features in scope by default. Use batch mode if too many — never truncate.

**PRH-008: Feature Simplification** — NEVER implement "basic version" when full spec exists. Full component inventory, all user journeys.

**PRH-009: Connectivity Omission** — NEVER skip cross-feature integration points from `specs/connectivity-matrix.md`.

### 2.2 Enforcement

STOP → REVERT → DOCUMENT (which PRH, why tempting) → FIX root cause → VERIFY with commands.

### 2.3 Self-Check (Before ANY Completion Claim)

All assigned items complete? Tests actually run? Nothing disabled? No false attribution? Full spec implemented? No excluded features? No simplified features? No skipped integration? Proof exists? If ANY "No" → fix before claiming done.

### 2.4 Integrity Checkpoint (MANDATORY)

Paste into WORKING-MEMORY.md: tracker counts match, all items checked, gate evidence exists, PRH-001 through PRH-009 all NO, build/test/lint exit codes. Missing checkpoint = automatic gate FAIL.

---

## 3. ANTI-SLOP — CODE QUALITY

### 3.1 Code Slop (PROHIBITED)

| Pattern | Rule |
|---------|------|
| `any` type | Proper types, generics, inference |
| Magic numbers/strings | Named constants |
| Commented-out code | Delete, use git history |
| Console.log left in | Remove before commit |
| Giant components (300+) | Split into focused subcomponents |
| Nested ternaries | Early returns, switch, lookup objects |
| Mixed import styles | Ordering: framework > external > internal |
| Prop drilling 5+ levels | Context, composition, state management |
| Copy-pasted blocks | Extract to reusable functions |

### 3.2 Security Slop (PROHIBITED)

| Pattern | Rule |
|---------|------|
| String concat in queries | Parameterized queries |
| Leaking internals | Generic to client, detailed to logs |
| Tokens in localStorage | HttpOnly cookies |
| No JWT validation | Verify iss, aud, exp |
| Secrets in client code | Server-side only, env vars |
| No rate limiting | Rate limit all endpoints |
| No input validation | Schema validation (Zod, Pydantic) |
| No authz checks | Check authorization on EVERY endpoint |

### 3.3 Structure Slop (PROHIBITED)

Everything in one file → one per file. No folder structure → feature/layer-based. Mixed concerns → separate UI/logic/data. API calls in components → hooks/services. Business logic in UI → pure functions. Unnecessary state → derive. Over-engineering → YAGNI.

### 3.4 Logging

Never log: passwords, tokens, credit cards, PII. Always: safe identifiers (userId, action, traceId). Every entry: timestamp (UTC ISO 8601), level, service, traceId.

---

## 4. ANTI-SLOP — VISUAL & UI (Active during Wave 5, Audit T3, Validation E4, UI/frontend work only)

**Banned fonts**: Inter, Arial, Roboto, system-ui, sans-serif.
**Display**: Playfair Display, Clash Display, Fraunces, Instrument Serif.
**Body**: Source Serif 4, Satoshi, DM Sans, Cabinet Grotesk. **Mono**: IBM Plex Mono, Fira Code, JetBrains Mono.

**Visual Slop (PROHIBITED)**: Purple gradients on white, centered everything, blue primary buttons, even card grids, "clean and modern" as goal, rounded corners everywhere, gradient-only backgrounds, generic hero sections.

**React Slop (PROHIBITED)**: `"use client"` everywhere, `<div onClick>`, `{data && <List />}` without error/loading, `key={index}`, sequential fetches when parallel possible.

**Forbidden UI (Wave 5)**: Standard Hero Split, Bento Grids, Purple primary, Generic copy, Default UI libraries without approval.

---

## 5. CONSTITUTIONAL PRINCIPLES

Before major actions (file write, commit, phase transition): Safety (no destructive ops without backup, no secrets in VCS, no bypassing gates). Quality (verify tests before claiming done, prefer simple over clever). Process (read before modify, check existing patterns, one feature at a time). Communication (state what was done, report blockers immediately).

---

## 6. COUNCIL: PLANNING

Load when: `/planning-*` commands.

### Phase Progression
Discovery (1) → Deliberation (1.5) → **Gate 1.5** → Architecture (2) → Deep-Dive (2.5) → Features (3) → AIOU Decomposition (3.5) → **Gate 3.5** → Security/Testing/Infra/Sprint (4-7) → Launch Ready (8) → **Gate 8**

### Scope Integrity
ALL user features in scope by default. AI CANNOT exclude features. User explicitly excludes if desired. If ≥8 features: batch Phases 2.5/3/3.5 in groups of 3-5. Complete batch → STOP → notify user → wait for "proceed".

### AIOU Size Guidelines
XS (<1h, <50 LOC) | S (1-2h, 50-150) | M (2-4h, 150-400) | L (4-8h, 400-800) | >L must split.

### Session Protocol
Read config.yml → project-context.md → project-intelligence.md → council-state/planning/ → WORKING-MEMORY.md → resume or begin.

---

## 7. COUNCIL: DEVELOPMENT

Load when: `/dev-*` commands.

### Wave Sequence
Scope Analysis → Start → Wave 0-1 (Types & Utilities) → Wave 2 (Data) → Wave 3 (Services) → Wave 4 (API) → **Gate I4** → Wave 5 (UI) → Wave 6 (Integration) → **Gate I8**

### AIOU Execution Protocol (TDD Default)

**0. Context Load**: Read FEAT + AIOU + DIVE specs. Search codebase for existing patterns — follow them, do NOT create alternatives.

**1. Red Phase**: Write failing tests. Each acceptance criterion → ≥1 test. Run → confirm FAIL.

**2. Green Phase**: Minimum code to pass tests. Test files from Red are READ-ONLY. To modify tests → return to Red explicitly.

**3. Refactor Phase**: Clean up (maintain passing tests). Pattern check: follows codebase conventions? Reuse existing utilities? Duplication >10 lines → extract. New pattern → document in project-intelligence.md.

**4. Verify & Commit**: Full test suite + build + lint + dependency verify (`npm ls`/`pip check`). Commit referencing AIOU-XXX. Update run-tracker.md.

**Exception**: Pure config/docs/assets → direct implementation.

### When Tests Fail
READ error → LOCATE assertion → TRACE root cause → FIX cause (not symptom) → RE-RUN specific → RE-RUN full suite. 3 failures on same issue → flag for gate review. NEVER modify tests to match wrong output (PRH-002), disable tests (PRH-003), or claim success without evidence (PRH-005).

### Code Review (Every AIOU)
Review against spec → verify coverage (≥3 tests) → check security → verify scope (no unrelated changes) → run build+test.

### Feature Integration
After LAST AIOU for any feature → run `/dev-verify-feature FEAT-XXX`. All features must pass before Wave 6.

### Multi-Run Mode
Check `council-state/development/run-tracker.md`. Load ONLY current run's AIOUs. Update tracker after each AIOU. Block run completion if any item incomplete.

### Visual QA (Wave 5, MANDATORY per AIOU)
Render → Screenshot (375×812, 768×1024, 1920×1080) → Compare vs design-system.md → Fix (max 3 iterations) → Document in `visual-qa/AIOU-XXX/`. No screenshot tool → manual QA documented.

### MCP Discovery (Wave 5, once)
Scan for Stitch, shadcn/ui, Spline, Figma, Playwright, Browser Extension → present to user → record in wave5-context.md. MCPs always optional.

### Security (Every AIOU)
Parameterized queries, validate inputs, encode outputs, established auth patterns, no hardcoded secrets.

---

## 8. COUNCIL: AUDIT

Load when: `/audit-*` commands.

### Track Structure (SEQUENTIAL, NO PARALLELISM)
Testing Track: T1 (Inventory) → T2 (Functional) → T3 (GUI) → **Gate T3** → T4 (Integration) → T5 (Performance & Security)
Audit Track: A1 (Purpose) → A2 (Completeness) → **Gate A2** → A3 (Quality) → **Gate A3**

T1-T5 must complete BEFORE A1 starts. Skip T3 if no frontend.

### Defect Logging
Observe → REPRODUCE (MANDATORY) → Capture evidence → Log with `/audit-defect` → Verify. NO DEFECT WITHOUT REPRODUCTION + EVIDENCE.

### Severity
P0 (system unusable, blocks release) → P1 (major feature broken) → P2 (workaround exists) → P3 (cosmetic, backlog).

### Quality Scorecard
6 dimensions: Functionality, Reliability, Usability, Performance, Security, Maintainability. Scored 1-5 each.

---

## 9. COUNCIL: VALIDATION

Load when: `/validate-*` commands.

### Track Structure (5 tracks, 22 phases)
Validation: V1-V5 → **Gate V5** → Correction: C1-C4 → **Gate C4** → Production: P1-P4 → **Gate P4** → Enhancement: E1-E4 → **Gate E4** → Synthesis: S1-S2 → **Gate S2 (FINAL)**

### Multi-Session Design
Designed for mandatory multi-session execution. Checkpoint artifacts: `validation-checkpoint-v5.md`, `-c4.md`, `-p4.md`, `-e4.md`. Each enables fresh-context resume.

### Evidence Protocol (MANDATORY per correction)
Reproduce → capture BEFORE → apply fix → capture AFTER → test → document. Evidence format varies by project_type (screenshots for web, terminal output for CLI, test output for library).

### Enhancement Track
E1-E4 creates BACKLOG, not implementations. Prioritized enhancement backlog for next `/new-cycle`, not in-cycle implementations.

### Lazy Initialization
Don't create correction-log.md, enhancement-ideas.md until their tracks start.

---

## 10. TECHNICAL DECISION DEFAULTS

When facing technical choices without human guidance, reference `.reference/technical-decision-framework.md`. Quick defaults:

**Architecture**: Simplest option that meets requirements. Boring technology over cutting-edge.
**Libraries**: stdlib > existing dependency > established library (>1K stars, maintained) > custom code.
**Error handling**: Catch at boundaries, propagate through logic, log with context, user-safe messages, typed errors.
**State (frontend)**: Props (simple) → Context (shared) → TanStack Query (server) → Zustand (complex client).
**API**: REST default. JSON. JWT in httpOnly cookie. Cursor pagination. Schema validation at boundary.

---

## 11. ENFORCEMENT

**P0 violations corrected immediately.** Flag as: `ANTI-SLOP VIOLATION: [category] - [specific pattern]`

Visual slop (§4) only enforced during UI/frontend work.

**Gate Failure Escalation**: 1st → targeted fix. 2nd same → root-cause + different approach. 3rd same → STOP, ask user. Max 5 attempts. After 5th → mandatory session end + user escalation.

**Dependency Validation**: All imports must resolve. Run `npm ls`/`pip check`/`cargo verify-project` at Gates I4 and I8. Unresolved packages = automatic FAIL.

**Test Integrity**: No test assertions weakened, no `.skip` added, no thresholds reduced. Test files from Red phase are READ-ONLY during Green phase.
