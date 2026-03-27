---
description: Apply verified correction following verification-first protocol
skills_required:
  - correction-management
  - root-cause-analysis
  - verification-testing
  - tdd-methodology
  - rarv-cycle
---

# Workflow: validate-correct

Apply a verified correction following the verification-first protocol.

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply session protocol per `council-validation.md`
---

## Trigger
`/validate-correct [issue-id]` or "Correct [issue]"

## Behavior

1. Identify the issue to correct
2. Analyze root cause (not symptoms)
3. Verify prerequisites exist
4. Plan minimal correction
5. Implement correction
6. Write verification test
7. Run verification test
8. Confirm fix works
9. Check for regressions
10. Update correction-log.md

## Verification-First Protocol

```
1. Document → 2. Root Cause → 3. Prerequisites → 4. Plan
                                                    ↓
8. Regression ← 7. Confirm ← 6. Test ← 5. Implement
       ↓
9. Log Result
```

## Output

Use **Display Template** from `council-validation.md` to show: Correction: [Issue ID][language]
[Original code]
```

**After**:
```[language]
[Fixed code]
```

**Change Summary**: [What changed and why]

---

### Verification Test

```[language]
[Test code that verifies the fix]
Use **Display Template** from `council-validation.md` to show: Verification Results

## Notes
- NEVER skip root cause analysis
- ALWAYS verify prerequisites first
- ALWAYS write and run verification test
- ALWAYS check for regressions
- Document everything in correction-log.md
