---
description: Switch between cognitive thinking modes for audit tasks
skills_required:
  - critical-analysis
  - creative-ideation
  - intuitive-reasoning
  - systematic-evaluation
  - rarv-cycle
---

# Thinking Mode Selection

Switch between cognitive thinking modes for different audit tasks.

---

## Lens / Skills / Model
**Lens**: `[Quality]` + `[Security]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per `council-audit.md`

## Available Modes

| Mode | Skill | Best For |
|------|-------|----------|
| **Critical** | critical-analysis | Challenging assumptions, evaluating evidence, finding flaws |
| **Creative** | creative-ideation | Generating ideas, lateral thinking, novel solutions |
| **Intuitive** | intuitive-reasoning | Pattern recognition, holistic assessment, gut checks |
| **Systematic** | systematic-evaluation | Structured scoring, methodical evaluation, matrices |

## Trigger
```
/audit-think [mode]
```

Examples:
- `/audit-think critical`
- `/audit-think creative`
- `/audit-think intuitive`
- `/audit-think systematic`

## Mode Details

### Critical Thinking Mode
```
Load: .agent/skills/critical-analysis/SKILL.md
Model: Claude Opus 4.5

Approach:
- Challenge every assumption
- Demand evidence for claims
- Look for logical fallacies
- Identify hidden risks
- Question "obvious" solutions

Use during:
- A1 (Purpose Alignment) - Is the feature really needed?
- T2 (Functional) - Are test results actually valid?
- Defect triage - Is this really a defect?
```

### Creative Thinking Mode
```
Load: .agent/skills/creative-ideation/SKILL.md
Model: Claude Opus 4.5

Approach:
- Generate multiple alternatives
- "What if...?" scenarios
- Combine unrelated concepts
- Challenge constraints
- Embrace wild ideas first, filter later

Use during:
- E2 (Creative Ideation) - New feature ideas
- Problem solving - Stuck on a difficult issue
- Enhancement proposals - Novel improvements
```

### Intuitive Thinking Mode
```
Load: .agent/skills/intuitive-reasoning/SKILL.md
Model: Claude Opus 4.5

Approach:
- Trust pattern recognition
- Holistic "feel" of quality
- User experience gut check
- "Something's off" exploration
- Experienced-based judgment

Use during:
- T3 (GUI Analysis) - Does this feel right?
- E1 (Opportunity Discovery) - What's missing?
- Initial assessment - First impressions
```

### Systematic Thinking Mode
```
Load: .agent/skills/systematic-evaluation/SKILL.md
Model: Claude Opus 4.5

Approach:
- Follow structured frameworks
- Score against criteria
- Weighted evaluations
- Checklists and matrices
- Objective measurements

Use during:
- A3 (Quality Assessment) - Scorecard generation
- Gate verification - Pass/fail criteria
- Completeness checks - Coverage analysis
```

## Mode Switching Protocol

1. **Announce Mode Change**
   ```
   Switching to [MODE] thinking mode.
   Loading: .agent/skills/[skill]/SKILL.md
   ```

2. **Apply Mode Lens**
   - Approach current task through the selected mode's perspective
   - Use mode-specific techniques and questions

3. **Document Mode-Specific Findings**
   Use **Display Template** from `council-audit.md` to show: [MODE] Analysis: [Subject]

4. **Return to Default**
   After task complete, return to balanced approach unless staying in mode is beneficial.

## Multi-Mode Analysis

For complex assessments, apply multiple modes sequentially:

Use **Display Template** from `council-audit.md` to show: Multi-Mode Assessment: [Feature]

## Quick Reference

| Phase | Recommended Mode |
|-------|------------------|
| T1 Inventory | Systematic |
| T2 Functional | Critical |
| T3 GUI | Intuitive + Systematic |
| T4 Integration | Critical |
| T5 Performance | Systematic |
| A1 Purpose | Critical |
| A2 Completeness | Systematic |
| A3 Quality | Systematic + Critical |

> E-track modes (Intuitive, Creative, Systematic) apply in the **Validation Council** (E1-E4).

## Output

After mode switch:
```
Thinking mode activated: [MODE]
Skill loaded: [skill path]
Model: Claude Opus 4.5

Ready for [MODE] analysis. Current task: [context]
```
