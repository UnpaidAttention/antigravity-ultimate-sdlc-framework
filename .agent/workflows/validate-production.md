---
description: Production readiness assessment for component or system
skills_required:
  - production-readiness
  - operational-assessment
  - resilience-engineering
  - security-analysis
  - rarv-cycle
---

# Workflow: validate-production

Production readiness assessment for specific component or entire system.

---

## Lens / Skills / Model
**Lens**: `[Operations]` | **Model**: Claude Sonnet 4
> Apply session protocol per `council-validation.md`
---

## Trigger
`/validate-production [component]` or "Check production readiness"

## Behavior

1. Assess operational concerns (logging, monitoring, alerting)
2. Analyze failure modes
3. Evaluate performance under load
4. Check security hardening
5. Generate production readiness report

## Output

Use **Display Template** from `council-validation.md` to show: Production Readiness Assessment: [Component/System]

## Notes
- Be thorough and honest
- Consider real-world scenarios
- Identify ALL gaps before production
- Clear go/no-go recommendation
