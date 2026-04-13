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
