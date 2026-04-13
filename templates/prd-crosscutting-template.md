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
