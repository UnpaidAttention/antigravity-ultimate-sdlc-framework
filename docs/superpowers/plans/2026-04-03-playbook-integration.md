# AI Dev Team Prompting Playbook Integration — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Integrate the AI Dev Team Prompting Playbook's document suite into the Antigravity Framework's Planning and Development Councils, ensuring proper documents are created, referenced, and verified at each phase and gate.

**Architecture:** The playbook's 16 document types are integrated via three tiers: (1) Enrich existing framework templates and workflows with deeper structure from the playbook, (2) Extend with 6 new document types at strategic insertion points, (3) Govern with cross-cutting quality mechanisms (consistency audits, feed-forward references, document dependency graph). No existing framework documents are replaced — playbook documents complement the DIVE/FEAT/AIOU pipeline.

**Tech Stack:** Markdown (framework configuration files), YAML (config.yml governance settings)

---

## File Structure

### New Files to Create

```
templates/
  brd-template.md                          — Business Requirements Document template
  prd-crosscutting-template.md             — Consolidated cross-cutting PRD template (NFRs, AI/ML, Integrations)
  database-design-template.md              — Database Design Document template
  api-specification-template.md            — API Design Specification template
  runbook-template.md                      — Operational Runbook template
  tech-docs-checklist.md                   — Technical Documentation Suite checklist

.context/
  document-dependencies.md                 — Document dependency graph (feed-forward reference map)
  consistency-audit-template.md            — Cross-document consistency audit prompt template
```

### Existing Files to Modify

```
templates/product-concept.md               — Enrich with Vision Doc structure (Value Prop, Success Metrics depth, Strategic Alignment, Assumptions & Risks)
.agent/workflows/planning-start.md         — Add BRD generation step after Discovery, before Phase 1.5
.agent/workflows/planning-phase-2.md       — Add Database Design Document as Phase 2 deliverable alongside ADRs
.agent/workflows/planning-phase-3-5.md     — Add API Specification generation alongside AIOU decomposition
.agent/workflows/planning-supporting-specs.md — Enrich all four sub-phases (STRIDE for security, multi-level test strategy, detailed CI/CD + monitoring + runbook, critical path + risk register)
.agent/rules/council-planning.md           — Add feed-forward reference lists per phase, add new deliverables to Phase Progression table
.agent/rules/council-development.md        — Add feed-forward references for playbook docs, add Runbook + Tech Docs to post-I8
.context/gate-criteria.md                  — Add new criteria at Gates 1.5, 3.5, 8, I4, I8 for playbook documents
.context/governance-modes.md               — Make BRD/PRD optional in Lightweight mode, mandatory in Standard/Enterprise
.context/handoff-schemas/planning-handoff.schema.md   — Add new sections for Database Design, API Spec, BRD references
.context/handoff-schemas/development-handoff.schema.md — Add Runbook and Tech Docs to required sections
```

---

## Task 1: Enrich the Product Concept Template with Vision Document Structure

The current `product-concept.md` template has 9 lightweight sections. The playbook's Product Vision Document (1.1) adds structured value propositions, success metric baselines/targets/timelines, strategic alignment mapping, and an assumptions & risks register. Integrating these into the existing template makes every project start with a richer north-star document.

**Files:**
- Modify: `templates/product-concept.md` (all lines — full rewrite of template)

- [ ] **Step 1: Read the current template**

Run: Read `templates/product-concept.md` to confirm current state matches the 116-line template with 9 sections (Vision, Problem Statement, Target Users, Core Features, Success Metrics, Constraints & Requirements, Out of Scope, Open Questions, References).

- [ ] **Step 2: Add Value Proposition section after Target Users**

Insert this new section between "Target Users" (line 38) and "Core Features (MVP)" (line 41):

```markdown
---

## Value Proposition

*For each stakeholder tier, explain the unique value delivered using this format:*

### For [Primary User Persona]
**[Product Name]** provides [capability] that [outcome], unlike [current alternative] which [limitation].

### For [Secondary User / Stakeholder]
**[Product Name]** provides [capability] that [outcome], unlike [current alternative] which [limitation].

### For [Executive / Business Sponsor] (optional)
**[Product Name]** provides [capability] that [outcome], unlike [current alternative] which [limitation].
```

- [ ] **Step 3: Enrich Success Metrics table with baseline/target/timeline columns**

Replace the existing Success Metrics section (lines 53-63) with:

```markdown
---

## Success Metrics

*How will you measure if this product is successful? Define measurable KPIs with current baselines and phased targets.*

| Metric | Current Baseline | 90-Day Target | 180-Day Target | 1-Year Target | Data Source |
|--------|-----------------|---------------|----------------|---------------|-------------|
| [Metric 1] | [Current value or "TBD — requires measurement"] | [Target] | [Target] | [Target] | [How measured] |
| [Metric 2] | [Current value or "TBD — requires measurement"] | [Target] | [Target] | [Target] | [How measured] |
| [Metric 3] | [Current value or "TBD — requires measurement"] | [Target] | [Target] | [Target] | [How measured] |

*Minimum 5 KPIs recommended. Include both leading indicators (adoption, engagement) and lagging indicators (ROI, cost savings).*
```

- [ ] **Step 4: Add Strategic Alignment section after Out of Scope**

Insert between "Out of Scope" (line 86) and "Open Questions" (line 96):

```markdown
---

## Strategic Alignment

*Map how this product supports the organization's stated business priorities. Reference specific executive priorities or strategic initiatives.*

| Business Priority | How This Product Supports It |
|-------------------|------------------------------|
| [Priority 1] | [Alignment description] |
| [Priority 2] | [Alignment description] |
```

- [ ] **Step 5: Add Assumptions & Risks register after Open Questions**

Insert between "Open Questions" (line 103) and "References" (line 107):

```markdown
---

## Assumptions & Risks

*List every assumption being made. For each, note what breaks if it's wrong and how to validate early.*

| # | Assumption | What Breaks If Wrong | Early Validation Method |
|---|-----------|---------------------|------------------------|
| 1 | [Assumption] | [Impact] | [How to validate] |
| 2 | [Assumption] | [Impact] | [How to validate] |
| 3 | [Assumption] | [Impact] | [How to validate] |

*IMPORTANT: If the concept document is ambiguous or missing information for any section, explicitly flag it as "[REQUIRES INPUT: description of what's needed]" rather than inventing details.*
```

- [ ] **Step 6: Add Organizational Context section at the top of the template**

Insert immediately after the header metadata (line 5, after `**Profile**:`) and before `## Vision`:

```markdown
---

## Organizational Context

*Reusable context block — update as things change. This grounds all downstream planning in your environment.*

**Company**: [Company name]
**Industry**: [Industry]
**HQ**: [Location]
**Key Stakeholders**: [Roles of key decision-makers]

### Existing Technology Environment
- [Category]: [Tool/Platform] (e.g., "Cloud: AWS + GCP")
- [Category]: [Tool/Platform]
- [Category]: [Tool/Platform]

### Organizational Constraints
- [Constraint 1 — e.g., "Small IT team — minimize operational overhead"]
- [Constraint 2 — e.g., "Security-first posture — ISSM oversight"]
- [Constraint 3 — e.g., "Budget-conscious — prefer serverless/pay-per-use"]
```

- [ ] **Step 7: Update the footer note**

Replace the final line:

```markdown
*This document serves as the foundation for Planning Council Phase 1: Discovery. The Organizational Context, Value Proposition, Success Metrics (with baselines), Strategic Alignment, and Assumptions & Risks sections feed directly into the Business Requirements Document (BRD) generated between Phase 1 and Phase 1.5. It will be expanded and refined during the planning process.*
```

- [ ] **Step 8: Verify the enriched template**

Run: Read `templates/product-concept.md` and verify it now contains 14 sections: Organizational Context, Vision, Problem Statement, Target Users, Value Proposition, Core Features, Success Metrics (enriched), Constraints & Requirements, Out of Scope, Strategic Alignment, Open Questions, Assumptions & Risks, References.

- [ ] **Step 9: Commit**

```bash
git add templates/product-concept.md
git commit -m "feat: enrich product-concept template with Vision Document structure

Add Organizational Context, Value Proposition, Strategic Alignment,
and Assumptions & Risks sections from the Prompting Playbook's
Product Vision Document (1.1). Enrich Success Metrics table with
baseline/target/timeline columns and data source tracking."
```

---

## Task 2: Create the Business Requirements Document (BRD) Template

The BRD is entirely new to the framework. It translates the product vision into business-level requirements — stakeholder analysis, business process impact, ROI analysis, and business-level requirement IDs. Generated between Phase 1 (Discovery) and Phase 1.5 (Deliberation), it directly informs feature identification.

**Files:**
- Create: `templates/brd-template.md`

- [ ] **Step 1: Create the BRD template**

```markdown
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
```

- [ ] **Step 2: Verify the template is complete**

Run: Read `templates/brd-template.md` and verify it contains all 10 sections plus the Traceability footer.

- [ ] **Step 3: Commit**

```bash
git add templates/brd-template.md
git commit -m "feat: add Business Requirements Document (BRD) template

New document type from Prompting Playbook (1.2). Generated between
Phase 1 and Phase 1.5. Includes stakeholder analysis, business process
impact, ROI analysis, and BR-XXX requirement IDs traceable through
FEAT specs to Gate 8."
```

---

## Task 3: Create the Consolidated PRD Cross-Cutting Template

Individual FEAT specs handle per-feature requirements excellently. What's missing is a single consolidated document for cross-cutting concerns: non-functional requirements (NFRs), AI/ML strategy, integration specifications, and release phasing. This sits between Phase 3 and Phase 3.5.

**Files:**
- Create: `templates/prd-crosscutting-template.md`

- [ ] **Step 1: Create the PRD cross-cutting template**

```markdown
# Product Requirements — Cross-Cutting Specifications: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Planning Council Phase 3 → Phase 3.5
**Status**: Draft | Reviewed
**Governance Mode**: [Lightweight: OPTIONAL | Standard/Enterprise: REQUIRED]

> This document captures requirements that span ALL features and do not belong in any single FEAT spec. Individual feature requirements remain in their respective FEAT-XXX.md files.

---

## 1. Non-Functional Requirements (NFRs)

*Measurable criteria that apply globally across the product.*

### Performance
| Metric | Target | Measurement Method |
|--------|--------|-------------------|
| Page load time (initial) | [e.g., <2s on 3G] | [Lighthouse / WebPageTest] |
| API response time (p95) | [e.g., <200ms] | [Load test tooling] |
| Data refresh latency | [e.g., <5min for dashboards] | [Application metrics] |

### Scalability
| Dimension | Current Estimate | Growth Projection (1yr) |
|-----------|-----------------|------------------------|
| Concurrent users | [Number] | [Number] |
| Data volume | [Size] | [Projected size] |
| API requests/min | [Number] | [Number] |

### Availability
- Uptime SLA: [e.g., 99.9%]
- Acceptable downtime window: [e.g., Sun 2-4am UTC]
- Planned maintenance process: [Description]

### Security (Global)
- Authentication: [Method — e.g., SSO via Google Workspace]
- Authorization: [Model — e.g., RBAC with 3 roles]
- Data encryption: At rest [method], In transit [method]
- Audit logging: [What's logged, retention period]

### Compliance
- Regulatory requirements: [e.g., GDPR, HIPAA, SOC 2]
- Data retention policy: [Duration and archival strategy]
- Access control requirements: [Specifics]

### Accessibility
- WCAG level: [e.g., 2.2 AA]
- Keyboard navigation: [Required / Not required]
- Screen reader support: [Required / Not required]

### Browser/Device Support
| Platform | Minimum Version |
|----------|----------------|
| Chrome | [Version] |
| Firefox | [Version] |
| Safari | [Version] |
| Mobile | [iOS/Android versions] |

### Internationalization
- Languages: [List or "English only"]
- Timezone handling: [Strategy]
- Currency: [If applicable]

---

## 2. AI/ML Requirements

*For each AI-powered feature in the product.*

### AI Feature: [Feature Name]

| Attribute | Specification |
|-----------|--------------|
| Input data | [Description of what feeds the AI] |
| Output format | [Expected structure/format] |
| Quality threshold | [e.g., >85% accuracy, <5% hallucination rate] |
| Fallback behavior | [What happens when AI is unavailable or low-confidence] |
| Human-in-the-loop | [When/how humans review AI output] |
| Approach | Prompt engineering / Fine-tuning / RAG / Hybrid |
| Cost budget | [Token usage limits, caching strategy] |

### Prompt Management Strategy
- Prompt versioning: [How prompts are stored and versioned]
- Context window management: [How data is assembled for LLM consumption]
- Output validation: [How hallucination/quality is checked]

---

## 3. Integration Specifications

*For each external system the product connects to.*

### Integration: [System Name]

| Attribute | Specification |
|-----------|--------------|
| System version | [Version or API version] |
| API type | REST / GraphQL / WebSocket / SDK / File-based |
| Authentication | [Method — API key, OAuth, service account] |
| Data entities exchanged | [List of entity types in/out] |
| Rate limits | [Requests/min or requests/day] |
| Error handling | [Retry strategy, circuit breaker, backoff] |
| Fallback behavior | [What the product does if integration is unavailable] |
| Data freshness | Real-time / Near-real-time / Polled every [interval] |

---

## 4. Release Phasing

*Map features and requirements to release phases.*

| Phase | Features (FEAT-XXX) | MVP Acceptance Criteria |
|-------|--------------------|-----------------------|
| Phase 1 | FEAT-001, FEAT-002, ... | [Minimum that must work for phase to be complete] |
| Phase 2 | FEAT-005, FEAT-006, ... | [Minimum criteria] |
| Future/Backlog | FEAT-010, ... | [Deferred — rationale] |

---

## 5. Open Questions

*Questions that need stakeholder input before development can proceed.*

| # | Question | Who Answers | Blocks What | Proposed Default |
|---|---------|-------------|-------------|-----------------|
| 1 | [Question] | [Role] | [What's blocked if unanswered] | [Default if no answer] |

---

## Traceability

*This document is referenced by:*
- Phase 3.5 (AIOU Decomposition) — AIOU acceptance criteria reference NFR thresholds
- Phase 4 (Security) — Security NFRs feed threat model
- Phase 5 (Testing) — NFR thresholds define performance test budgets
- Development Waves — Performance budgets, API contracts, integration patterns
- Gate I4 — API error response completeness check
- Gate I8 — Performance p99 against NFR targets

*This document references:*
- All `specs/features/FEAT-XXX.md` files — Feature-level requirements
- `specs/scope-lock.md` — Feature inventory
- `product-concept.md` — Organizational context and constraints
```

- [ ] **Step 2: Verify completeness**

Run: Read `templates/prd-crosscutting-template.md` and verify it has 5 sections plus Traceability, covering NFRs, AI/ML, Integrations, Release Phasing, and Open Questions.

- [ ] **Step 3: Commit**

```bash
git add templates/prd-crosscutting-template.md
git commit -m "feat: add cross-cutting PRD template for NFRs, AI/ML, and integrations

Complements per-feature FEAT specs with global requirements that don't
belong in any single feature. Generated between Phase 3 and Phase 3.5.
Covers non-functional requirements, AI/ML strategy, integration specs,
and release phasing."
```

---

## Task 4: Create the Database Design Document Template

The framework's Phase 2 creates ADRs and architecture diagrams but has no dedicated database design document. Wave 2 (Data Layer) implements the schema without a planning-phase blueprint. This template fills that gap.

**Files:**
- Create: `templates/database-design-template.md`

- [ ] **Step 1: Create the Database Design template**

```markdown
# Database Design Document: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Planning Council Phase 2 (Architecture)
**Status**: Draft | Reviewed
**Database Engine**: [e.g., PostgreSQL 16, SQLite, Cloud SQL]

---

## 1. Data Model Overview

*Describe the conceptual data model — major entity groups, their purpose, and how they relate.*

[OVERVIEW — 2-3 paragraphs describing the domain model at a high level]

---

## 2. Schema Design

*For EACH table, define the complete specification.*

### Table: [table_name]

**Purpose**: [One sentence]
**Estimated rows (1yr)**: [Number]
**Row lifecycle**: Insert-only / Updateable / Soft-delete / Hard-delete

| Column | Type | Constraints | Default | Notes |
|--------|------|------------|---------|-------|
| id | UUID | PK, NOT NULL | gen_random_uuid() | |
| [column] | [type] | [FK, NOT NULL, UNIQUE, CHECK] | [default] | [notes] |
| created_at | TIMESTAMPTZ | NOT NULL | NOW() | |
| updated_at | TIMESTAMPTZ | NOT NULL | NOW() | Auto-updated by trigger |

**Indexes**:
| Name | Columns | Type | Partial Condition |
|------|---------|------|-------------------|
| [idx_name] | [columns] | B-tree / GIN / GiST | [condition or N/A] |

---

## 3. Relationship Diagram

*All foreign key relationships.*

| Parent Table | Child Table | Cardinality | ON DELETE | ON UPDATE |
|-------------|-------------|-------------|-----------|-----------|
| [parent] | [child] | 1:N / 1:1 / M:N | CASCADE / SET NULL / RESTRICT | CASCADE / NO ACTION |

*For M:N relationships, specify the join table and its columns.*

---

## 4. Enumeration Types

| Enum Name | Valid Values | Used By |
|-----------|-------------|---------|
| [enum_name] | value_1, value_2, value_3 | [table.column] |

---

## 5. Time-Series Data Strategy

*If the product stores metrics, monitoring, or event data:*

- Partition scheme: [By day / week / month]
- Retention policy: Hot [duration], Warm [duration], Cold [duration], Archive/Delete [duration]
- Aggregation: Raw → [Hourly rollup] → [Daily rollup]
- Query optimization: [Indexes, materialized views, partition pruning strategy]

*If not applicable, write "N/A — no time-series data in this product."*

---

## 6. Caching Layer Design

| Cache Key Pattern | Data Cached | TTL | Invalidation Trigger |
|-------------------|------------|-----|---------------------|
| [pattern — e.g., `user:{id}:profile`] | [What's cached] | [Duration] | [What causes invalidation] |

*Cache technology: [e.g., Redis, Memorystore, in-memory]*

---

## 7. Migration Strategy

- Migration tooling: [e.g., Prisma Migrate, Flyway, Alembic, Diesel]
- Naming convention: [e.g., `YYYYMMDDHHMMSS_description.sql`]
- Rollback approach: [Every migration has a corresponding down migration / Compensating migrations]
- Seed data: [Reference data, initial config, test fixtures]

---

## 8. Security & Access Control

- Row-level security: [Policies or N/A]
- Database roles: [List roles and permissions]
- Connection security: [SSL required, IAM auth, connection pooling]
- Sensitive data: [Columns requiring encryption or masking]
- PII handling: [Specific columns, anonymization strategy]

---

## 9. Performance Considerations

- Expected query patterns: [Read-heavy / Write-heavy / Mixed]
- Connection pooling: [Pool size, tool — e.g., PgBouncer, built-in]
- Vacuum/maintenance: [Strategy for large tables]
- Monitoring: [Slow query log config, pg_stat_statements setup]

---

## Traceability

*This document is referenced by:*
- Phase 3 (Features) — FEAT spec "Data Requirements" validated against this schema
- Phase 3.5 (AIOUs) — Wave 2 AIOUs reference this as implementation blueprint
- Development Wave 2 — Direct implementation guide
- Gate I4 — Schema implemented matches design

*This document references:*
- `specs/adrs/ADR-XXX.md` — Database technology selection ADR
- `specs/scope-lock.md` — Features driving data requirements
- `product-concept.md` — Data entities from concept
```

- [ ] **Step 2: Verify completeness**

Run: Read `templates/database-design-template.md` and verify 9 sections plus Traceability.

- [ ] **Step 3: Commit**

```bash
git add templates/database-design-template.md
git commit -m "feat: add Database Design Document template

New Phase 2 deliverable. Provides schema blueprint for Wave 2
implementation including table specs, relationships, indexes,
time-series strategy, caching design, and migration approach."
```

---

## Task 5: Create the API Design Specification Template

FEAT specs contain per-feature "API Requirements" sections, but there's no consolidated endpoint catalog. This creates the definitive frontend-backend contract, generated at Phase 3.5 alongside AIOUs.

**Files:**
- Create: `templates/api-specification-template.md`

- [ ] **Step 1: Create the API Specification template**

```markdown
# API Design Specification: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Planning Council Phase 3.5 (AIOU Decomposition)
**Status**: Draft | Reviewed
**API Style**: [REST / GraphQL / gRPC / Hybrid]
**Base URL**: [e.g., `/api/v1`]

---

## 1. API Design Principles

### Conventions
- **Naming**: [e.g., kebab-case for URLs, camelCase for JSON fields]
- **Versioning**: [e.g., URL prefix `/api/v1`]
- **Pagination**: [e.g., cursor-based with `?cursor=X&limit=N`]
- **Filtering**: [e.g., query params `?status=active&type=admin`]
- **Sorting**: [e.g., `?sort=created_at&order=desc`]
- **Date format**: [e.g., ISO 8601 UTC]

### Standard Response Envelope
```json
{
  "success": true,
  "data": { },
  "error": null,
  "meta": {
    "total": 100,
    "page": 1,
    "limit": 20,
    "cursor": "abc123"
  }
}
```

---

## 2. Authentication & Authorization

- **Auth flow**: [e.g., Google SSO → JWT access token + refresh token]
- **Header format**: `Authorization: Bearer <token>`
- **Token lifecycle**: Access [duration], Refresh [duration], Revocation [method]
- **Role-based access**:

| Role | Endpoints Accessible | Restrictions |
|------|---------------------|-------------|
| [admin] | All | None |
| [user] | [List] | [What's restricted] |
| [viewer] | [List] | Read-only |

---

## 3. Endpoint Specifications

*For each endpoint, grouped by module/domain.*

### Module: [Module Name]

#### `[METHOD] /api/v1/[resource]`

**Purpose**: [One sentence]
**Auth**: [Role(s) required]
**Rate limit**: [e.g., 100 req/min per user]
**Cache**: [e.g., `Cache-Control: max-age=300` or None]

**Request**:
| Parameter | Location | Type | Required | Validation | Description |
|-----------|----------|------|----------|------------|-------------|
| [param] | path/query/body | [type] | Yes/No | [Rules] | [Description] |

**Responses**:
| Status | Condition | Body Schema |
|--------|-----------|-------------|
| 200 | Success | `{ "success": true, "data": { ... } }` |
| 400 | Validation error | `{ "success": false, "error": { "code": "VALIDATION_ERROR", "message": "...", "fields": [...] } }` |
| 401 | Not authenticated | `{ "success": false, "error": { "code": "UNAUTHORIZED" } }` |
| 403 | Not authorized | `{ "success": false, "error": { "code": "FORBIDDEN" } }` |
| 404 | Resource not found | `{ "success": false, "error": { "code": "NOT_FOUND" } }` |
| 500 | Server error | `{ "success": false, "error": { "code": "INTERNAL_ERROR" } }` |

---

## 4. WebSocket / Real-Time Specifications

*If the product has real-time features:*

### Connection: `ws://[host]/api/v1/[channel]`

- **Auth handshake**: [How authentication works on connect]
- **Message types**:

| Type | Direction | Schema | Description |
|------|-----------|--------|-------------|
| subscribe | Client → Server | `{ "type": "subscribe", "channel": "..." }` | [Description] |
| data | Server → Client | `{ "type": "data", "payload": { ... } }` | [Description] |
| error | Server → Client | `{ "type": "error", "code": "...", "message": "..." }` | [Description] |

- **Reconnection**: [Strategy — e.g., exponential backoff, max 5 retries]

*If not applicable, write "N/A — no real-time features."*

---

## 5. Error Handling Standard

### Error Response Schema
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable message",
    "details": { },
    "request_id": "uuid"
  }
}
```

### Error Code Registry
| Code | HTTP Status | Description | Retry? |
|------|------------|-------------|--------|
| VALIDATION_ERROR | 400 | Input validation failed | No — fix input |
| UNAUTHORIZED | 401 | Missing or invalid auth | No — re-authenticate |
| FORBIDDEN | 403 | Insufficient permissions | No |
| NOT_FOUND | 404 | Resource doesn't exist | No |
| RATE_LIMITED | 429 | Too many requests | Yes — after Retry-After header |
| INTERNAL_ERROR | 500 | Unexpected server error | Yes — with backoff |
| SERVICE_UNAVAILABLE | 503 | Dependency down | Yes — with backoff |

---

## 6. Webhook Specifications

*If the product sends webhooks:*

| Event Type | Trigger | Payload Schema | Retry Policy |
|-----------|---------|---------------|-------------|
| [event] | [When fired] | `{ ... }` | [Retries, backoff] |

- **Signature verification**: [e.g., HMAC-SHA256 in `X-Signature` header]
- **Delivery guarantee**: [At-least-once / Best-effort]

*If not applicable, write "N/A — no webhooks."*

---

## Traceability

### Endpoint ↔ Feature Map
| Endpoint | Powers Feature(s) | AIOU(s) |
|----------|------------------|---------|
| [endpoint] | FEAT-XXX | AIOU-XXX |

*Every screen and feature in the FEAT specs should be traceable to the API endpoints that power it.*

*This document is referenced by:*
- Development Wave 4 (API Layer) — Implementation blueprint
- Gate I4 — Verify all endpoints implemented with correct response codes
- Gate I8 — Verify all endpoints tested

*This document references:*
- All `specs/features/FEAT-XXX.md` — Feature-level API requirements
- `specs/architecture/database-design.md` — Data model powering responses
- `specs/adrs/ADR-XXX.md` — API style and framework decisions
```

- [ ] **Step 2: Commit**

```bash
git add templates/api-specification-template.md
git commit -m "feat: add API Design Specification template

Consolidated endpoint catalog generated at Phase 3.5. Includes
endpoint specs with all response codes, error code registry,
WebSocket specs, webhook specs, and endpoint-to-feature traceability."
```

---

## Task 6: Create the Operational Runbook Template

The framework gets code to Gate I8 but doesn't prepare the team to operate it. This template fills the operational readiness gap, generated during Development Wave 6 or post-Gate I8.

**Files:**
- Create: `templates/runbook-template.md`

- [ ] **Step 1: Create the Runbook template**

```markdown
# Operational Runbook: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Development Council — Wave 6 / Post-Gate I8
**Status**: Draft | Reviewed
**On-Call Contact**: [Team/Role]

---

## Operational Scenarios

*For each common operational scenario, document the full response procedure.*

### Scenario: [Scenario Name]

**Severity**: Critical / High / Medium / Low
**Category**: [Integration failure / Database / AI/LLM / Auth / Scheduled job / Scaling / Cache / Deployment]

**Symptoms**:
- [What alerts fire]
- [What users report]
- [What dashboards show]

**Diagnostic Steps**:
1. [Exact command or dashboard to check first]
2. [What to look for in logs — specific log query]
3. [How to confirm root cause]

**Resolution Steps**:
1. [Exact command or action to resolve]
2. [Verification that resolution worked]
3. [Post-resolution cleanup]

**Escalation Criteria**: [When to escalate, to whom]

**Post-Incident Checklist**:
- [ ] Root cause documented
- [ ] Fix verified in production
- [ ] Monitoring updated (if gap found)
- [ ] Stakeholders notified

---

## Required Scenarios Checklist

*Every runbook MUST cover these scenarios (mark N/A if not applicable):*

- [ ] Integration failure (per connected system — what happens when each external API is down)
- [ ] Database performance degradation
- [ ] AI/LLM service degradation or outage
- [ ] Authentication/SSO failure
- [ ] Scheduled job failure (data collection, report generation, etc.)
- [ ] Auto-scaling issues (Cloud Run / container scaling)
- [ ] Cache invalidation problems
- [ ] Full deployment procedure (step-by-step)
- [ ] Rollback procedure (step-by-step)
- [ ] Database backup and restore
- [ ] Secret rotation procedure
- [ ] New integration onboarding procedure

---

## Traceability

*This document is referenced by:*
- `handoffs/development-handoff.md` — Section 5 (Deployment Instructions)
- Validation Council — Production readiness assessment (P-track)

*This document references:*
- `specs/security/threat-model.md` — Failure modes from threat analysis
- `specs/architecture/api-specification.md` — Integration endpoints
- Monitoring & alerting configuration (from Phase 6 infrastructure spec)
```

- [ ] **Step 2: Commit**

```bash
git add templates/runbook-template.md
git commit -m "feat: add Operational Runbook template

New Development Council deliverable for production readiness.
Covers 12 mandatory operational scenarios with diagnostic steps,
resolution procedures, and escalation criteria."
```

---

## Task 7: Create the Tech Docs Checklist Template

A lightweight template that defines the technical documentation suite to generate post-Gate I8. Rather than a full template for each doc, this is a checklist and structure guide.

**Files:**
- Create: `templates/tech-docs-checklist.md`

- [ ] **Step 1: Create the checklist**

```markdown
# Technical Documentation Suite Checklist: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Development Council — Post-Gate I8
**Status**: Pending / Complete

> Generate these documents from the implemented codebase + spec documents. Each should enable a developer unfamiliar with the project to be productive within one day.

---

## Required Documents

### 1. README.md (Project Root)
- [ ] Project overview (2-3 sentences)
- [ ] Architecture summary with diagram reference
- [ ] Prerequisites (tools, accounts, access)
- [ ] Local development setup (step-by-step, copy-pasteable commands)
- [ ] Environment variable reference (every variable, purpose, example value)
- [ ] Running tests (unit, integration, E2E commands)
- [ ] Deployment instructions (or link to runbook)
- [ ] Contributing guidelines

### 2. ARCHITECTURE.md
- [ ] System architecture overview (readable in 15 minutes)
- [ ] Component map (what each directory/service does)
- [ ] Data flow summary
- [ ] Key design decisions with links to ADRs

### 3. API_GUIDE.md
- [ ] Authentication setup for API consumers
- [ ] Common request patterns with examples
- [ ] Error handling guide
- [ ] Rate limiting guide

### 4. INTEGRATION_GUIDE.md (if applicable)
- [ ] How to add a new integration adapter
- [ ] Template/boilerplate for a new adapter
- [ ] Testing checklist for new integrations
- [ ] Registration process

### 5. TROUBLESHOOTING.md
- [ ] Common development issues and solutions
- [ ] FAQ for new developers
- [ ] Links to operational runbook

---

## Traceability

*Source documents for generation:*
- `specs/architecture/api-specification.md` → API_GUIDE.md
- `specs/adrs/ADR-XXX.md` → ARCHITECTURE.md design decisions
- `specs/operations/runbook.md` → TROUBLESHOOTING.md operational links
- Actual codebase → README.md setup instructions
```

- [ ] **Step 2: Commit**

```bash
git add templates/tech-docs-checklist.md
git commit -m "feat: add Technical Documentation Suite checklist template

Defines 5 required docs (README, ARCHITECTURE, API_GUIDE,
INTEGRATION_GUIDE, TROUBLESHOOTING) generated post-Gate I8
from implemented codebase and spec documents."
```

---

## Task 8: Create the Document Dependency Graph

A new `.context/` governance file mapping which documents depend on which, enabling the AI to validate completeness and detect missing inputs at each phase.

**Files:**
- Create: `.context/document-dependencies.md`

- [ ] **Step 1: Create the dependency graph**

```markdown
# Document Dependency Graph

> This file maps the feed-forward dependency chain between all planning and development documents. Each phase workflow MUST read its **Required Inputs** before generating outputs. Gates verify that dependencies are satisfied.

---

## Dependency Map

```text
product-concept.md (user input)
    │
    ├──→ specs/business/brd.md [Phase 1→1.5]
    │       Requires: product-concept.md
    │
    ├──→ specs/features/feature-candidates.md [Phase 1.5]
    │       Requires: product-concept.md, brd.md (if exists)
    │
    ├──→ specs/scope-lock.md [Gate 1.5 PASS]
    │       Requires: feature-candidates.md
    │
    ├──→ specs/adrs/ADR-XXX.md [Phase 2]
    │       Requires: scope-lock.md, product-concept.md (constraints)
    │
    ├──→ specs/architecture/database-design.md [Phase 2]
    │       Requires: scope-lock.md, ADR-XXX.md (DB selection)
    │
    ├──→ specs/deep-dives/DIVE-XXX.md [Phase 2.5]
    │       Requires: scope-lock.md, ADR-XXX.md
    │
    ├──→ specs/features/FEAT-XXX.md [Phase 3]
    │       Requires: DIVE-XXX.md, scope-lock.md, brd.md (BR-XXX traceability)
    │
    ├──→ specs/prd-crosscutting.md [Phase 3→3.5]
    │       Requires: All FEAT-XXX.md, scope-lock.md, product-concept.md
    │
    ├──→ specs/aious/AIOU-XXX.md [Phase 3.5]
    │       Requires: FEAT-XXX.md, prd-crosscutting.md (NFR thresholds)
    │
    ├──→ specs/architecture/api-specification.md [Phase 3.5]
    │       Requires: All FEAT-XXX.md (API sections), database-design.md, ADR-XXX.md
    │
    ├──→ specs/connectivity-matrix.md [Phase 3.5]
    │       Requires: DIVE-XXX.md (Section 5), All AIOU-XXX.md
    │
    ├──→ specs/wave-summary.md [Phase 3.5]
    │       Requires: All AIOU-XXX.md
    │
    ├──→ specs/security/threat-model.md [Phase 4]
    │       Requires: ADR-XXX.md, api-specification.md, prd-crosscutting.md (Security NFRs)
    │
    ├──→ specs/testing/test-plan.md [Phase 5]
    │       Requires: prd-crosscutting.md (NFR targets), api-specification.md, FEAT-XXX.md
    │
    ├──→ specs/infrastructure/ [Phase 6]
    │       Requires: ADR-XXX.md, prd-crosscutting.md (Scalability/Availability NFRs)
    │       Outputs: ci-cd-spec.md, monitoring-plan.md
    │
    ├──→ specs/sprint/sprint-plan.md [Phase 7]
    │       Requires: wave-summary.md, AIOU-XXX.md, brd.md (priorities)
    │
    ├──→ handoffs/planning-handoff.md [Gate 8 PASS]
    │       Requires: ALL of the above
    │
    ├──→ [Development Waves 0-6]
    │       Wave 2 requires: database-design.md
    │       Wave 4 requires: api-specification.md
    │       Wave 5 requires: ui-design-plan.md, design-system.md
    │
    ├──→ specs/operations/runbook.md [Dev Wave 6 / Post-Gate I8]
    │       Requires: api-specification.md, threat-model.md, monitoring-plan.md
    │
    └──→ docs/ (Tech Documentation Suite) [Post-Gate I8]
            Requires: api-specification.md, ADR-XXX.md, runbook.md, actual codebase
```

---

## Per-Phase Required Inputs

| Phase | Required Inputs (MUST read before generating) |
|-------|-----------------------------------------------|
| 1 (Discovery) | `product-concept.md` |
| 1→1.5 (BRD) | `product-concept.md` |
| 1.5 (Deliberation) | `product-concept.md`, `specs/business/brd.md` (if Standard/Enterprise) |
| 2 (Architecture) | `specs/scope-lock.md`, `product-concept.md` (constraints section) |
| 2.5 (Deep-Dive) | `specs/scope-lock.md`, `specs/adrs/ADR-XXX.md`, `specs/architecture/database-design.md` |
| 3 (Features) | `specs/deep-dives/DIVE-XXX.md`, `specs/scope-lock.md`, `specs/business/brd.md` (BR-XXX IDs) |
| 3→3.5 (PRD Cross-Cutting) | All `specs/features/FEAT-XXX.md`, `specs/scope-lock.md` |
| 3.5 (AIOUs) | All `FEAT-XXX.md`, `specs/prd-crosscutting.md`, `specs/architecture/database-design.md` |
| 3.5 (API Spec) | All `FEAT-XXX.md` API sections, `specs/architecture/database-design.md` |
| 4 (Security) | `specs/adrs/ADR-XXX.md`, `specs/architecture/api-specification.md`, `specs/prd-crosscutting.md` §1 Security |
| 5 (Testing) | `specs/prd-crosscutting.md` (NFR targets), `specs/architecture/api-specification.md`, `FEAT-XXX.md` |
| 6 (Infrastructure) | `specs/adrs/ADR-XXX.md`, `specs/prd-crosscutting.md` §1 Scalability/Availability |
| 7 (Sprint) | `specs/wave-summary.md`, `AIOU-XXX.md`, `specs/business/brd.md` (priorities) |
| 8 (Launch Ready) | ALL above documents |
| Dev Wave 2 | `specs/architecture/database-design.md` |
| Dev Wave 4 | `specs/architecture/api-specification.md` |
| Dev Wave 5 | `council-state/development/ui-design-plan.md`, `design-system.md` |
| Dev Wave 6 | `specs/connectivity-matrix.md`, `specs/operations/runbook.md` (generate if missing) |
| Post-Gate I8 | `templates/tech-docs-checklist.md`, all specs, actual codebase |

---

## Governance Mode Overrides

| Document | Lightweight | Standard | Enterprise |
|----------|------------|----------|------------|
| BRD (`specs/business/brd.md`) | OPTIONAL | REQUIRED | REQUIRED |
| PRD Cross-Cutting (`specs/prd-crosscutting.md`) | OPTIONAL | REQUIRED | REQUIRED |
| Database Design (`specs/architecture/database-design.md`) | OPTIONAL | REQUIRED | REQUIRED |
| API Specification (`specs/architecture/api-specification.md`) | OPTIONAL | REQUIRED | REQUIRED |
| Runbook (`specs/operations/runbook.md`) | OPTIONAL | RECOMMENDED | REQUIRED |
| Tech Docs Suite (`docs/`) | RECOMMENDED | REQUIRED | REQUIRED |

*OPTIONAL = Skip if <8 features and user doesn't request it.*
*RECOMMENDED = Generate unless user explicitly opts out.*
*REQUIRED = Must exist for gate to pass.*
```

- [ ] **Step 2: Commit**

```bash
git add .context/document-dependencies.md
git commit -m "feat: add document dependency graph to .context/

Maps feed-forward dependency chain between all planning and
development documents. Defines per-phase required inputs and
governance mode overrides for new playbook documents."
```

---

## Task 9: Create the Consistency Audit Template

The playbook's "run a consistency audit after each wave" concept, adapted as a gate-level verification step.

**Files:**
- Create: `.context/consistency-audit-template.md`

- [ ] **Step 1: Create the consistency audit template**

```markdown
# Cross-Document Consistency Audit

> Run this audit at each gate boundary. The AI reviews all documents produced in the completed phase for internal consistency, contradictions, and gaps.

---

## Audit Prompt Template

*Insert the documents listed for each gate, then execute this prompt:*

```text
You are a Technical Program Manager performing a cross-document consistency audit. Review the following documents for internal consistency. For each issue found, report:

1. **Documents in conflict**: [Which two+ documents contradict]
2. **The conflict**: [What specifically is inconsistent]
3. **Severity**: BLOCKING (must fix before gate PASS) / WARNING (note and proceed)
4. **Recommended resolution**: [Which document should be authoritative]

Check for:
- Feature names/IDs that differ between documents
- Technical decisions in one doc that contradict ADRs
- API contracts in FEAT specs that don't match API Specification
- Data requirements that don't match Database Design
- NFR targets that are inconsistent across documents
- Security requirements that conflict with architecture decisions
- Requirement IDs (BR-XXX → FEAT-XXX → AIOU-XXX) that break traceability
- Scope items in one doc missing from another

BLOCKING issues: Feature missing from scope-lock but present in handoff, contradictory technical decisions, broken traceability chains.
WARNING issues: Minor naming inconsistencies, style differences, non-critical gaps.
```

---

## Gate-Specific Document Sets

### At Gate 1.5
Audit these documents together:
- `product-concept.md`
- `specs/business/brd.md` (if exists)
- `specs/features/feature-candidates.md`

### At Gate 3.5
Audit these documents together:
- `specs/scope-lock.md`
- All `specs/features/FEAT-XXX.md`
- All `specs/aious/AIOU-XXX.md`
- `specs/prd-crosscutting.md` (if exists)
- `specs/architecture/api-specification.md` (if exists)
- `specs/architecture/database-design.md` (if exists)
- `specs/connectivity-matrix.md`

### At Gate 8
Audit these documents together:
- ALL specs/* documents
- `handoffs/planning-handoff.md`
- Cross-reference everything against `specs/scope-lock.md`

### At Gate I4
Audit these documents together:
- `specs/architecture/api-specification.md` (planned) vs implemented endpoints
- `specs/architecture/database-design.md` (planned) vs implemented schema

### At Gate I8
Audit these documents together:
- `handoffs/development-handoff.md` vs `specs/wave-summary.md` (AIOU counts match)
- `specs/connectivity-matrix.md` vs actual integration test results
- `specs/operations/runbook.md` vs actual deployment config

---

## Audit Result Format

```markdown
## Consistency Audit — Gate [N]

**Auditor**: [AI model identifier]
**Date**: [ISO 8601]
**Documents reviewed**: [count]

### BLOCKING Issues
| # | Documents | Conflict | Resolution |
|---|-----------|----------|------------|
| 1 | [docs] | [conflict] | [fix] |

### WARNINGS
| # | Documents | Issue | Notes |
|---|-----------|-------|-------|
| 1 | [docs] | [issue] | [notes] |

**Audit verdict**: CLEAN / [N] BLOCKING issues must be resolved
```
```

- [ ] **Step 2: Commit**

```bash
git add .context/consistency-audit-template.md
git commit -m "feat: add cross-document consistency audit template

Gate-level verification that checks for contradictions, broken
traceability, and gaps across all spec documents. Defines
gate-specific document sets and blocking vs warning severity."
```

---

## Task 10: Modify Planning Start Workflow — Add BRD Generation Step

Insert a BRD generation step between Phase 1 (Discovery) completion and Phase 1.5 (Deliberation). The BRD is generated from the product concept and feeds into feature identification.

**Files:**
- Modify: `.agent/workflows/planning-start.md`

- [ ] **Step 1: Read the current workflow**

Run: Read `.agent/workflows/planning-start.md` in full to locate the exact insertion point. The BRD step goes after Step 4A/4B (Thoroughness Protocol complete) and before the transition to Phase 1.5.

- [ ] **Step 2: Insert BRD generation step after Thoroughness Protocol**

After the Thoroughness Protocol (T1-T5) completes and before the Phase 1.5 navigation instruction, insert:

```markdown
### Step 4C: Generate Business Requirements Document (BRD)

> **Governance check**: Read `config.yml → governance_mode`. If `lightweight`, SKIP this step (BRD is optional). If `standard` or `enterprise`, this step is MANDATORY.

1. Read `.context/document-dependencies.md` — confirm BRD dependencies are satisfied (product-concept.md exists)
2. Read `templates/brd-template.md` for the required structure
3. Generate `specs/business/brd.md` using the product concept as input:
   - **Section 2 (Business Objectives)**: Extract from product-concept.md Vision + Problem Statement + Success Metrics
   - **Section 3 (Stakeholder Analysis)**: Derive from product-concept.md Target Users + Organizational Context
   - **Section 5 (Functional Requirements)**: Create BR-XXX IDs for each business capability implied by Core Features
   - **Section 7 (Integration Requirements)**: Extract from Organizational Context → Existing Technology Environment
   - **Section 9 (ROI Analysis)**: Use Success Metrics + Constraints to estimate
   - Flag all assumptions with `[ASSUMPTION: ...]`
4. Present BRD summary to user for review
5. Update `council-state/planning/WORKING-MEMORY.md` with BRD status
6. Record in `progress.md`: "BRD generated: specs/business/brd.md"
```

- [ ] **Step 3: Add BRD to the Handoff Criteria section**

In the Handoff Criteria section of planning-start.md, add to the list of artifacts that feed the planning handoff:

```markdown
- `specs/business/brd.md` (if Standard/Enterprise mode — BR-XXX IDs referenced by FEAT specs)
```

- [ ] **Step 4: Commit**

```bash
git add .agent/workflows/planning-start.md
git commit -m "feat: add BRD generation step to planning-start workflow

Inserts Step 4C after Thoroughness Protocol. Generates BRD from
product concept with BR-XXX requirement IDs. Optional in Lightweight
mode, mandatory in Standard/Enterprise."
```

---

## Task 11: Modify Phase 2 Workflow — Add Database Design Document

Add the Database Design Document as a Phase 2 deliverable generated alongside ADRs, after the database technology decision ADR is made.

**Files:**
- Modify: `.agent/workflows/planning-phase-2.md`

- [ ] **Step 1: Read the current workflow**

Run: Read `.agent/workflows/planning-phase-2.md` in full to locate exact insertion point. The Database Design step goes after Step 4 (ADRs created) and before Step 5 (Architecture Diagrams).

- [ ] **Step 2: Insert Database Design Document generation after ADR creation**

After Step 4 (Create Architecture Decision Records) and before Step 5 (Architecture Diagrams), insert:

```markdown
### Step 4B: Generate Database Design Document

> **Governance check**: Read `config.yml → governance_mode`. If `lightweight`, SKIP this step. If `standard` or `enterprise`, this step is MANDATORY.

1. Read `templates/database-design-template.md` for required structure
2. Read the database technology ADR (created in Step 4) for technology selection
3. Read `specs/scope-lock.md` for feature inventory driving data requirements
4. Generate `specs/architecture/database-design.md`:
   - **Section 1 (Overview)**: Derive entity groups from feature scope
   - **Section 2 (Schema Design)**: Define tables for each data entity implied by features in scope-lock.md. For each table include: columns, types, constraints, indexes, estimated row count, lifecycle.
   - **Section 3 (Relationships)**: Define all FK relationships with cardinality and cascade behavior
   - **Section 4 (Enums)**: Define all enumeration types
   - **Section 5 (Time-Series)**: If monitoring/metrics features exist, define partitioning and retention
   - **Section 6 (Caching)**: Define cache keys, TTLs, invalidation triggers based on access patterns
   - **Section 7 (Migration)**: Specify tooling per ADR, naming convention, rollback approach
   - **Section 8 (Security)**: RLS policies, roles, connection security, PII handling
   - Flag areas needing more feature detail with `[REQUIRES FEAT SPEC: ...]`
5. Cross-reference: Verify every feature in scope-lock.md has at least one table supporting its data needs
6. Update WORKING-MEMORY.md with Database Design status
```

- [ ] **Step 3: Update Phase Completion Criteria**

In Step 7 (Phase Completion Criteria), add to the checklist:

```markdown
- [ ] Database Design Document created (or N/A if Lightweight mode)
- [ ] Every feature in scope-lock.md has supporting data model
```

- [ ] **Step 4: Commit**

```bash
git add .agent/workflows/planning-phase-2.md
git commit -m "feat: add Database Design Document to Phase 2 workflow

New Step 4B generates specs/architecture/database-design.md after
ADRs are created. Includes full schema design, relationships,
indexes, caching, and migration strategy. Optional in Lightweight."
```

---

## Task 12: Modify Phase 3.5 Workflow — Add API Specification and PRD Cross-Cutting

Add two new document generation steps to Phase 3.5: the consolidated PRD cross-cutting specs (generated before AIOU decomposition) and the API specification (generated after AIOU decomposition).

**Files:**
- Modify: `.agent/workflows/planning-phase-3-5.md`

- [ ] **Step 1: Read the current workflow**

Run: Read `.agent/workflows/planning-phase-3-5.md` in full.

- [ ] **Step 2: Insert PRD Cross-Cutting generation before AIOU decomposition**

After Step 2 (Review Feature Specs) and before Step 3 (Decompose into AIOUs), insert:

```markdown
### Step 2B: Generate Cross-Cutting Product Requirements

> **Governance check**: If `lightweight`, SKIP. If `standard` or `enterprise`, MANDATORY.

1. Read `templates/prd-crosscutting-template.md` for required structure
2. Read ALL `specs/features/FEAT-XXX.md` files
3. Read `product-concept.md` (Organizational Context, Constraints sections)
4. Generate `specs/prd-crosscutting.md`:
   - **Section 1 (NFRs)**: Synthesize performance, scalability, availability, security, compliance, accessibility, browser support, and i18n requirements from across all FEAT specs and product-concept constraints. Resolve conflicts (if FEAT-001 says <200ms and FEAT-005 says <500ms, use the stricter threshold).
   - **Section 2 (AI/ML)**: Consolidate all AI-powered features across FEAT specs. Define quality thresholds, fallback behavior, prompt management, and cost budget.
   - **Section 3 (Integrations)**: Consolidate all external system integrations. Define rate limits, error handling, and fallback behavior per integration.
   - **Section 4 (Release Phasing)**: Map FEAT-XXX specs to release phases per product-concept priorities.
   - **Section 5 (Open Questions)**: Aggregate unanswered questions from all FEAT specs.
5. Present summary to user for review of NFR targets
6. Update WORKING-MEMORY.md
```

- [ ] **Step 3: Insert API Specification generation after AIOU decomposition**

After Step 6 (Create Wave Summary) and before Step 7 (Phase Completion Criteria), insert:

```markdown
### Step 6B: Generate API Design Specification

> **Governance check**: If `lightweight`, SKIP. If `standard` or `enterprise`, MANDATORY.

1. Read `templates/api-specification-template.md` for required structure
2. Read ALL `specs/features/FEAT-XXX.md` — extract "API Requirements" / "API Contracts" sections
3. Read `specs/architecture/database-design.md` — data model informs response schemas
4. Read relevant ADRs (API style, auth approach)
5. Generate `specs/architecture/api-specification.md`:
   - **Section 1 (Principles)**: Naming, versioning, pagination, filtering conventions per ADRs
   - **Section 2 (Auth)**: Auth flow, header format, role-based access per security ADR
   - **Section 3 (Endpoints)**: For EACH API endpoint across ALL FEAT specs:
     - HTTP method + path
     - Auth requirement
     - Request schema (params, body, validation rules)
     - Response schemas for ALL status codes (200, 400, 401, 403, 404, 500)
     - Group by module/domain matching FEAT spec organization
   - **Section 4 (WebSocket)**: If any FEAT spec requires real-time features
   - **Section 5 (Error Handling)**: Standard error envelope + error code registry
   - **Section 6 (Webhooks)**: If any FEAT spec requires outbound notifications
   - **Traceability table**: Map every endpoint to its FEAT-XXX and AIOU-XXX
6. Cross-reference: Verify every FEAT spec's API requirements appear in the specification
7. Update WORKING-MEMORY.md
```

- [ ] **Step 4: Update Phase Completion Criteria**

In Step 7 (Phase Completion Criteria), add to both batched and non-batched checklists:

```markdown
- [ ] PRD cross-cutting specs created (or N/A if Lightweight)
- [ ] API specification created with all endpoints (or N/A if Lightweight)
- [ ] API endpoint ↔ FEAT traceability table complete
```

- [ ] **Step 5: Commit**

```bash
git add .agent/workflows/planning-phase-3-5.md
git commit -m "feat: add PRD cross-cutting and API specification to Phase 3.5

Step 2B generates consolidated NFRs, AI/ML, and integration specs.
Step 6B generates full API specification with endpoint catalog.
Both optional in Lightweight, mandatory in Standard/Enterprise."
```

---

## Task 13: Enrich Planning Supporting Specs — All Four Sub-Phases

Enrich Phases 4-7 with deeper structure from the playbook: STRIDE + trust zones for security, multi-level test strategy for testing, detailed CI/CD + monitoring + SLI/SLOs for infrastructure, and critical path + risk register for sprint planning.

**Files:**
- Modify: `.agent/workflows/planning-supporting-specs.md`

- [ ] **Step 1: Read the current workflow**

Run: Read `.agent/workflows/planning-supporting-specs.md` in full.

- [ ] **Step 2: Enrich Sub-Phase A (Security / Phase 4) with STRIDE trust zones and controls matrix**

In Sub-Phase A, after the existing step A1 (Asset Inventory), insert a new step:

```markdown
A1b. **Trust Zone Mapping** — Define trust boundaries:
   - Identify where data crosses trust zones: user browser → API → services → database → external APIs → AI provider
   - For each boundary crossing, document: data sensitivity classification (public/internal/confidential/restricted), encryption in transit, authentication mechanism
   - Visual: Describe the trust zone diagram showing system boundaries
```

After existing step A2 (Threat Modeling STRIDE), add enhancement:

```markdown
A2b. **Security Controls Matrix** — For each STRIDE threat identified:
   | Threat ID | Description | Risk Rating | Control Type | Control Description | Validation Method |
   - Control types: Preventive, Detective, Corrective
   - Validation method: How to verify the control works (specific test or check)
   - Reference: Map controls to `specs/prd-crosscutting.md` §1 Security NFRs (if exists)
```

After A4 (Security Architecture), add:

```markdown
A4b. **Attack Surface Analysis** — Map every entry point:
   - Web application (frontend routes)
   - API endpoints (reference `specs/architecture/api-specification.md` if exists)
   - WebSocket connections
   - Scheduled jobs / cron
   - Third-party integrations (inbound and outbound)
   - AI/LLM interaction surface (prompt injection, data leakage risks)
```

Update Checkpoint A to add:

```markdown
- [ ] Trust zones mapped
- [ ] Security controls matrix complete
- [ ] Attack surface documented
```

- [ ] **Step 3: Enrich Sub-Phase B (Testing / Phase 5) with multi-level structure and AI testing**

In Sub-Phase B, enhance step B1 (Define Test Levels) to add:

```markdown
B1b. **Integration Test Specifications** — For each external system integration:
   - Mock/stub strategy (how to test without the real system)
   - Contract testing approach (Pact, schema validation, etc.)
   - Data fixture requirements
   - Failure scenario tests: timeout, auth failure, malformed response, rate limit hit
   - Reference: `specs/architecture/api-specification.md` §5 Error Handling (if exists)

B1c. **Performance Test Plan** — Define:
   - Load profiles: [concurrent users], [request rates]
   - Performance budgets per endpoint: reference `specs/prd-crosscutting.md` §1 Performance NFRs (if exists)
   - Stress test scenarios (2x, 5x, 10x expected load)
   - Soak test duration and monitoring approach
   - Performance regression detection method

B1d. **AI Output Quality Testing** (if AI features exist) — Define:
   - Quality assessment criteria for AI-generated content
   - Hallucination detection test cases
   - Prompt regression testing approach (when prompt changes, what tests validate output quality)
   - Human-in-the-loop test scenarios
   - Reference: `specs/prd-crosscutting.md` §2 AI/ML Requirements (if exists)
```

Update Checkpoint B to add:

```markdown
- [ ] Integration mock strategies defined
- [ ] Performance test profiles defined
- [ ] AI quality testing defined (or N/A)
```

- [ ] **Step 4: Enrich Sub-Phase C (Infrastructure / Phase 6) with detailed CI/CD, monitoring, and SLI/SLOs**

In Sub-Phase C, enhance step C2 (CI/CD Pipeline) to be more prescriptive:

```markdown
C2. **CI/CD Pipeline Specification** — Design complete pipeline:
   1. Repository structure (mono-repo vs. multi-repo — reference ADRs)
   2. Branch strategy (main, develop, feature, release branches)
   3. Pipeline stages with specific tools:
      ```
      Lint → Unit Test → Build → Security Scan → Deploy Staging → Integration Test → Deploy Production
      ```
   4. For each stage: trigger conditions, failure handling, required approvals
   5. Environment promotion flow (dev → staging → production)
   6. Secret injection strategy (e.g., GCP Secret Manager, AWS Secrets Manager)
   7. Container strategy (if applicable): multi-stage Docker builds, layer caching
   8. Database migration integration in pipeline
   9. Rollback automation: when triggered, what happens, how fast
   10. Pipeline monitoring and alerting
   - Save to: `specs/infrastructure/ci-cd-spec.md`
```

Enhance step C3 (Monitoring & Observability) to add SLI/SLOs:

```markdown
C3. **Monitoring & Observability Plan** — Comprehensive coverage:
   1. Logging: Structured JSON format, required fields on every log line, aggregation tool
   2. Application metrics: Custom metrics to instrument, collection method
   3. Infrastructure metrics: Cloud-native monitoring configuration
   4. Business metrics: Data freshness, feature usage, integration health
   5. Alerting rules: For each alert — condition, severity, notification channel, runbook link
      | Alert | Condition | Severity | Channel | Runbook |
   6. Dashboards: Operational dashboard spec, executive health dashboard spec
   7. Uptime monitoring: Synthetic checks for critical user paths
   8. Distributed tracing: Implementation approach
   9. **SLI/SLO definitions**:
      | SLI | SLO Target | Measurement | Alerting Threshold |
      | Request latency (p99) | <500ms | [Source] | >500ms for 5min |
      | Availability | 99.9% | [Source] | <99.9% rolling 1hr |
      | Error rate | <1% | [Source] | >1% for 5min |
   10. On-call and escalation procedures
   - Save to: `specs/infrastructure/monitoring-plan.md`
```

Update Checkpoint C to add:

```markdown
- [ ] CI/CD pipeline spec saved to specs/infrastructure/ci-cd-spec.md
- [ ] Monitoring plan saved to specs/infrastructure/monitoring-plan.md
- [ ] SLI/SLO definitions complete
- [ ] Alerting rules defined with runbook links
```

- [ ] **Step 5: Enrich Sub-Phase D (Sprint Planning / Phase 7) with critical path and risk register**

In Sub-Phase D, after step D2 (Sprint Organization), insert:

```markdown
D2b. **Critical Path Analysis** — For each phase/sprint:
   - Identify the longest dependency chain
   - Flag tasks that, if delayed, push the entire phase
   - Document: Critical task ID | Why critical | Buffer allocated | Mitigation if delayed

D2c. **Risk Register** — For each identified risk:
   | Risk ID | Description | Probability | Impact | Mitigation Strategy | Owner | Contingency |
   |---------|-------------|-------------|--------|--------------------|----|------------|
   | R-001 | [Description] | High/Med/Low | High/Med/Low | [Strategy] | [Role] | [Plan B] |
   
   Include at minimum: API access risks (per integration), AI output quality risks, performance risks, scope creep risks, single-point-of-failure risks, key-person dependency risks.

D2d. **Definition of Done (Global)** — What "done" means for any task in this project:
   - [ ] Code complete with tests (per AIOU acceptance criteria)
   - [ ] Test coverage ≥80% for modified code
   - [ ] Security scan passed (no high/critical)
   - [ ] Documentation updated (if API/schema changed)
   - [ ] Code review completed
   - [ ] Deployed to staging and verified
```

Update Checkpoint D to add:

```markdown
- [ ] Critical path identified per sprint
- [ ] Risk register with minimum 5 risks
- [ ] Global Definition of Done documented
```

- [ ] **Step 6: Commit**

```bash
git add .agent/workflows/planning-supporting-specs.md
git commit -m "feat: enrich Phases 4-7 with playbook depth

Phase 4: Add trust zone mapping, security controls matrix, attack
surface analysis. Phase 5: Add integration test specs, performance
test plan, AI quality testing. Phase 6: Detailed CI/CD spec,
monitoring plan with SLI/SLOs. Phase 7: Critical path analysis,
risk register, global Definition of Done."
```

---

## Task 14: Update Gate Criteria — Add New Criteria for Playbook Documents

Add gate criteria that verify the existence and quality of new playbook documents at each gate.

**Files:**
- Modify: `.context/gate-criteria.md`

- [ ] **Step 1: Read the current gate criteria**

Run: Read `.context/gate-criteria.md` in full to confirm line numbers and formatting.

- [ ] **Step 2: Add BRD criterion to Gate 1.5**

After existing criterion 10 (Complexity classified), add:

```markdown
| 11 | BRD exists (Standard/Enterprise) | `specs/business/brd.md` exists with all 10 sections (or N/A if Lightweight) |
```

Update the Gate 1.5 Verification template to add:

```markdown
- [ ] BRD exists: YES/NO/N/A (Lightweight)
```

- [ ] **Step 3: Add new criteria to Gate 3.5**

After existing criterion 11 (FEAT spec completeness), add:

```markdown
| 12 | PRD cross-cutting exists (Standard/Enterprise) | `specs/prd-crosscutting.md` exists with NFR targets defined (or N/A if Lightweight) |
| 13 | API specification exists (Standard/Enterprise) | `specs/architecture/api-specification.md` exists with all endpoints from FEAT specs (or N/A if Lightweight) |
| 14 | Database design exists (Standard/Enterprise) | `specs/architecture/database-design.md` exists (or N/A if Lightweight) |
| 15 | Cross-document consistency | Consistency audit run (per `.context/consistency-audit-template.md`): 0 BLOCKING issues |
```

Update the Gate 3.5 Verification template to add:

```markdown
- [ ] PRD cross-cutting: YES/NO/N/A | API spec: YES/NO/N/A | DB design: YES/NO/N/A
- [ ] Consistency audit: CLEAN / ___ BLOCKING issues
```

- [ ] **Step 4: Add consistency audit criterion to Gate 8**

After existing criterion 8 (Handoff validates against schema), add:

```markdown
| 9 | Cross-document consistency | Consistency audit run: 0 BLOCKING issues across all specs |
| 10 | BRD traceability (Standard/Enterprise) | Every BR-XXX in BRD has ≥1 FEAT spec covering it (or N/A if Lightweight) |
```

Update the Gate 8 Verification template to add:

```markdown
- [ ] Consistency audit: CLEAN / ___ BLOCKING issues
- [ ] BRD traceability: ___/___ BR-XXX covered by FEAT specs (or N/A)
```

- [ ] **Step 5: Add API spec verification to Gate I4**

After existing criterion 12 (Color palette defined), add:

```markdown
| 13 | API spec coverage (Standard/Enterprise) | All implemented endpoints exist in `specs/architecture/api-specification.md` (or N/A if Lightweight) |
```

- [ ] **Step 6: Add Runbook and Tech Docs criteria to Gate I8**

After existing criterion 16 (Interactive elements wired), add:

```markdown
| 17 | Runbook exists (Enterprise) | `specs/operations/runbook.md` exists with all applicable scenarios from checklist (or N/A if Lightweight/Standard) |
| 18 | Tech docs generated (Standard/Enterprise) | `docs/` contains README.md and ARCHITECTURE.md at minimum (or N/A if Lightweight) |
| 19 | Cross-document consistency | Consistency audit run: 0 BLOCKING issues |
```

Update the Gate I8 Verification template to add:

```markdown
- [ ] Runbook: YES/NO/N/A | Tech docs: YES/NO/N/A
- [ ] Consistency audit: CLEAN / ___ BLOCKING issues
```

- [ ] **Step 7: Commit**

```bash
git add .context/gate-criteria.md
git commit -m "feat: add playbook document criteria to gates 1.5, 3.5, 8, I4, I8

Gate 1.5: BRD exists. Gate 3.5: PRD cross-cutting, API spec, DB
design, consistency audit. Gate 8: Consistency audit, BRD
traceability. Gate I4: API spec coverage. Gate I8: Runbook, tech
docs, consistency audit."
```

---

## Task 15: Update Governance Modes — Playbook Document Requirements per Mode

Update governance-modes.md to define which playbook documents are required, optional, or skipped per governance mode.

**Files:**
- Modify: `.context/governance-modes.md`

- [ ] **Step 1: Read the current governance modes**

Run: Read `.context/governance-modes.md` in full.

- [ ] **Step 2: Add Playbook Documents table**

After the existing Mode Definitions table, insert a new section:

```markdown
---

## Playbook Document Requirements per Mode

| Document | Location | Lightweight | Standard | Enterprise |
|----------|----------|------------|----------|------------|
| BRD | `specs/business/brd.md` | ❌ Skip | ✅ Required | ✅ Required |
| PRD Cross-Cutting | `specs/prd-crosscutting.md` | ❌ Skip | ✅ Required | ✅ Required |
| Database Design | `specs/architecture/database-design.md` | ❌ Skip | ✅ Required | ✅ Required |
| API Specification | `specs/architecture/api-specification.md` | ❌ Skip | ✅ Required | ✅ Required |
| CI/CD Spec (detailed) | `specs/infrastructure/ci-cd-spec.md` | ❌ Skip | ✅ Required | ✅ Required |
| Monitoring Plan | `specs/infrastructure/monitoring-plan.md` | ❌ Skip | ✅ Required | ✅ Required |
| Runbook | `specs/operations/runbook.md` | ❌ Skip | ⚠️ Recommended | ✅ Required |
| Tech Docs Suite | `docs/` | ⚠️ Recommended | ✅ Required | ✅ Required |
| Consistency Audits | At gates | ❌ Skip | ✅ Required | ✅ Required |

**⚠️ Recommended** = Generate unless user explicitly opts out. Not a gate-blocking requirement.
```

- [ ] **Step 3: Update the Lightweight Mode Details section**

In the "Lightweight Mode Details → Planning (Combined)" section, add:

```markdown
- **Playbook documents skipped** — BRD, PRD Cross-Cutting, Database Design, API Specification, CI/CD Spec, Monitoring Plan, Runbook, Consistency Audits are all skipped. Features are small enough that per-feature FEAT specs and the planning handoff are sufficient.
- **Optional enrichments** — User can request any playbook document even in Lightweight mode by asking for it explicitly.
```

- [ ] **Step 4: Add note to Gate Activation table**

In the Governance Mode Activation table in gate-criteria.md, add a footnote:

```markdown
> **Playbook document gate criteria**: Criteria checking for BRD, PRD cross-cutting, API spec, Database Design, Runbook, Tech Docs, and Consistency Audits are automatically N/A in Lightweight mode. See `.context/governance-modes.md § Playbook Document Requirements` for the full matrix.
```

- [ ] **Step 5: Commit**

```bash
git add .context/governance-modes.md .context/gate-criteria.md
git commit -m "feat: define playbook document requirements per governance mode

BRD, PRD, DB Design, API Spec, CI/CD, Monitoring skip in Lightweight.
Required in Standard/Enterprise. Runbook recommended in Standard,
required in Enterprise. Consistency audits required in Standard+."
```

---

## Task 16: Update Council Planning Rules — Add Feed-Forward References and New Deliverables

Update the council-planning.md rules file to include the new deliverables in the Phase Progression table and add feed-forward reference guidance.

**Files:**
- Modify: `.agent/rules/council-planning.md`

- [ ] **Step 1: Read the current council planning rules**

Run: Read `.agent/rules/council-planning.md` in full.

- [ ] **Step 2: Update Phase Progression table with new deliverables**

Update the Phase Progression table to include new documents:

```markdown
| Phase | Name | Key Deliverable |
|-------|------|-----------------|
| 1 | Discovery | idea-intake.md |
| 1→1.5 | Business Analysis | **brd.md** (Standard/Enterprise) |
| 1.5 | Deliberation | feature-candidates.md |
| **Gate 1.5** | Feature Completeness | **GATE** |
| 2 | Architecture | ADR-XXX documents, **database-design.md** (Standard/Enterprise) |
| 2.5 | Feature Deep-Dive | DIVE-XXX analysis |
| 3 | Features | FEAT-XXX specifications |
| 3→3.5 | Cross-Cutting Specs | **prd-crosscutting.md** (Standard/Enterprise) |
| 3.5 | AIOU Decomposition | AIOU specs + waves + **api-specification.md** (Standard/Enterprise) |
| **Gate 3.5** | AIOU Decomposition | **GATE** |
| 4 | Security | threat-model.md (enriched: STRIDE + trust zones + controls matrix) |
| 5 | Testing | test-plan.md (enriched: multi-level + performance + AI quality) |
| 6 | Infrastructure | infrastructure-spec.md + **ci-cd-spec.md** + **monitoring-plan.md** |
| 7 | Sprint Planning | sprint-plan.md (enriched: critical path + risk register + DoD) |
| 8 | Launch Ready | planning-handoff.md |
```

- [ ] **Step 3: Add Feed-Forward Reference Protocol**

After the Phase Progression table, add:

```markdown
### Feed-Forward Reference Protocol

Before generating any deliverable, the agent MUST read all upstream documents listed in `.context/document-dependencies.md § Per-Phase Required Inputs`. This ensures:
1. No contradictions with prior decisions
2. Correct terminology and ID references (BR-XXX, FEAT-XXX, AIOU-XXX)
3. NFR targets and constraints are respected downstream

**Violation**: Generating a document without reading its required inputs is a PRH violation (Premature Completion — PRH-005).
```

- [ ] **Step 4: Commit**

```bash
git add .agent/rules/council-planning.md
git commit -m "feat: add playbook deliverables and feed-forward protocol to planning rules

Update Phase Progression table with BRD, database-design, PRD
cross-cutting, API spec, enriched Phases 4-7. Add Feed-Forward
Reference Protocol requiring upstream document reads per
document-dependencies.md."
```

---

## Task 17: Update Council Development Rules — Add Runbook, Tech Docs, and Feed-Forward References

Update council-development.md to reference new planning documents during development waves and add Runbook + Tech Docs generation.

**Files:**
- Modify: `.agent/rules/council-development.md`

- [ ] **Step 1: Read the current council development rules**

Run: Read `.agent/rules/council-development.md` in full.

- [ ] **Step 2: Add Database Design reference to Wave 2 context load**

In the AIOU Execution Protocol (step 0: Context Load), add:

```markdown
   - **Wave 2 additional context**: Read `specs/architecture/database-design.md` (if exists) — use as implementation blueprint for data layer AIOUs. Schema design, indexes, migration strategy are authoritative.
```

- [ ] **Step 3: Add API Specification reference to Wave 4 context load**

```markdown
   - **Wave 4 additional context**: Read `specs/architecture/api-specification.md` (if exists) — use as implementation blueprint for API layer AIOUs. Endpoint paths, request/response schemas, error codes, and auth requirements are authoritative.
```

- [ ] **Step 4: Add NFR reference to all waves**

```markdown
   - **All waves**: Read `specs/prd-crosscutting.md` §1 NFRs (if exists) — performance budgets, security requirements, and accessibility standards apply to all implementation work.
```

- [ ] **Step 5: Add Runbook and Tech Docs generation to post-Gate I8**

After the Gate I8 section, add:

```markdown
### Post-Gate I8: Operational Readiness Documents

> **Governance check**: Read `config.yml → governance_mode`.

**Step 1: Generate Operational Runbook** (Enterprise: REQUIRED | Standard: RECOMMENDED | Lightweight: SKIP)
1. Read `templates/runbook-template.md`
2. Read `specs/security/threat-model.md` — failure modes inform scenarios
3. Read `specs/architecture/api-specification.md` — integration endpoints inform failure scenarios
4. Read `specs/infrastructure/monitoring-plan.md` — alerting rules inform symptoms
5. Generate `specs/operations/runbook.md` covering all 12 mandatory scenarios from the checklist
6. Each scenario documents actual system behavior (not theoretical — this is post-implementation)

**Step 2: Generate Technical Documentation Suite** (Standard/Enterprise: REQUIRED | Lightweight: RECOMMENDED)
1. Read `templates/tech-docs-checklist.md`
2. Generate docs from actual implemented codebase:
   - `README.md` — setup, env vars, commands from actual package.json/Makefile
   - `ARCHITECTURE.md` — component map from actual directory structure, links to ADRs
   - `API_GUIDE.md` — from `specs/architecture/api-specification.md` + actual routes
   - `TROUBLESHOOTING.md` — common issues discovered during development
3. Verify all checklist items checked
```

- [ ] **Step 6: Commit**

```bash
git add .agent/rules/council-development.md
git commit -m "feat: add playbook document references and post-I8 docs to dev council

Wave 2 loads database-design.md, Wave 4 loads api-specification.md,
all waves reference prd-crosscutting.md NFRs. Post-Gate I8 generates
operational runbook and technical documentation suite."
```

---

## Task 18: Update Planning Handoff Schema — Add New Document References

Update the planning handoff schema to include references to the new playbook documents.

**Files:**
- Modify: `.context/handoff-schemas/planning-handoff.schema.md`

- [ ] **Step 1: Read the current schema**

Run: Read `.context/handoff-schemas/planning-handoff.schema.md` in full.

- [ ] **Step 2: Add new required fields to Section 2 (Architecture Summary)**

In Section 2 (Architecture Summary), add:

```markdown
- [ ] Database Design reference (`specs/architecture/database-design.md`) — or N/A if Lightweight
- [ ] API Specification reference (`specs/architecture/api-specification.md`) — or N/A if Lightweight
```

- [ ] **Step 3: Add new Section 2.5 (Business Requirements) or subsection**

After Section 2 (Architecture Summary) and before Section 3 (Feature Specifications), add:

```markdown
### 2b. Business Requirements (Standard/Enterprise only)
**Required fields**:
- [ ] BRD reference (`specs/business/brd.md`)
- [ ] Key business objectives summary (top 5 from BRD)
- [ ] BR-XXX → FEAT-XXX traceability confirmation
```

- [ ] **Step 4: Add new fields to Section 6 (Security Requirements)**

In Section 6 (Security Requirements), add:

```markdown
- [ ] Trust zone diagram reference
- [ ] Security controls matrix reference
- [ ] Attack surface analysis reference
```

- [ ] **Step 5: Add NFR summary to Section 7 (Infrastructure Requirements)**

In Section 7 (Infrastructure Requirements), add:

```markdown
- [ ] NFR targets summary (from `specs/prd-crosscutting.md` §1 — performance, scalability, availability)
- [ ] CI/CD pipeline spec reference (`specs/infrastructure/ci-cd-spec.md`) — or N/A if Lightweight
- [ ] Monitoring plan reference (`specs/infrastructure/monitoring-plan.md`) — or N/A if Lightweight
- [ ] SLI/SLO definitions
```

- [ ] **Step 6: Update Validation Checklist**

Add to the validation checklist:

```markdown
- [ ] Business Requirements present (Standard/Enterprise): YES/NO/N/A
- [ ] Database Design referenced: YES/NO/N/A
- [ ] API Specification referenced: YES/NO/N/A
- [ ] NFR targets in Infrastructure section: YES/NO/N/A
- [ ] Consistency audit result: CLEAN/N/A
```

- [ ] **Step 7: Commit**

```bash
git add .context/handoff-schemas/planning-handoff.schema.md
git commit -m "feat: add playbook document references to planning handoff schema

Add BRD reference (Section 2b), Database Design and API Spec
references (Section 2), trust zones and controls matrix (Section 6),
NFR targets and CI/CD/monitoring refs (Section 7)."
```

---

## Task 19: Update Development Handoff Schema — Add Runbook and Tech Docs

**Files:**
- Modify: `.context/handoff-schemas/development-handoff.schema.md`

- [ ] **Step 1: Read the current schema**

Run: Read `.context/handoff-schemas/development-handoff.schema.md` — already read, 64 lines.

- [ ] **Step 2: Add Runbook to Section 5 (Deployment Instructions)**

In Section 5, add:

```markdown
- [ ] Operational runbook reference (`specs/operations/runbook.md`) — or N/A if Lightweight/Standard
- [ ] SLI/SLO baselines from production (or "pending — first deploy")
```

- [ ] **Step 3: Add Technical Documentation section**

After Section 5 and before Section 6 (Verification & Sign-off), insert:

```markdown
### 5b. Technical Documentation (Standard/Enterprise only)
**Required fields**:
- [ ] README.md exists at project root
- [ ] ARCHITECTURE.md exists
- [ ] API_GUIDE.md exists (or N/A if no API)
- [ ] TROUBLESHOOTING.md exists
- [ ] All docs reference actual implemented state (not planning-phase specs)
```

- [ ] **Step 4: Update Validation Checklist**

Add:

```markdown
- [ ] Operational Runbook present: YES/NO/N/A
- [ ] Technical Documentation present: YES/NO/N/A (count: ___)
```

- [ ] **Step 5: Commit**

```bash
git add .context/handoff-schemas/development-handoff.schema.md
git commit -m "feat: add runbook and tech docs to development handoff schema

Section 5 adds runbook reference. New Section 5b requires tech docs
(README, ARCHITECTURE, API_GUIDE, TROUBLESHOOTING) for Standard/
Enterprise projects."
```

---

## Task 20: Final Verification — Cross-Reference All Changes

Verify that all modifications are internally consistent and the feed-forward dependency chain is unbroken.

**Files:**
- Read: All modified files (verification pass — no writes)

- [ ] **Step 1: Verify template count**

Run: List all files in `templates/` and confirm 6 new templates exist:
- `brd-template.md`
- `prd-crosscutting-template.md`
- `database-design-template.md`
- `api-specification-template.md`
- `runbook-template.md`
- `tech-docs-checklist.md`

Plus the enriched `product-concept.md` (modified, not new).

- [ ] **Step 2: Verify .context/ additions**

Run: List all files in `.context/` and confirm 2 new files exist:
- `document-dependencies.md`
- `consistency-audit-template.md`

- [ ] **Step 3: Verify gate criteria references match document-dependencies.md**

Run: Read `gate-criteria.md` and cross-reference every new criterion against the document paths in `document-dependencies.md`. Confirm:
- Gate 1.5 criterion 11 references `specs/business/brd.md` ✓
- Gate 3.5 criterion 12-15 reference correct paths ✓
- Gate 8 criteria 9-10 reference consistency audit and BRD traceability ✓
- Gate I4 criterion 13 references `specs/architecture/api-specification.md` ✓
- Gate I8 criteria 17-19 reference runbook, docs, consistency audit ✓

- [ ] **Step 4: Verify governance mode overrides are consistent**

Run: Read `governance-modes.md` Playbook Document Requirements table and cross-reference against gate criteria N/A conditions. Every "❌ Skip" in governance-modes.md should correspond to "or N/A if Lightweight" in gate criteria.

- [ ] **Step 5: Verify workflow modifications reference document-dependencies.md**

Run: Grep for `document-dependencies.md` in all modified workflow files. Confirm:
- `planning-start.md` Step 4C references it ✓
- `planning-phase-2.md` references it for DB design dependencies ✓
- `planning-phase-3-5.md` references it for PRD and API spec dependencies ✓

- [ ] **Step 6: Verify handoff schema sections are numbered consistently**

Run: Read both handoff schemas and confirm section numbers don't collide (2b and 5b are subsections, not renumbered sections).

- [ ] **Step 7: Run consistency audit on the plan itself**

Using the consistency audit template, verify:
- Every template referenced in a workflow exists in `templates/`
- Every spec path in gate criteria matches the spec path in the workflow that generates it
- Every governance mode override matches between `governance-modes.md` and `gate-criteria.md`
- No circular references in `document-dependencies.md`

- [ ] **Step 8: Commit verification results**

```bash
git add -A
git commit -m "chore: verify playbook integration — all cross-references consistent

Templates: 6 new + 1 enriched. Governance: 2 new .context files.
Gates: 8 new criteria across 5 gates. Workflows: 4 modified with
new steps. Handoff schemas: 2 updated. All cross-references verified."
```

---

## Summary of All Changes

| Category | Files | Changes |
|----------|-------|---------|
| **Templates** | 7 files (6 new, 1 modified) | BRD, PRD cross-cutting, Database Design, API Spec, Runbook, Tech Docs checklist, enriched Product Concept |
| **Governance** | 2 new `.context/` files | Document dependency graph, Consistency audit template |
| **Planning Workflows** | 4 modified | BRD step in planning-start, DB design in phase-2, PRD+API in phase-3-5, enriched phases 4-7 |
| **Development Rules** | 1 modified | Feed-forward references for Waves 2/4, post-I8 runbook + tech docs |
| **Gate Criteria** | 1 modified | 8 new criteria across Gates 1.5, 3.5, 8, I4, I8 |
| **Governance Modes** | 1 modified | Playbook document requirements table per mode |
| **Handoff Schemas** | 2 modified | New sections/fields for BRD, DB design, API spec, NFRs, runbook, tech docs |
| **Council Rules** | 2 modified | Phase Progression table, feed-forward protocol, new deliverables |

**Total: 20 files touched (8 new, 12 modified)**

**Governance impact**: Lightweight mode (<8 features) is unaffected — all new documents skip. Standard mode (8-25 features) gains 6 new required documents and consistency audits. Enterprise mode (25+ features) gains all of Standard plus mandatory runbook.
