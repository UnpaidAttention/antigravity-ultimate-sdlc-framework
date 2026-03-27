# Workflow Template Standard

All workflows MUST follow this structure for consistent skill loading and agent invocation.

---

## Required Frontmatter

```yaml
---
description: [Max 250 chars describing workflow purpose]
skills_required:
  - rarv-cycle
  - [skill-1]
  - [skill-2]
---
```

- `description` (required): Max 250 chars.
- `skills_required` (recommended): Maximum 7 total. Always include `rarv-cycle`. If absent, defaults per UNIVERSAL-RULES §0.8.

**Governance Mode Awareness**: Workflows may check `config.yml → governance_mode` to skip non-applicable steps in Lightweight mode. If a step is only relevant in Standard or Enterprise mode, prefix it with `**[Standard+]**` or `**[Enterprise]**`.

---

## Required Sections

### 1. Title and Arguments

```markdown
# /workflow-name - Descriptive Title

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| `--flag` | No | Description of what this flag does |
```

If the workflow accepts no arguments, omit the Arguments section entirely.

### 2. Agent / Skills / Model

```markdown
## Agent / Skills / Model
**Agent**: `{agent-name}` | **Model**: Claude Sonnet 4
> Apply RARV cycle, agent loading, session protocols per `.reference/workflow-conventions.md`
```

For conductor workflows (dynamic agent):
```markdown
## Agent / Skills / Model
**Agent**: Dynamic (loaded from next workflow) | **Model**: Claude Sonnet 4
> Conductor workflow — reads next workflow's agent/skill instructions. Framework rules (P0-P3) always apply.
```

### 3. Prerequisites (if applicable)

```markdown
## Prerequisites
- {prerequisite 1}

If not met:
```
{error message}. Run /{prerequisite-workflow} first.
```
```

### 4. Workflow Steps

```markdown
## Workflow

### Step 1: {Step Name}
{step instructions}

### Step 2: {Step Name}
{step instructions}
```

### 5. Completion

```markdown
## Completion

When all steps complete:
1. Update state files
2. Display completion message
3. Indicate next workflow

## {Workflow Name} - Complete
**Summary**: {what was accomplished}
**Next Step**: Run `/{next-workflow}` to continue
```

---

## skills_required Guidelines

| Workflow Type | Typical Skills |
|--------------|---------------|
| Planning | rarv-cycle, requirements-engineering, brainstorming, documentation-standards |
| Architecture | rarv-cycle, architecture, architecture-principles, risk-assessment |
| Development | rarv-cycle, clean-code, + wave-specific skills (see council-development.md) |
| Testing | rarv-cycle, functional-testing, testing-patterns, edge-case-discovery |
| Audit | rarv-cycle, gap-analysis, completeness-matrix, systematic-evaluation |
| Validation | rarv-cycle, intent-extraction, gap-detection, targeted-correction |
| Gate | rarv-cycle, verification-testing, completeness-matrix |

**Rules**: Always include `rarv-cycle`. Max 7 total. Be specific to THIS workflow's tasks. Prefer required over optional.

**Reference**: `.reference/skill-loading-guide.md` for complete Skill Loading Matrix.

---

## Example: Complete Workflow

```markdown
---
description: Execute Development Wave 3 - Services. Implement business logic services.
skills_required:
  - rarv-cycle
  - api-patterns
  - integration-patterns
  - error-handling
  - clean-code
---

# /dev-wave-3 - Services

$ARGUMENTS

## Agent / Skills / Model
**Agent**: `backend-specialist` | **Model**: Claude Sonnet 4
> Apply RARV cycle, agent loading, session protocols per `.reference/workflow-conventions.md`

## Prerequisites
- Wave 2 (Data Layer) must be complete

If not met:
Wave 2 not complete. Run /dev-wave-2 first.

## Workflow

### Step 1: Review Wave 3 AIOUs
Read `specs/aious/` for all Wave 3 assignments...

[...workflow steps...]

## Completion

Wave 3: Services - Complete
**AIOUs Completed**: {count}
**Tests Passing**: {count}
**Next Step**: Run `/dev-wave-4` to continue to API Layer
```

---

## Migration Note

Workflows without `skills_required` use fallback per UNIVERSAL-RULES §0.8. New/updated workflows SHOULD include explicit `skills_required`.
