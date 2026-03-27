---
description: Log a defect with proper documentation and evidence
skills_required:
  - systematic-debugging
  - documentation-standards
  - error-handling
  - verification-testing
  - rarv-cycle
---

# Audit Defect Logging Workflow

> Trigger: `/audit-defect`

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per `council-audit.md`

## Description
Logs a new defect with proper documentation and evidence capture.

## Steps

1. **Capture Evidence**
   - Take Screenshot Artifact of the defect
   - If behavioral: Create Browser Recording Artifact
   - Note exact URL and application state

2. **Gather Defect Details**
   - Ask for defect title (brief description)
   - Ask for severity: Critical / High / Medium / Low
   - Identify affected feature from inventory
   - Document current phase

3. **Generate Defect ID**
   - Read current defect count from `audit-context.md`
   - Assign next ID: DEF-XXX
   - Increment counter

4. **Document Steps to Reproduce**
   - Record exact steps taken
   - Note any preconditions
   - Document expected vs actual behavior

5. **Log to Defect Log**
   - Append to `defect-log.md` using template:
   Use **Display Template** from `council-audit.md` to show: DEF-XXX: [Title]

6. **Update Context**
   - Increment defect count in `audit-context.md`
   - Update severity breakdown
   - Note in `progress.md`

## Artifacts Generated
- Screenshot Artifact: Visual evidence
- Browser Recording Artifact: (if behavioral issue)
- Defect Artifact: Formatted defect entry

## Severity Guidelines

| Severity | Criteria |
|----------|----------|
| Critical | Application crash, data loss, security vulnerability |
| High | Feature broken, major functionality impaired |
| Medium | Feature works but with issues, workaround exists |
| Low | Cosmetic, minor inconvenience, edge case |
