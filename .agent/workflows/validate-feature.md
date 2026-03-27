---
description: Deep validation of feature through intent alignment and completeness
skills_required:
  - completeness-matrix
  - verification-testing
  - gap-analysis
  - purpose-alignment
  - rarv-cycle
---

# Workflow: validate-feature

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply session protocol per `council-validation.md`
---

Deep validation of a specific feature through intent alignment and completeness.

## Trigger
`/validate-feature [feature-name]` or "Validate [feature] feature"

## Behavior

1. Identify the feature to validate
2. Extract/review feature intent
3. Compare against implementation
4. Apply completeness matrix
5. Apply multi-lens analysis
6. Identify gaps and issues
7. Update intent-map.md and completeness-matrix.md

## Output

Use **Display Template** from `council-validation.md` to show: Feature Validation: [Feature Name]

## Notes
- Be thorough in intent extraction
- Score honestly against completeness dimensions
- Specific gap identification with file:line references
- Clear correction recommendations
