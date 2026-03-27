# Phase Guide

Complete reference for all councils, phases, and gates.

## Gate Verification

**IMPORTANT**: All gates use binary (PASS/FAIL) criteria.

See `.context/gate-criteria.md` for:
- Exact tests for each criterion
- Checklist templates for each gate
- Gate failure protocol

## Workflow Dependencies

**IMPORTANT**: Phases have explicit prerequisites. See `.reference/workflow-dependencies.md`.

**Key Rules**:
1. A phase cannot start until prerequisites are complete
2. Gates block ALL subsequent phases until passed
3. In Audit Council: Testing phases (T1-T5) must complete before Analysis phases (A1-A3)
4. In Validation Council: Phase groups are sequential, not parallel

**Before starting any phase**: Check `.reference/workflow-dependencies.md` for prerequisites.

---

## Planning Council

**Entry**: `/planning-start`
**Exit**: `/planning-gate-8` → produces `planning-handoff.md`
**Next**: Development Council

### Phases

| Phase | Name | Description | Output | Skills |
|-------|------|-------------|--------|--------|
| 1 | Discovery | Gather requirements, understand problem | idea-intake.md | requirements-engineering, brainstorming |
| 1.5 | Deliberation | Evaluate trade-offs, scope MVP | feature-candidates.md | feature-deliberation, risk-assessment |
| **Gate 1.5** | **Feature Completeness** | **GATE** - Verify ALL features identified | — | verification-testing |
| 2 | Architecture | Design system structure | ADR documents | architecture, plan-writing |
| 3 | Features | Detail feature specifications | FEAT-XXX specs | requirements-engineering, api-patterns |
| **3.5** | **AIOU Decomposition** | Break into implementable units | AIOU specs | aiou-decomposition |
| 4-7 | Supporting Specs | Security, testing, infra, sprint | All supporting specs | See sub-phases A-D |
| **8** | **Launch Ready** | Final review | planning-handoff.md | documentation-standards |

### Gates

**Gate 1.5 (Feature Completeness)**
- [ ] ALL features from product concept identified
- [ ] Anti-truncation declaration signed
- [ ] Feature count verified
- [ ] No features silently omitted
- [ ] feature-candidates.md generated

**Gate 3.5 (AIOU Decomposition)**
- [ ] All features decomposed into AIOUs
- [ ] Each AIOU has acceptance criteria
- [ ] Each AIOU sized (XS/S/M/L)
- [ ] Waves assigned (0-6)
- [ ] Dependencies mapped
- [ ] No circular dependencies

**Gate 8 (Launch Ready)**
- [ ] All phases complete
- [ ] No TBD items
- [ ] Security reviewed
- [ ] planning-handoff.md generated

---

## Development Council

**Entry**: `/dev-start` (requires planning-handoff.md)
**Exit**: `/dev-gate-i8` → produces `development-handoff.md`
**Next**: Audit Council

### Multi-Run Mode

For large projects (many AIOUs), development can be divided into runs:
- `/dev-scope-analysis` divides AIOUs into runs based on effort
- All waves (0-6) execute PER RUN (only current run's AIOUs)
- Run tracker: `council-state/development/run-tracker.md`
- Features should stay together across their AIOUs

### Waves

| Wave | Name | Description | Dependencies | Skills |
|------|------|-------------|--------------|--------|
| 0 | Types & Interfaces | Foundation types | None | typescript-expert, clean-code |
| 1 | Utilities | Helper functions | Wave 0 | clean-code, error-handling |
| 2 | Data Layer | Database, repositories | Waves 0-1 | database-design, prisma-expert |
| 3 | Services | Business logic | Waves 0-2 | api-patterns, integration-patterns |
| **4** | **API Layer** | Endpoints | Waves 0-3 | api-design, security-planning |
| 5 | UI Components | Frontend | Waves 0-4 | react-design-patterns, frontend-design |
| **6** | **Integration** | Full assembly | All waves | integration-patterns, testing-patterns |

### Gates

**Gate I4 (Services Complete)**
- [ ] All types compile
- [ ] Services have >80% coverage
- [ ] No critical vulnerabilities
- [ ] API contracts match specs
- [ ] All AIOUs **in current run** through Wave 4 complete
- [ ] Run tracker updated (if multi-run)

**Gate I8 (Pre-Deployment)**
- [ ] All tests pass
- [ ] Coverage >80%
- [ ] E2E critical paths tested
- [ ] Performance acceptable
- [ ] development-handoff.md generated
- [ ] Run completion verified (if multi-run)
- [ ] Final run: Global integrity check passed

---

## Audit Council

**Entry**: `/audit-start` (requires development-handoff.md)
**Exit**: `/audit-gate-a3` → produces `audit-handoff.md`, `defect-log.md`
**Next**: Validation Council

### Phase Groups (Sequential Execution)

**CRITICAL: These are SEQUENTIAL phase groups, not parallel tracks.**

Execution Order:
1. **Testing (T1-T5)** - MUST complete entirely before Analysis starts
2. **Analysis (A1-A3)** - REQUIRES T5 complete; A1 cannot start until T5 done
3. **Enhancement (E1-E3)** - OPTIONAL; can start after A3 gate passes

#### Phase Group 1: Testing (T1-T5) - MUST COMPLETE FIRST

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| T1 | Inventory | Catalog features, screens | audit-orchestration, navigation-flow |
| T2 | Functional Testing | Test each feature | functional-testing, edge-case-discovery |
| **T3** | **GUI Analysis** | Navigation, usability, accessibility | usability-audit, accessibility-testing |
| T4 | Integration Testing | Cross-feature tests | integration-testing |
| T5 | Performance & Security | Non-functional testing | performance-testing, security-testing |

#### Phase Group 2: Analysis (A1-A3) - REQUIRES T5 COMPLETE

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| A1 | Purpose Alignment | Features vs stated purpose | purpose-alignment, critical-analysis |
| **A2** | **Completeness** | Gap analysis | gap-analysis, completeness-matrix |
| **A3** | **Quality Assessment** | Generate scorecard | systematic-evaluation |

#### Phase Group 3: Enhancement (E1-E3) - OPTIONAL

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| E1 | Opportunity Discovery | Find improvements | feature-ideation |
| E2 | Creative Ideation | Generate ideas | creative-ideation, brainstorming |
| E3 | Proposals | Document proposals | innovation-ideation |

**Impact of Skipping Enhancement Phases**:

| If You Skip | Impact | Handoff Handling |
|-------------|--------|------------------|
| E1-E3 entirely | No enhancement proposals generated | Set `enhancement-log.md` to "Enhancement phase skipped per project decision" |
| E1 only | No systematic opportunity discovery | Document decision, proceed to E2 with ad-hoc ideas OR skip E2-E3 |
| E2-E3 | Ideas discovered but not formalized | Document raw ideas in audit-handoff.md "Future Considerations" section |

**When to Skip Enhancement**:
- Time-critical releases (document why in audit-handoff.md)
- MVP scope (enhancements deferred to post-launch)
- User explicitly requests skip

**When NOT to Skip Enhancement**:
- First major release (should consider UX improvements)
- User hasn't explicitly said to skip
- Quality scorecard shows UX issues

### Gates

**Gate T3 (GUI Analysis)**
- [ ] Navigation mapped
- [ ] Usability audit complete
- [ ] Accessibility tested (WCAG 2.2 AA)
- [ ] Design quality assessed (anti-slop compliance, token consistency)

**Gate A2 (Completeness)**
- [ ] All features tested
- [ ] All P0/P1 defects logged with screenshots

**Gate A3 (Quality Assessment)**
- [ ] Quality scorecard completed
- [ ] audit-handoff.md generated
- [ ] defect-log.md generated

---

## Validation Council

**Entry**: `/validate-start` (requires audit-handoff.md, defect-log.md)
**Exit**: `/validate-gate-s2` → produces `validation-handoff.md`
**Next**: RELEASE

### Phase Groups (Sequential Execution)

**CRITICAL: These are SEQUENTIAL phase groups, not parallel tracks.**

Execution Order:
1. **Validation (V1-V5)** → 2. **Correction (C1-C4)** → 3. **Production (P1-P4)** → 4. **Enhancement (E1-E4)** → 5. **Synthesis (S1-S2)**

#### Phase Group 1: Validation (V1-V5)

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| V1 | Intent Extraction | Document what features should do | intent-extraction, multi-lens-analysis |
| V2 | Gap Analysis | Identify gaps | gap-detection |
| V3 | Completeness Assessment | Verify coverage | completeness-matrix |
| V4 | Prerequisite Verification | Check dependencies | prerequisite-analysis |
| **V5** | **Correction Planning** | Plan all fixes | correction-planning |

#### Phase Group 2: Correction (C1-C4)

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| C1 | Targeted Corrections | Fix defects | targeted-correction, systematic-debugging |
| C2 | Edge Cases | Handle edge cases | edge-case-handling |
| C3 | Verification Testing | Verify fixes | verification-testing, runtime-verification |
| **C4** | **Regression Validation** | Ensure no regressions | regression-validation |

#### Phase Group 3: Production (P1-P4)

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| P1 | Operational Assessment | Ops readiness | operational-assessment |
| P2 | Failure Mode Analysis | Identify failure modes | error-handling |
| P3 | Performance Optimization | Optimize performance | performance-optimization |
| **P4** | **Security Hardening** | OWASP hardening | security-hardening |

#### Phase Group 4: Enhancement (E1-E4)

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| E1 | Feature Richness | Evaluate richness | feature-richness |
| E2 | Innovation Opportunities | Find innovations | innovation-ideation |
| E3 | Enhancement Implementation | Implement enhancements | clean-code |
| **E4** | **UX Polish** | Final UX polish | ux-polish |

#### Phase Group 5: Synthesis (S1-S2)

| Phase | Name | Description | Skills |
|-------|------|-------------|--------|
| S1 | Documentation Update | Update all docs | documentation-update |
| **S2** | **Release Readiness** | Final certification | release-readiness |

### Gates

**Gate V5**: Correction plan complete
**Gate C4**: All corrections verified, no regressions
**Gate P4**: Production hardened, security verified
**Gate E4**: Enhancements complete, UX polished
**Gate S2**: RELEASE READY

---

## Correction Protocol (Validation Council)

**References**:
- `.reference/eight-layer-verification.md` - Complete verification procedures
- `.reference/screenshot-capture-guide.md` - Screenshot capture instructions

### Before/After Required
1. Screenshot BEFORE (issue visible)
2. Apply fix
3. Screenshot AFTER (issue resolved)
4. Write verification test
5. Run 8-layer verification (see below)

### 8-Layer Runtime Verification

| Layer | Verify | Evidence |
|-------|--------|----------|
| L1: UI | Element renders correctly | Screenshot |
| L2: Event | Handler fires on trigger | Test/log |
| L3: Frontend | State updates correctly | Test/devtools |
| L4: API/IPC | Request/response correct | Network tab/test |
| L5: Backend | Handler processes | Server log/test |
| L6: Service | Business logic executes | Unit test |
| L7: Persist | Data saved correctly | DB query/test |
| L8: Restart | Data survives restart | Before/after screenshots |

**Layer Applicability Decision Table**:

| Fix Type | How to Identify | Layers Required |
|----------|-----------------|-----------------|
| **UI-only** | Change is purely visual: CSS, text content, layout, no JS logic | L1 only |
| **Frontend logic** | Change involves JS/React state, event handlers, client-side validation | L1, L2, L3 |
| **API integration** | Change involves API calls, request/response handling, network communication | L1, L2, L3, L4, L5 |
| **Data persistence** | Change affects what gets saved to database, storage, or files | L1, L2, L3, L4, L5, L6, L7 |
| **Full stack** | Change touches multiple layers OR you're unsure | ALL 8 layers |

**Decision Process**:
1. What file types are you changing? (CSS only = UI-only; JS + API = API integration)
2. Does the change affect data that is saved? (Yes = Data persistence minimum)
3. Does the change involve backend code? (Yes = at least L1-L5)
4. Are you unsure? → Use ALL 8 layers

**Default**: If classification is unclear, verify ALL 8 layers. Over-verification is safer than under-verification.

**NO CORRECTION COMPLETE WITHOUT**:
- [ ] Before screenshot
- [ ] After screenshot
- [ ] All applicable layers verified
- [ ] Evidence documented

See `.reference/eight-layer-verification.md` for detailed procedures per layer.
