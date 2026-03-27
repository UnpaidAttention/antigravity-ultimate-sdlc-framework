---
description: Validate planning handoff document before development
skills_required:
  - handoff-protocols
  - completeness-matrix
  - traceability-analysis
  - verification-testing
  - rarv-cycle
---

# Verify Planning Handoff

// turbo-all

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocols per `.agent/rules/council-development.md`

## Trigger
Run this workflow BEFORE starting any development work to ensure handoff quality.

## Steps

1. **Locate Handoff**
   - Find `planning-handoff.md` in project root
   - If missing: STOP and inform user Planning Council must complete first

2. **Validate Structure**
   Check for required sections:
   - [ ] Project Overview (name, description, stakeholders)
   - [ ] Architecture Summary (tech stack, key decisions)
   - [ ] Comprehensive Feature Specification (Phase 2.5 output)
   - [ ] AIOU Wave Summary (wave assignments)
   - [ ] AIOU Specifications (individual AIOU details)
   - [ ] Security Requirements
   - [ ] Infrastructure Requirements

3. **Validate Feature Specification**
   Check Comprehensive Feature Specification section:
   - [ ] Discovery Summary present (agent perspectives documented)
   - [ ] Feature Inventory by Category present
   - [ ] Feature Summary (all features in scope-lock.md represented)
   - [ ] Feature-to-AIOU Traceability table present
   - [ ] All features in scope-lock.md have detailed specifications
   - [ ] Feature dependencies mapped

4. **Validate AIOUs**
   For each AIOU in the handoff:
   - [ ] Has unique ID (AIOU-XXX format)
   - [ ] Has description
   - [ ] Has wave assignment (0-6)
   - [ ] Has size estimate (XS/S/M/L)
   - [ ] Has acceptance criteria (at least one)
   - [ ] Has dependencies listed (or "None")
   - [ ] Has parent feature reference (F-XXX)

5. **Validate Wave Integrity**
   - [ ] Wave 0 AIOUs have no dependencies on other AIOUs
   - [ ] Each wave's dependencies only reference earlier waves
   - [ ] No circular dependencies detected

6. **Validate Traceability**
   - [ ] Every AIOU maps to a feature in the Feature Specification
   - [ ] Every feature in scope-lock.md has at least one AIOU
   - [ ] Feature-to-AIOU coverage is complete

7. **Generate Verification Report**
   Create artifact with:
   - Total AIOU count
   - AIOUs per wave breakdown
   - Missing fields (if any)
   - Dependency validation results
   - PASS/FAIL verdict

## Outcomes

**PASS**: All validations successful
- Update `project-context.md` with handoff verification timestamp
- Proceed to `/dev-start`

**FAIL**: Validation errors found
- List all issues in verification report
- DO NOT proceed with development
- Inform user: "Planning handoff incomplete. Issues must be resolved before development."

## Output Format

Use **Display Template** from `council-development.md` to show: Handoff Verification Report
