---
description: Execute Audit Track A3 - Quality Assessment. Code quality, maintainability, and best practices evaluation.
skills_required:
  - systematic-evaluation
  - code-review-checklist
  - clean-code
  - verification-testing
  - rarv-cycle
---

# /audit-a3 - Quality Assessment

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Opus 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Prerequisites

- Gate A2 must be passed

If prerequisites not met:
```
Gate A2 not passed. Run /audit-gate-a2 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: A3 - Quality Assessment
- Set `Status`: in_progress

### Step 2: Quality Dimensions

#### Code Quality
- [ ] Consistent coding style
- [ ] Meaningful naming
- [ ] Appropriate comments
- [ ] No dead code
- [ ] DRY principles followed

#### Architecture Quality
- [ ] Separation of concerns
- [ ] Proper layering
- [ ] Dependency management
- [ ] Scalability considerations

#### Test Quality
- [ ] Adequate coverage
- [ ] Meaningful test cases
- [ ] No flaky tests
- [ ] Test maintainability

#### Documentation Quality
- [ ] API documentation
- [ ] Code comments
- [ ] README complete
- [ ] Setup instructions

### Step 3: Quality Scorecard

| Dimension | Score (1-10) | Notes |
|-----------|--------------|-------|
| Code Quality | [X] | [Notes] |
| Architecture | [X] | [Notes] |
| Testing | [X] | [Notes] |
| Documentation | [X] | [Notes] |
| Security | [X] | [Notes] |
| Performance | [X] | [Notes] |
| **Overall** | **[Avg]** | |

#### Security Scoring Rubric

| Score | Criteria |
|-------|---------|
| 9-10 | All OWASP Top 10 categories reviewed and mitigated. 0 high/critical findings. Security tests exist for all input points. |
| 7-8 | OWASP Top 10 reviewed. 0 critical, <=2 high findings with documented mitigations. Security tests exist for critical paths. |
| 5-6 | Automated scans clean but manual review incomplete. Some security tests missing. |
| 3-4 | Known high-severity findings unresolved. Missing security tests. |
| 1-2 | Critical vulnerabilities present. No security testing. |

**BLOCKING**: Security score < 7 -> Gate A3 FAIL. Resolve findings before proceeding.

### Step 4: Recommendations

Document improvement recommendations:
- Priority 1 (Must fix before release)
- Priority 2 (Should fix soon)
- Priority 3 (Nice to have)

### Step 5: Phase Completion Criteria

- [ ] Quality scorecard complete
- [ ] All critical defects logged
- [ ] Recommendations documented

### Step 6: Complete Phase

```
## A3: Quality Assessment - Complete

**Quality Score**: [X]/10
**Critical Issues**: [Y]
**Recommendations**: [Z]

**Next Step**: Run `/audit-gate-a3` to verify Gate A3 criteria
```

---
