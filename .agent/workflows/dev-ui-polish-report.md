---
description: Phase 2 of UI Polish — transform raw anti-slop scan results into a structured report with severity ratings and summary counts per category.
skills_required:
  - frontend-design
  - ui-ux-pro-max
  - documentation-standards
  - systematic-evaluation
  - rarv-cycle
---

# /dev-ui-polish-report - Phase 2: Generate Slop Report

---

## Lens / Skills / Model
**Lens**: `[UX]` + `[Quality]` | **Model**: Gemini 3 Pro
> Apply RARV cycle, session protocol per `council-development.md`

## Prerequisites

- `council-state/development/ui-slop-scan.md` must exist (Phase 1 complete)

If prerequisite not met:
```
Raw scan results not found. Run /dev-ui-polish-scan first.
Phase 2 requires the raw scan output from Phase 1.
```

---

## Instructions

### Step 1: Load Raw Scan Results

Read `council-state/development/ui-slop-scan.md` from Phase 1. Extract all findings across the 5 categories.

### Step 2: Deduplicate and Consolidate

- Merge findings that refer to the same root cause (e.g., Inter font referenced in 12 files is ONE finding, not 12)
- Group related findings (e.g., all purple color uses are one finding with multiple affected files)
- Preserve individual file references within consolidated findings

### Step 3: Assign Severity

For each consolidated finding, assign severity:

| Severity | Criteria |
|----------|----------|
| **HIGH** | Immediately recognizable as AI-generated; affects first impression; appears on primary pages (landing, dashboard) |
| **MEDIUM** | Contributes to generic appearance; affects secondary pages or repeated components |
| **LOW** | Minor pattern; only noticeable in aggregate; limited to edge-case pages |

### Step 4: Write Structured Report

For each finding, document:

```markdown
### Finding [N]: [Category] — [Short Description]
- **File(s)**: [list of affected file paths]
- **Current**: [what exists — exact code, class, or value]
- **Why it's slop**: [specific explanation — what makes this generic AI output]
- **Severity**: HIGH / MEDIUM / LOW
```

### Step 5: Generate Summary Counts

Summarize at the top of the report:

```markdown
## Findings Summary
- Typography issues: [N] (HIGH: [n], MEDIUM: [n], LOW: [n])
- Color issues: [N] (HIGH: [n], MEDIUM: [n], LOW: [n])
- Layout issues: [N] (HIGH: [n], MEDIUM: [n], LOW: [n])
- Component style issues: [N] (HIGH: [n], MEDIUM: [n], LOW: [n])
- Copy issues: [N] (HIGH: [n], MEDIUM: [n], LOW: [n])
- **Total slop findings**: [N]
- **HIGH severity**: [N]
- **MEDIUM severity**: [N]
- **LOW severity**: [N]
```

---

## Output

Save structured report to `council-state/development/ui-slop-report.md`:

```markdown
# Anti-Slop Audit Report

## Report Date: [date]
## Source: council-state/development/ui-slop-scan.md

## Findings Summary
[Summary counts per Step 5]

## Detailed Findings

### Finding 1: [Category] — [Description]
[Per Step 4 template]

### Finding 2: ...
[Repeat for every consolidated finding]
```

---

## Completion Condition

- All raw findings consolidated and deduplicated
- Every finding has severity assigned with justification
- Summary counts match detailed findings
- Report saved to `council-state/development/ui-slop-report.md`

---

## Next Step

```
## Phase 2 Complete: Slop Report Generated

**Total slop findings**: [N] (HIGH: [n], MEDIUM: [n], LOW: [n])
**Report saved to**: council-state/development/ui-slop-report.md

**Next step**: Run `/dev-ui-polish-research` to research design alternatives for each finding category.
```

---
