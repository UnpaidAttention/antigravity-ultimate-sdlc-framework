---
description: Generate comprehensive final audit report
skills_required:
  - documentation-standards
  - report-generation
  - verification-testing
  - systematic-evaluation
  - rarv-cycle
---

# Audit Final Report Workflow

> Trigger: `/audit-report`

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Description
Generates the comprehensive final audit report after all phases complete.

## Pre-Conditions
- All Testing phases (T1-T5) complete
- All Audit phases (A1-A3) complete
- Enhancement ideas captured (for Validation Council)
- All defects logged and categorized

## Steps

1. **Verify Completeness**
   - Check all 11 phases marked complete
   - Verify all artifacts generated
   - Count total defects by severity
   - Generate verification Checklist Artifact

2. **Compile Testing Summary**
   - Gather T1 Feature Inventory
   - Summarize T2 Functional test results
   - Include T3 GUI analysis findings
   - List T4 Integration issues
   - Report T5 Performance/Security results

3. **Compile Audit Summary**
   - A1 Purpose Alignment Matrix
   - A2 Gap Analysis findings
   - A3 Quality Scorecard

4. **Compile Enhancement Proposals**
   - E1 Opportunity Register
   - E2 Creative Ideas (filtered)
   - E3 Prioritized Proposals

5. **Generate Executive Summary**
   - Overall quality assessment
   - Critical findings requiring immediate attention
   - Key recommendations
   - Enhancement roadmap

6. **Create Final Report Structure**
   Use **Display Template** from `council-audit.md` to show: Audit Report: [Project Name]

7. **Save and Export**
   - Generate Documentation Artifact
   - Save key findings to Knowledge Base
   - Mark audit complete

## Artifacts Generated
- Checklist Artifact: Completeness verification
- Documentation Artifact: Full audit report
- Report Artifact: Executive summary
