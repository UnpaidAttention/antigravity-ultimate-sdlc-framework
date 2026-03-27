---
description: Create comprehensive 8-section feature matrix specification
skills_required:
  - feature-spec
  - aiou-decomposition
  - documentation-standards
  - edge-case-handling
  - rarv-cycle
---

# Planning Feature Matrix Workflow

> Trigger: `/planning-feature`

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-planning.md

## Description

Creates a comprehensive 8-section feature matrix for a single feature. Ensures consistent, high-quality feature specifications that can be properly decomposed into AIOUs.

## Why This Workflow Exists

Feature specifications are the foundation of implementation. Incomplete or inconsistent specs lead to rework and quality issues. This workflow enforces the 8-section format that captures everything needed for successful implementation.

## Pre-Conditions

- Should be in Phase 3 (Features)
- Feature should be identified from requirements

## Steps

### Step 1: Enter Plan Mode

Switch to **Plan Mode** for thorough feature analysis. This ensures:
- Deep thinking about the feature
- Complete coverage of all sections
- Artifact generation for review

### Step 2: Gather Feature Information

Ask user for (or extract from requirements):
- Feature name
- Brief description
- Related user stories
- Related module/domain grouping

### Step 3: Create 8-Section Matrix

Generate a **Documentation Artifact** with this exact format:

Use **Display Template** from `council-planning.md` to show: Feature: [Feature Name]

#### 1. Overview & Priority
- **Description**: [Brief description]
- **Module/Domain**: [Related module or domain grouping]
- **Related Requirements**: [List]

#### 2. User Stories & Acceptance Criteria

```gherkin
Given [context]
When [action]
Then [expected result]
```

#### 3. Data Requirements

```json
// Request
{}

// Response
{}
```

#### 4. API Endpoints
- `[METHOD] /api/[endpoint]` — [Description]

#### 5. UI/UX Requirements

#### 6. Edge Cases & Error Handling

#### 7. Dependencies & Integration Points

#### 8. AIOU Candidates
### Step 4: Verify Completeness

Before finalizing, verify:
- [ ] All 8 sections are complete
- [ ] User stories have acceptance criteria
- [ ] Data model is clear
- [ ] API endpoints are defined
- [ ] UI requirements are actionable
- [ ] Edge cases are identified
- [ ] Dependencies are mapped
- [ ] AIOU candidates are reasonable

### Step 5: Save Feature Matrix

- Save to `specs/features/[feature-name].md` or append to features document
- Update `progress.md` with completion
- Update feature count in `project-context.md`

### Step 6: Knowledge Base

Save useful patterns to Knowledge Base:
- Domain-specific terminology
- Common edge cases for this type of feature
- API patterns used

## Artifacts Generated

- **Documentation Artifact**: Complete 8-section feature matrix

## Tips for Quality

1. **Be specific** - Vague specs lead to rework
2. **Think about errors** - What can go wrong?
3. **Consider scale** - Will this work at 10x volume?
4. **Trace to requirements** - Every feature needs a "why"
5. **Think about testing** - How will QA verify this?
