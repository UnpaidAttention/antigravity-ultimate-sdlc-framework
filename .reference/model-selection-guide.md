# Model Selection Guide

## Purpose

Centralized guidance for selecting appropriate AI models for different tasks within the Antigravity Ultimate SDLC Framework.

## Quick Reference

| Task Type | Recommended Model | Reasoning |
|-----------|-------------------|-----------|
| Architecture design | Highest capability | Complex reasoning required |
| Code generation | Mid-high capability | Balance of speed and quality |
| Code review | Mid-high capability | Pattern recognition needed |
| Documentation | Mid capability | Straightforward generation |
| Simple edits | Lowest cost | Speed prioritized |
| Security analysis | Highest capability | Critical thinking essential |

## Model Tiers

### Tier 1: Maximum Capability

**Use for**:
- Architecture decisions (Planning Phase 2)
- Security threat modeling (Planning Phase 4)
- Complex debugging (systematic-debugging skill)
- Gate evaluations (especially Gate 8, I8, A3, S2)
- Quality scorecard generation (Audit A3)
- Release readiness assessment (Validation S2)

**Characteristics needed**:
- Strong reasoning and analysis
- Long context window
- Nuanced judgment

### Tier 2: High Capability

**Use for**:
- Feature specification (Planning Phase 3)
- AIOU decomposition (Planning Phase 3.5)
- Service implementation (Development Waves 2-4)
- Integration work (Development Waves 5-6)
- Functional testing (Audit T2)
- Correction planning (Validation V5)

**Characteristics needed**:
- Good code generation
- Solid reasoning
- Reliable output

### Tier 3: Standard Capability

**Use for**:
- Documentation updates (Validation S1)
- Simple component creation
- Test generation
- Routine modifications
- Defect logging

**Characteristics needed**:
- Adequate generation
- Fast response
- Cost efficiency

### Tier 4: Fast/Economical

**Use for**:
- Simple refactoring
- Formatting changes
- Comment additions
- Trivial bug fixes
- RARV Lite tasks

**Characteristics needed**:
- Speed
- Low cost
- Basic correctness

## Council-Specific Guidance

### Planning Council

| Phase | Recommended Tier | Notes |
|-------|------------------|-------|
| 1 (Discovery) | Tier 2 | Requirements gathering |
| 1.5 (Deliberation) | Tier 1 | Critical trade-off analysis |
| 2 (Architecture) | Tier 1 | System design decisions |
| 3 (Features) | Tier 2 | Specification writing |
| 3.5 (AIOU) | Tier 2 | Decomposition logic |
| 4 (Security) | Tier 1 | Threat modeling |
| 5-7 | Tier 2-3 | Planning details |
| 8 (Launch Ready) | Tier 1 | Final review |

### Development Council

| Wave | Recommended Tier | Notes |
|------|------------------|-------|
| 0 (Types) | Tier 2-3 | Type definitions |
| 1 (Utilities) | Tier 3 | Helper functions |
| 2 (Data Layer) | Tier 2 | Database design |
| 3 (Services) | Tier 2 | Business logic |
| 4 (API) | Tier 2 | Endpoint implementation |
| 5 (UI) | Tier 2-3 | Component generation |
| 6 (Integration) | Tier 1-2 | Complex assembly |

### Audit Council

| Phase Group | Recommended Tier | Notes |
|-------------|------------------|-------|
| T1-T2 | Tier 2 | Testing execution |
| T3 (GUI) | Tier 1 | Usability analysis |
| T4-T5 | Tier 2 | Integration/performance |
| A1-A2 | Tier 1 | Critical analysis |
| A3 | Tier 1 | Quality assessment |
| E1-E3 | Tier 2 | Enhancement ideation |

### Validation Council

| Phase Group | Recommended Tier | Notes |
|-------------|------------------|-------|
| V1-V5 | Tier 1-2 | Validation analysis |
| C1-C4 | Tier 2 | Correction implementation |
| P1-P4 | Tier 1-2 | Production hardening |
| E1-E4 | Tier 2-3 | Enhancement polish |
| S1 | Tier 3 | Documentation |
| S2 | Tier 1 | Release certification |

## Task-Based Selection

### Code Generation Tasks

| Complexity | Tier | Examples |
|------------|------|----------|
| Trivial | 4 | Add comment, rename variable |
| Simple | 3 | Add validation, write simple test |
| Moderate | 2 | New component, service method |
| Complex | 1 | Architecture patterns, complex algorithms |

### Analysis Tasks

| Type | Tier | Examples |
|------|------|----------|
| Pattern matching | 3 | Lint-style checks, format verification |
| Logic analysis | 2 | Code review, test coverage analysis |
| Deep reasoning | 1 | Security audit, architecture review |

### Documentation Tasks

| Type | Tier | Examples |
|------|------|----------|
| API docs | 3 | Function documentation |
| User guides | 2-3 | How-to documentation |
| Architecture docs | 1-2 | Design decisions |

## Agent Configuration

### Default Behavior

Agents in this framework use `model: inherit`, meaning they use whatever model is configured in the execution environment.

### Model Mismatch Handling

**When running on a model different from the recommended tier**:

1. **Check current model**: If your model tier is LOWER than recommended:
   - Log in WORKING-MEMORY.md: `⚠️ MODEL MISMATCH: Task recommends Tier {X}, running on Tier {Y}`
   - Apply additional verification steps (see Quality Verification table)
   - Consider breaking complex tasks into smaller chunks
   
2. **If your model tier is HIGHER than recommended**:
   - No additional action needed (over-capable is fine)

3. **Cannot switch models**: AI agents cannot switch their own model mid-session. Model selection is controlled by the orchestration layer or user environment.

**Important**: Model recommendations are guidance, not requirements. Always proceed with the task but adjust verification rigor based on capability gap.

### Override Recommendations

When the task requires a specific capability tier, the orchestrating system should configure the appropriate model before invoking the agent.

```yaml
# Example: Gate evaluation requiring Tier 1
model: tier-1-equivalent
agent: gate-evaluator
```

## Decision Flowchart

```
Is this a security-critical task?
├── YES → Tier 1
└── NO
    │
    Is this an architecture/design decision?
    ├── YES → Tier 1
    └── NO
        │
        Is this code generation?
        ├── YES
        │   │
        │   Is it complex (>100 lines, multiple files)?
        │   ├── YES → Tier 2
        │   └── NO
        │       │
        │       Is it trivial (<20 lines, single file)?
        │       ├── YES → Tier 4
        │       └── NO → Tier 3
        │
        └── NO (analysis/documentation)
            │
            Does it require judgment/reasoning?
            ├── YES → Tier 1-2
            └── NO → Tier 3
```

## Cost Optimization

### Batch Similar Tasks

Group similar tasks at the same tier to reduce context switching overhead.

### Use Lowest Viable Tier

Don't use Tier 1 for tasks that Tier 3 can handle adequately.

### Stage Complex Work

Break complex tasks into phases:
1. Tier 1 for planning/architecture
2. Tier 2-3 for implementation
3. Tier 1 for review/validation

## Quality Verification

Regardless of tier used, always verify output quality:

| Tier Used | Verification Required |
|-----------|----------------------|
| Tier 4 | Basic compile/syntax check |
| Tier 3 | Unit test pass |
| Tier 2 | Full test suite + review |
| Tier 1 | Full test suite + peer review |
