---
description: Generate final planning-handoff.md for Development Council
skills_required:
  - handoff-protocols
  - documentation-standards
  - completeness-matrix
  - verification-testing
  - rarv-cycle
---

# Planning Handoff Workflow

> Trigger: `/planning-handoff`

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Sonnet 4.5
> Apply RARV cycle, session protocol per council-planning.md

## Description
Generates the final `planning-handoff.md` document for the Development Council.

## Pre-Conditions
- All phases 1-8 must be complete
- All feature matrices must exist
- All AIOU specifications must exist
- All ADRs must be documented

## Steps

1. **Verify Completeness**
   - Check all phases marked complete
   - Verify feature matrices exist for all features
   - Verify AIOU specs exist for all units
   - Generate verification Checklist Artifact

2. **Compile Handoff Document**
   - Assemble all feature matrices
   - Assemble all AIOU specifications organized by wave (0-6)
   - Assemble all ADRs
   - Include tech stack decisions
   - Include security requirements

4. **Generate Handoff Structure**
   Use **Display Template** from `council-planning.md` to show: Planning Handoff: [Project Name]

5. **Final Review**
   - Generate Documentation Artifact with full handoff
   - Save to Knowledge Base
   - Mark project ready for Development Council

## Artifacts Generated
- Checklist Artifact: Handoff verification
- Documentation Artifact: Complete planning-handoff.md
