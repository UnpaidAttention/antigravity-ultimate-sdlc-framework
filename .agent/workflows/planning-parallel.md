---
description: Execute parallel planning for independent features
skills_required:
  - parallel-execution
  - feature-spec
  - coordination-patterns
  - documentation-standards
  - rarv-cycle
---

# Parallel Feature Planning

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per council-planning.md

## When to Use
- Phase 3 (Features) with multiple independent features
- Features have no dependencies on each other
- Need to accelerate planning timeline

## Prerequisites
- Phase 1-2 complete (Discovery, Architecture)
- Feature list defined
- Dependencies between features identified

## Trigger
```
/planning-parallel [feature-list]
```

## Steps

1. **Identify Independent Features**
   - Review feature list from Phase 1
   - Identify features with NO dependencies on each other
   - Group into parallelizable sets

   Example:
   ```
   Independent Set 1: [User Auth, Search]
   Independent Set 2: [Dashboard] (depends on Auth)
   Independent Set 3: [Reports] (depends on Dashboard)
   ```

2. **Prepare Shared Context**
   Create artifact with shared decisions:
   Use **Display Template** from `council-planning.md` to show: Shared Context for Parallel Planning

3. **Spawn Parallel Agents**
   Using Manager View:

   ```
   Agent 1: Feature Planning - [Feature A]
   Context: Shared context artifact
   Task: Create 8-section feature matrix for [Feature A]
   Output: feature-matrix-[feature-a].md

   Agent 2: Feature Planning - [Feature B]
   Context: Shared context artifact
   Task: Create 8-section feature matrix for [Feature B]
   Output: feature-matrix-[feature-b].md
   ```

4. **Monitor Progress**
   - Track each agent's status
   - Watch for blockers or questions
   - Ensure consistent quality across agents

5. **Merge Results**
   When all agents complete:
   - Collect all feature matrices
   - Verify consistency (naming, patterns)
   - Resolve any conflicts
   - Update progress.md with completion

6. **Cross-Reference Dependencies**
   After merge:
   - Verify no missing cross-references
   - Ensure API contracts align
   - Check data model consistency

## Agent Instructions Template

Use **Display Template** from `council-planning.md` to show: Feature Planning Agent

## Output Format

Use **Display Template** from `council-planning.md` to show: Parallel Planning Complete

## Conflict Resolution

If agents produce conflicting outputs:

1. **API Conflicts**: Same endpoint, different schemas
   - Resolution: Merge into single schema, update both matrices

2. **Data Conflicts**: Same entity, different attributes
   - Resolution: Create unified entity model

3. **Naming Conflicts**: Same name, different meanings
   - Resolution: Rename with domain prefix

## Best Practices

- Maximum 3-4 parallel agents for manageability
- Ensure shared context is complete before spawning
- Use Plan Mode in each agent for complex features
- Save progress frequently in each agent
- Main agent maintains overall coordination
