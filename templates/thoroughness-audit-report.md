# Thoroughness Audit Report

## Executive Summary

| Field | Value |
|-------|-------|
| **Project** | [PROJECT_NAME] |
| **Audit Date** | [DATE] |
| **Features in Scope** | [TOTAL_FEATURES] |
| **Features Audited** | [AUDITED_COUNT] |
| **Severity Filter** | [FILTER] |

### Gap Summary

| Severity | Spec Gaps | Code Gaps | Total |
|----------|-----------|-----------|-------|
| Critical | [N] | [N] | [N] |
| Major | [N] | [N] | [N] |
| Minor | [N] | [N] | [N] |
| **Total** | **[N]** | **[N]** | **[N]** |

**Pass Rate**: [N]% of features have zero Critical/Major gaps

---

## Feature Implementation Status

| # | Feature | Tier | AIOUs Total | AIOUs Complete | Status |
|---|---------|------|-------------|----------------|--------|
| [N] | FEAT-XXX — [Name] | A / B / C | [N] | [N] | Fully / Partially / Not Yet Started |

**Tier Distribution**: [N] Fully Implemented, [N] Partially, [N] Not Yet Started

---

## Per-Feature Audit Results

### FEAT-XXX — [Feature Name]

**Tier**: [A/B/C] — [Fully Implemented / Partially / Not Yet Started]
**AIOUs**: [Complete]/[Total]

#### Criterion Results

| # | Criterion | Applicable | Result | Gap ID | Notes |
|---|-----------|-----------|--------|--------|-------|
| 1 | Complexity Classification | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |
| 2 | Deep-Dive Analysis | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |
| 3 | FEAT Sections 9-10 | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |
| 4 | Connectivity Matrix | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |
| 5 | Feature Verification | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |
| 6 | Run Sizing | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |
| 7 | PRH-008 Compliance | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |
| 8 | PRH-009 Compliance | Yes/No | Pass/Fail/N/A | TG-XXX | [detail] |

#### Retroactive Deep-Dive Analysis

> Include this section ONLY if Criterion 2 failed (no DIVE file exists). Synthesize from available FEAT spec, AIOU specs, and codebase.

**Sources Used**: [list sources]
**Confidence**: High / Medium / Low

**Section 1: Functional Analysis**
[synthesized content]

**Section 2: Component Inventory**

| # | Component | Type | Wave | Source | Status |
|---|-----------|------|------|--------|--------|
| 1 | [name] | [type] | [0-6] | [source] | Confirmed / [UNCERTAIN] |

**Total Components**: [N] ([N] confirmed, [N] [UNCERTAIN])

**Section 3: UI Placement & Navigation**
[synthesized content or "N/A — no UI surface"]

**Section 4: User Journey Map**
[synthesized content]

**Section 5: Cross-Feature Integration Points**
[synthesized content]

**Section 6: State & Data Flow**
[synthesized content]

**Section 7: Prerequisite Components**
[synthesized content]

---

> Repeat "Per-Feature Audit Results" section for each feature audited.

---

## Connectivity Matrix Analysis

> This section evaluates Criterion 4 across all features.

**Matrix Exists**: Yes / No
**Features Covered**: [N] / [TOTAL]

### Missing Features in Matrix
- FEAT-XXX — [Name]

### Documented Interactions

| Feature A | Feature B | Interaction Type | Direction | Implementation Status |
|-----------|-----------|-----------------|-----------|----------------------|
| FEAT-XXX | FEAT-YYY | [data/UI/event] | A→B / B→A / Bidirectional | Implemented / Missing / N/A |

### Connectivity Gaps
[List any documented interactions that are not implemented, or features missing from the matrix entirely]

---

## Run Sizing Analysis

> This section evaluates Criterion 6 across all runs.

**Run Tracker Exists**: Yes / No

| Run | AIOUs | Effort | AIOU Limit (15) | Effort Limit (45) | Status |
|-----|-------|--------|-----------------|-------------------|--------|
| Run 1 | [N] | [N] | Pass/Fail | Pass/Fail | [detail] |

### Sizing Gaps
[List any runs exceeding limits]

---

## Consolidated Gap Inventory

### Critical Gaps

| ID | Feature | Criterion | Current State | Expected State | Type | Effort |
|----|---------|-----------|---------------|----------------|------|--------|
| TG-XXX | FEAT-XXX — [Name] | [#] — [Name] | [current] | [expected] | Spec/Code | S/M/L |

### Major Gaps

| ID | Feature | Criterion | Current State | Expected State | Type | Effort |
|----|---------|-----------|---------------|----------------|------|--------|
| TG-XXX | FEAT-XXX — [Name] | [#] — [Name] | [current] | [expected] | Spec/Code | S/M/L |

### Minor Gaps

| ID | Feature | Criterion | Current State | Expected State | Type | Effort |
|----|---------|-----------|---------------|----------------|------|--------|
| TG-XXX | FEAT-XXX — [Name] | [#] — [Name] | [current] | [expected] | Spec/Code | S/M/L |

---

## Remediation Summary

| Category | Count | Estimated Effort |
|----------|-------|-----------------|
| Spec remediation items | [N] | [S/M/L breakdown] |
| Code remediation items | [N] | [S/M/L breakdown] |
| **Total** | **[N]** | [total] |

**Recommended Next Step**: Run `/thoroughness-remediate` to address [N] Critical and [N] Major gaps.

---

## Audit Metadata

| Field | Value |
|-------|-------|
| **Audit Workflow Version** | 1.0.0 |
| **Skill Version** | thoroughness-audit 1.0.0 |
| **Features Argument** | [--features value or "all"] |
| **Severity Threshold** | [threshold] |
| **Batches Processed** | [N] |
| **Report Path** | council-state/audit/thoroughness/thoroughness-audit-report.md |
