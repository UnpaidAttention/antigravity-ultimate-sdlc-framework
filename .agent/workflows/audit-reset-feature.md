---
description: Reset and re-test a specific feature from scratch
skills_required:
  - functional-testing
  - verification-testing
  - defect-logging
  - test-case-design
  - rarv-cycle
---

# Reset Feature Test

Reset and re-test a specific feature from scratch.

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## When to Use
- Feature was tested but results are questionable
- Software was updated and feature needs re-verification
- Previous test was interrupted or incomplete
- Defects were fixed and feature needs re-test

## Trigger
```
/audit-reset-feature [feature-name]
```

## Steps

1. **Identify Feature**
   - If feature name provided: locate in inventory
   - If not provided: list features and ask user to select
   - Verify feature exists in T1 inventory

2. **Review Previous Test State**
   - Check `progress.md` for previous test results
   - Check `defect-log.md` for related defects
   - Note: DEF-XXX IDs associated with this feature

3. **Archive Previous Results**
   Use **Display Template** from `council-audit.md` to show: Previous Test Results (Archived)
   - Append to `progress.md` under "Archived Tests" section

4. **Update Defect Status**
   For each related defect in `defect-log.md`:
   - If defect was fixed: Mark as "RETEST PENDING"
   - If defect still open: Keep status, note re-test scheduled
   - Add note: "Feature reset for re-test on [date]"

5. **Reset Feature in Tracking**
   Update `audit-context.md`:
   - Move feature from "tested" to "pending" list
   - Update coverage percentage
   - Note reset timestamp

6. **Prepare for Re-Test**
   - Load appropriate skills for feature type:
     - UI feature → gui-analysis skills
     - API feature → integration-testing skills
     - Core logic → functional-testing skills
   - Navigate to feature in application
   - Take fresh screenshot of initial state

7. **Execute Fresh Test**
   - Follow standard T2 functional testing protocol
   - Test all acceptance criteria from planning-handoff.md (if available)
   - Document results in `progress.md`
   - Log any new defects with fresh DEF-XXX IDs

8. **Compare Results**
   After re-test complete:
   Use **Display Template** from `council-audit.md` to show: Re-Test Comparison

9. **Update Tracking**
   - Update `audit-context.md` with new test results
   - Update `defect-log.md` with any new defects
   - Close resolved defects if re-test passes
   - Update `progress.md` with completion

## Output Format

Use **Display Template** from `council-audit.md` to show: Feature Re-Test Complete

## Notes

- Re-testing does NOT delete previous defects - they remain in log with status updates
- New defects get new IDs, even if similar to previous defects
- Always archive previous results before resetting
- Use this workflow when in doubt about test validity
