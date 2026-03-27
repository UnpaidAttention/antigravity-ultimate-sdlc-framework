---
description: Structured brainstorming with Socratic questioning and documentation workflow. Turns ideas into validated designs.
skills_required:
  - creative-ideation
  - architecture-principles
  - conversation-manager
  - documentation-standards
  - rarv-cycle
---

# /brainstorm - Structured Idea Exploration

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## Purpose

This command activates BRAINSTORM mode for structured idea exploration. Use when you need to explore options before committing to an implementation.

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per the active council rules file

## The Process

### Phase 1: Understanding the Idea

1. **Check project context first** - Read files, docs, recent commits
2. **Ask questions ONE AT A TIME** - Don't overwhelm
3. **Prefer multiple choice** - Easier to answer when possible
4. **Focus on:** Purpose, constraints, success criteria

### Phase 2: Exploring Approaches

1. **Propose 2-3 different approaches** with trade-offs
2. **Present options conversationally** with your recommendation
3. **Lead with recommended option** and explain why
4. **Apply YAGNI ruthlessly** - Remove unnecessary features

### Phase 3: Presenting the Design

1. **Break design into sections** of 200-300 words
2. **Ask after each section** whether it looks right so far
3. **Cover:** Architecture, components, data flow, error handling, testing
4. **Be ready to go back** and clarify

---

## Question Generation (Dynamic)

### Core Principles

| Principle | Meaning |
|-----------|---------|
| **Questions Reveal Consequences** | Each question connects to an architectural decision |
| **Context Before Content** | Understand greenfield/feature/refactor/debug context first |
| **Minimum Viable Questions** | Each question must eliminate implementation paths |
| **Generate Data, Not Assumptions** | Don't guess—ask with trade-offs |

### Question Format

Use **Display Template** from `the active council rules file` to show: [PRIORITY] **[DECISION POINT]**

---

## Output Format

Use **Display Template** from `the active council rules file` to show: 🧠 Brainstorm: [Topic]

---

## Documentation Workflow (After Design Validation)

Once design is validated:

1. **Write to git:**
```
docs/plans/YYYY-MM-DD-<topic>-design.md
```

2. **Commit the design document**

3. **Ask:** "Ready to set up for implementation?"

4. **If yes, transition to:**
   - `using-git-worktrees` → Create isolated workspace
   - `writing-plans` → Create detailed implementation plan
   - `executing-plans` → Follow plan execution workflow

---

## Examples

```
/brainstorm authentication system
/brainstorm state management for complex form
/brainstorm database schema for social app
/brainstorm AI-powered feature
/brainstorm monetization strategy
```

---

## Related Skills

- `writing-plans` - Create implementation plans after design
- `executing-plans` - Execute plans step-by-step
- `using-git-worktrees` - Create isolated workspaces
- `software-architecture` - Architectural patterns
- `senior-architect` - Advanced architecture guidance

---

## Key Principles

| Principle | Meaning |
|-----------|---------|
| **One question at a time** | Don't overwhelm |
| **Multiple choice preferred** | Easier to answer |
| **YAGNI ruthlessly** | Remove unnecessary features |
| **Explore alternatives** | Always 2-3 approaches |
| **Incremental validation** | Present in sections |
| **Document to git** | Write validated designs |
| **Be flexible** | Go back and clarify |
