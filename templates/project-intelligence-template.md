# Project Intelligence Template

## Purpose

A compact "brain dump" file that accumulates one-line entries about key decisions, patterns, and conventions. Enables 80% context rebuild at 10% the cost of reading all state files. Updated at phase boundaries, not continuously.

Create as `project-intelligence.md` in the project root.

---

## Template

```markdown
# Project Intelligence — [Project Name]

## Architecture Decisions
<!-- One-line summaries of key architecture choices. Add at phase boundaries. -->
- [date] [decision summary] — see ADR-NNN for details

## Patterns & Conventions
<!-- Reusable patterns established during development. -->
- [pattern name]: [one-line description]

## Known Constraints
<!-- Technical or business constraints that affect multiple decisions. -->
- [constraint]: [impact]

## Key File Locations
<!-- Files that are frequently needed across sessions. -->
- [purpose]: [path]

## Gotchas & Warnings
<!-- Things that have caused confusion or bugs. -->
- [gotcha]: [explanation]
```

---

## Usage

1. Create `project-intelligence.md` from this template at cycle start
2. Add entries at **phase boundaries** (after completing a phase, wave, or track)
3. Each entry is a **single line** — no paragraphs, no multi-line descriptions
4. When resuming a session, read `project-intelligence.md` FIRST — it provides key context faster than any other state file
5. Reference: UNIVERSAL-RULES §0.15 recommends this as the first file for fast context rebuild
