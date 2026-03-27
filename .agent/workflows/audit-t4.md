---
description: Execute Audit Track T4 - Integration Testing. System integration and cross-component testing.
skills_required:
  - integration-testing
  - api-testing
  - database-testing
  - verification-testing
  - rarv-cycle
---

# /audit-t4 - Integration Testing

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Prerequisites

- Gate T3 must be passed

If prerequisites not met:
```
Gate T3 not passed. Run /audit-gate-t3 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: T4 - Integration Testing
- Set `Status`: in_progress

### Step 2: Integration Test Areas

#### API Integration
- Frontend to backend communication
- API contract verification
- Error response handling

#### Database Integration
- Data persistence
- Transaction handling
- Concurrent access

#### External Services
- Third-party API integration
- Timeout handling
- Fallback behavior

#### Cross-Feature Integration
- Feature A + Feature B interactions
- Shared state consistency
- Event propagation

### Step 3: Execute Integration Tests

For each integration point:
1. Identify components involved
2. Define test scenarios
3. Execute tests
4. Document results

### Step 4: Phase Completion Criteria

- [ ] API integration verified
- [ ] Database integration verified
- [ ] External services tested
- [ ] Cross-feature integration tested
- [ ] Defects logged

### Step 5: Complete Phase

```
## T4: Integration Testing - Complete

**Integration Points Tested**: [X]
**Passed**: [Y]
**Failed**: [Z]

**Next Step**: Run `/audit-t5` to continue to Performance & Security
```

---
