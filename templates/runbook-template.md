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
