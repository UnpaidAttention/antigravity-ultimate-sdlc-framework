# Wave 5 (UI Components) - Special Handling

Wave 5 focuses on frontend/UI implementation and has special requirements that differ from other development waves.

## Why Wave 5 is Different

1. **Visual-first development** - UI work benefits from visual reasoning capabilities
2. **Dedicated workflow set** - Multiple specialized workflows
3. **Model recommendation** - Gemini 3 Pro is recommended (superior visual capabilities)
4. **Design phases required** - UI Research (UI-R) and UI Design Plan (UI-P) must complete before Wave 5 begins
5. **Wiring verification** - UI-V runs after Wave 5, before Wave 6, to verify functional completeness

---

## Commands

| Command | Purpose |
|---------|---------|
| `/dev-ui-research` | UI design research (run BEFORE Wave 5) |
| `/dev-ui-design-plan` | UI design planning (run BEFORE Wave 5) |
| `/dev-wave5-start` | Begin Wave 5 (NOT `/dev-wave-5`) |
| `/dev-wave5-status` | Check Wave 5 progress |
| `/dev-wave5-next` | Get next UI AIOU to implement |
| `/dev-wave5-classify` | Classify component complexity |
| `/dev-ui-verify` | UI wiring verification (run AFTER Wave 5) |
| **UI Audit** | |
| `/dev-ui-audit` | Orchestrator — auto-detects phase, routes to next |
| `/dev-ui-audit-scan` | Phase 1: Inventory existing UI (routes, components, handlers) |
| `/dev-ui-audit-target` | Phase 2: Build target state from feature specs |
| `/dev-ui-audit-gaps` | Phase 3: Gap analysis (existing vs. target) |
| `/dev-ui-audit-plan` | Phase 4: Implementation plan for gaps (user review) |
| `/dev-ui-audit-fix` | Phase 5: Implement gaps (add code, wire components) |
| `/dev-ui-audit-verify` | Phase 6: Verify all gaps closed |
| **UI Polish** | |
| `/dev-ui-polish` | Orchestrator — auto-detects phase, routes to next |
| `/dev-ui-polish-scan` | Phase 1: Scan for AI slop patterns |
| `/dev-ui-polish-report` | Phase 2: Generate structured slop report |
| `/dev-ui-polish-research` | Phase 3: Research distinctive alternatives |
| `/dev-ui-polish-plan` | Phase 4: Remediation plan (user approval required) |
| `/dev-ui-polish-apply` | Phase 5: Implement design changes |
| `/dev-ui-polish-verify` | Phase 6: Verify 0 slop remains, consistency check |
| **UI Retheme** | |
| `/dev-ui-retheme` | Orchestrator — auto-detects phase, routes to next |
| `/dev-ui-retheme-snapshot` | Phase 1: Document current theme, screenshot, create safety tag |
| `/dev-ui-retheme-direction` | Phase 2: Get user direction input, research new aesthetic |
| `/dev-ui-retheme-propose` | Phase 3: Propose new design system (user approval required) |
| `/dev-ui-retheme-apply` | Phase 4: Implement theme in dependency order |
| `/dev-ui-retheme-verify` | Phase 5: Visual verification, consistency, anti-slop check |
| **UI Redesign** | |
| `/dev-ui-redesign` | Full UI restart (archives existing UI, resets tracker) |

> [!WARNING]
> The command is `/dev-wave5-start` with no hyphen before the 5.
> This differs from other waves which use `/dev-wave-X`.

---

## Model Recommendation

**Recommended**: Gemini 3 Pro for superior visual capabilities.

If executing on a different model:
1. Continue execution (model switching is not required)
2. Document in progress.md: "Executed on [model] instead of recommended Gemini 3 Pro"
3. User may re-run on recommended model if visual quality is suboptimal

---

## Workflow Files

- [dev-ui-research.md](file:///.agent/workflows/dev-ui-research.md) - UI design research (pre-Wave 5)
- [dev-ui-design-plan.md](file:///.agent/workflows/dev-ui-design-plan.md) - UI design planning (pre-Wave 5)
- [dev-wave5-start.md](file:///.agent/workflows/dev-wave5-start.md) - Main Wave 5 workflow
- [dev-wave5-status.md](file:///.agent/workflows/dev-wave5-status.md) - Status tracking
- [dev-wave5-next.md](file:///.agent/workflows/dev-wave5-next.md) - AIOU selection
- [dev-wave5-classify.md](file:///.agent/workflows/dev-wave5-classify.md) - Component classification
- [dev-ui-verify.md](file:///.agent/workflows/dev-ui-verify.md) - UI wiring verification (post-Wave 5)
- [dev-ui-redesign.md](file:///.agent/workflows/dev-ui-redesign.md) - UI redesign (restart UI from scratch)

---

## Prerequisites (MANDATORY)

Before Wave 5 can begin, the following must be complete:
1. **Gate I4 passed** for the current (or first) run
2. **UI Research** (`/dev-ui-research`) — design inspiration and reference analysis
3. **UI Design Plan** (`/dev-ui-design-plan`) — page layouts, navigation architecture, interactive element inventory, design system

If these are not complete, `/dev-wave5-start` will STOP and redirect to the missing prerequisite.

After Wave 5 completes, before Wave 6:
4. **UI Wiring Verification** (`/dev-ui-verify`) — verifies navigation, button wiring, form submission, state completeness

## Key Differences from Other Waves

| Aspect | Other Waves | Wave 5 |
|--------|-------------|--------|
| Command format | `/dev-wave-X` | `/dev-wave5-*` |
| Recommended model | Claude Sonnet 4 | Gemini 3 Pro |
| Primary agent | backend-specialist | frontend-specialist |
| Focus | Logic, data, API | Visual, UX, components |
| Prerequisites | Previous wave complete | Gate I4 + UI Design Phases complete |
| Post-verification | Code review only | Code review + UI Wiring Verification |
| Design artifacts | N/A | design-system.md, ui-design-plan.md, ui-design-research.md |

---

## UI Redesign

If the UI output is fundamentally inadequate after Wave 5 completion (or during), the entire frontend can be restarted without affecting backend code:

```
/dev-ui-redesign
```

**What it does:**
1. Creates a safety git branch (`pre-ui-redesign-backup`)
2. Archives all UI artifacts and component code to `.ui-redesign-archive/[timestamp]/`
3. Resets Wave 5, UI-V, Wave 6, and Gate I8 status in the run tracker
4. Routes through the full UI pipeline from scratch: UI-R → UI-P → Wave 5 → UI-V

**Options:**
- `--keep-design-system` — Preserve design system and research; only redo implementation
- `--keep-research` — Preserve research; redo design plan and implementation
- `--scope feature FEAT-XXX` — Redesign only one feature's UI

**Recovery:** `git checkout pre-ui-redesign-backup` restores everything.

See `dev-ui-redesign.md` for the full workflow.
