---
description: Execute a specific AIOU from the planning handoff. Follow acceptance criteria strictly.
skills_required:
  - clean-code
  - test-patterns
  - aiou-decomposition
  - verification-testing
  - rarv-cycle
---

# /dev-aiou - Execute AIOU

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocols per `.agent/rules/council-development.md`

## CRITICAL RULES

1. **Check dependencies first** - All prerequisites must be complete
2. **Follow acceptance criteria** - Every criterion must pass
3. **Clean code standards** - Use clean-code skill
4. **Mark complete when done** - Update progress tracking

---

## Task

Execute a specific AIOU:

### 1. Load AIOU Specification

```
READ from planning-handoff.md:
- AIOU-XXX specification
- Purpose and scope
- Inputs and outputs
- Acceptance criteria
- File targets
```

### 2. Dependency Check

```
VERIFY all dependencies complete:
- Check progress.md for completed AIOs
- Fail if any dependency incomplete
```

### 3. Implementation

```
IMPLEMENT following:
- Clean code principles
- Existing project patterns
- Acceptance criteria requirements
- Test coverage
```

### 4. Verification

```
VERIFY:
- [ ] All acceptance criteria pass
- [ ] Tests written and passing
- [ ] No linting errors
- [ ] Follows project conventions
```

### 5. Completion

```
UPDATE:
- Mark AIOU complete in progress.md
- Update council-state/development/current-state.md
- Report completion status
```

---

## Arguments

| Argument | Description |
|----------|-------------|
| AIOU-XXX | The AIOU identifier to execute |

---

## Usage

```
/dev-aiou AIOU-001
/dev-aiou AIOU-015
```
