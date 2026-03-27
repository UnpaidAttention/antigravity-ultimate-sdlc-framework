---
description: Validate framework integrity by checking file existence, reference consistency, and structural validity.
skills_required:
  - rarv-cycle
  - systematic-evaluation
---

# /validate-framework - Framework Self-Validation

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Purpose

Check the integrity of the Antigravity Ultimate SDLC Framework to catch structural problems, missing files, broken references, and configuration errors.

**Run this workflow when:**
- After making changes to framework files
- When experiencing unexpected errors
- Before starting a new project
- Periodically as a health check

---

## Workflow

### Step 1: Validate Directory Structure

Check that all required directories exist:

```
□ .agent/rules/
□ .agent/agents/
□ .agent/skills/
□ .agent/workflows/
□ .context/
□ handoffs/
```

**If any missing**: Log error `ERR-INIT-002` and STOP.

---

### Step 2: Validate Core Rule Files

Check these files exist and are non-empty:

| File | Required |
|------|----------|
| `.agent/rules/UNIVERSAL-RULES.md` | ✓ |
| `.agent/rules/CONSTITUTION.md` | ✓ |
| `.agent/rules/conflict-resolution.md` | ✓ |
| `.agent/rules/council-planning.md` | ✓ |
| `.agent/rules/council-development.md` | ✓ |
| `.agent/rules/council-audit.md` | ✓ |
| `.agent/rules/council-validation.md` | ✓ |

**If any missing**: Report which files are missing.

---

### Step 3: Validate Context Files

Check these files exist:

| File | Required |
|------|----------|
| `.context/framework-overview.md` | ✓ |
| `.reference/phase-guide.md` | ✓ |
| `.reference/skills-index.md` | ✓ |
| `.context/state-management.md` | ✓ |
| `.reference/model-selection-guide.md` | ✓ |
| `.reference/skill-loading-guide.md` | ✓ |
| `.context/error-catalog.md` | ✓ |
| `.reference/skill-dependencies.md` | ✓ |

---

### Step 4: Validate Handoff Templates

Check these templates exist:

| File | Required |
|------|----------|
| `handoffs/planning-handoff-template.md` | ✓ |
| `handoffs/development-handoff-template.md` | ✓ |
| `handoffs/audit-handoff-template.md` | ✓ |
| `handoffs/validation-handoff-template.md` | ✓ |

---

### Step 5: Validate Core Workflows

Check these critical workflows exist:

| Workflow | Purpose |
|----------|---------|
| `init.md` | Project initialization |
| `status.md` | Status display |
| `recover.md` | State recovery |
| `planning-start.md` | Planning council entry |
| `dev-start.md` | Development council entry |
| `audit-start.md` | Audit council entry |
| `validate-start.md` | Validation council entry |

---

### Step 6: Validate Reference Consistency

Check for broken references:

1. **Agent references in workflows**: For each workflow with `agents:` section, verify the agent file exists in `.agent/agents/`

2. **Skill references**: For common skills referenced, verify they exist in `.agent/skills/`

3. **File path references**: Scan for `.md` file references and verify they resolve

---

### Step 7: Validate Skill Loading Limits

Check that no workflow specifies more than 7 skills in `skills_required`.

---

### Step 8: Generate Report

Create validation report:

Use **Display Template** from `council-validation.md` to show: Framework Validation Report

---

## Error Handling

If validation fails critically:
1. Display the report
2. Recommend running `/recover` or manual fixes
3. Do NOT proceed with normal framework operations until fixed

---

## Usage

```
/validate-framework
```

No arguments required. Run anytime to verify framework health.
