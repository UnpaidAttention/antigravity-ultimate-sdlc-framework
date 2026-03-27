---
description: Execute Synthesis Track S1 - Documentation Update. Update all documentation for release.
skills_required:
  - documentation-standards
  - changelog-management
  - verification-testing
  - documentation-review
  - rarv-cycle
---

# /validate-s1 - Documentation Update

## Lens / Skills / Model
**Lens**: `[Documentation]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- Gate E4 must be passed

If prerequisites not met:
```
Gate E4 not passed. Run /validate-gate-e4 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Track`: Synthesis
- Set `Current Phase`: S1 - Documentation Update
- Set `Status`: in_progress

### Step 2: Documentation Inventory

Review and update all documentation:

Use **Display Template** from `council-validation.md` to show: Documentation Inventory

### Step 3: Documentation Updates

For each document needing update:

1. **Review current content**
   - Is information accurate?
   - Are examples current?
   - Are screenshots current?

2. **Update content**
   - Update text for changes
   - Update code examples
   - Update screenshots
   - Update version references

3. **Verify links**
   - Internal links work
   - External links work
   - Code references valid

### Step 4: Changelog Update

Update CHANGELOG.md:

Use **Display Template** from `council-validation.md` to show: [Version] - [Date]

### Step 5: Phase Completion Criteria

- [ ] All user documentation updated
- [ ] All technical documentation updated
- [ ] Changelog updated
- [ ] All links verified

### Step 6: Complete Phase

```
## S1: Documentation Update - Complete

**Documents Updated**: [X]
**Changelog Entries**: [Y]
**Screenshots Updated**: [Z]

**Next Step**: Run `/validate-s2` to continue to Release Readiness
```

---
