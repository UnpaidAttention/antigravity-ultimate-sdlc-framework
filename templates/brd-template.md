# Business Requirements Document: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Planning Council Phase 1 → Phase 1.5
**Status**: Draft | Reviewed | Approved
**Governance Mode**: [Lightweight: OPTIONAL | Standard/Enterprise: REQUIRED]

---

## 1. Executive Summary

*2-3 paragraphs summarizing the business need, proposed solution, and expected impact. Written for a C-suite audience — no technical jargon.*

[EXECUTIVE_SUMMARY]

---

## 2. Business Objectives

*Numbered list of 5-10 specific, measurable business objectives. Each must start with an action verb, include a measurable outcome, map to a stakeholder, and be prioritized.*

| # | Objective | Measurable Outcome | Stakeholder | Priority |
|---|-----------|-------------------|-------------|----------|
| BO-001 | [Action verb + objective] | [Measurable outcome] | [Stakeholder role] | Critical / High / Medium |
| BO-002 | [Action verb + objective] | [Measurable outcome] | [Stakeholder role] | Critical / High / Medium |

---

## 3. Stakeholder Analysis

*For each stakeholder who will use, approve, or be affected by the product.*

| Stakeholder | Role | Interest | Influence | Key Concerns | Success Criteria |
|-------------|------|----------|-----------|--------------|-----------------|
| [Name/Role] | [Responsibility] | High/Med/Low | High/Med/Low | [Concerns] | [How they evaluate success] |

---

## 4. Business Process Impact

*For each business process the product touches.*

### Process: [Process Name]

**Current State (As-Is)**: [Brief description of current workflow]

**Future State (To-Be)**: [How the workflow changes with this product]

**Change Impact Assessment**:
- Who is affected: [Roles]
- Workflow change magnitude: Minimal / Moderate / Significant
- Transition requirements: [Training, data migration, parallel running needs]

---

## 5. Functional Requirements (Business Level)

*Group by module/capability area. These are business-level requirements, not technical specs.*

### Module: [Module Name]

| ID | Description | Priority | Acceptance Criteria (Business Terms) | Source |
|----|-------------|----------|--------------------------------------|--------|
| BR-001 | The system shall [requirement] | Must Have | [How we know it's done, in business terms] | [Stakeholder or BO-XXX] |
| BR-002 | The system shall [requirement] | Should Have | [Acceptance criteria] | [Source] |

*Produce at least 30 business requirements covering all modules in the concept document. Priority uses: Must Have / Should Have / Could Have / Won't Have (this cycle).*

---

## 6. Data Requirements (Business Level)

| Source System | Data Needed | Freshness Requirement | Ownership | Privacy/Compliance |
|---------------|-------------|----------------------|-----------|-------------------|
| [System] | [Data description] | Real-time / Near-real-time / Daily / Weekly | [Owner role] | [Constraints] |

---

## 7. Integration Requirements (Business Level)

| System | Data In | Data Out | Business Criticality | API Availability |
|--------|---------|----------|---------------------|-----------------|
| [System name] | [Inbound data] | [Outbound data] | [What happens if down] | Known / Unknown / None |

---

## 8. Constraints & Assumptions

### Business Constraints
- Budget: [CONSTRAINT]
- Timeline: [CONSTRAINT]
- Organizational: [CONSTRAINT]
- Regulatory: [CONSTRAINT]

### Assumptions
*Flag each with [ASSUMPTION: ...] so downstream documents can validate.*

| # | Assumption | Impact if Wrong | Validation Plan |
|---|-----------|----------------|-----------------|
| 1 | [ASSUMPTION: description] | [Impact] | [How to validate] |

---

## 9. ROI Analysis

### Cost Breakdown
| Category | Estimate | Basis |
|----------|----------|-------|
| Build (one-time) | [Amount or effort] | [Basis of estimate] |
| Run (monthly) | [Amount] | [Infrastructure, licensing, etc.] |
| Maintain (monthly) | [Amount] | [Support, updates, etc.] |

### Benefit Quantification
| Benefit | Type | Annual Value | Confidence |
|---------|------|-------------|------------|
| [Direct savings] | Hard | [Amount] | High/Med/Low |
| [Time savings] | Soft | [Amount] | High/Med/Low |
| [Risk reduction] | Strategic | [Amount] | High/Med/Low |

### Payback Period
[Calculation or estimate]

### Sensitivity Analysis
*What if benefits are 50% of projection? Is the project still viable?*

---

## 10. Approval & Sign-off Matrix

| Approver | Role | Phase Gate | Status |
|----------|------|-----------|--------|
| [Name/Role] | [Responsibility] | Gate 1.5 | Pending / Approved |
| [Name/Role] | [Responsibility] | Gate 8 | Pending / Approved |

---

## Traceability

*This document is referenced by:*
- Phase 1.5 (Deliberation) — BRD objectives drive feature identification
- Phase 3 (Features) — FEAT specs trace to BR-XXX IDs
- Phase 7 (Sprint Planning) — BRD priorities inform sprint order
- Gate 8 — Traceability check: all BR-XXX covered by ≥1 FEAT spec

*This document references:*
- `product-concept.md` — Source of vision and feature scope
- `specs/scope-lock.md` — Generated downstream, validates BRD coverage
