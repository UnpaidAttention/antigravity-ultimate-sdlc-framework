# Gate Workflow Protocol

Shared protocol for all quality gate verification workflows. Individual gate workflows reference this document for common procedures.

## Gate Verification Steps

Every gate workflow follows this protocol:

### 1. Load Gate Criteria
- Read `.context/gate-criteria.md` → locate the section for this gate
- Read `config.yml → governance_mode` → check if this gate is active (see Governance Mode Activation table)
- If gate is skipped in current mode: mark as N/A and proceed to next workflow

### 2. Verify Each Criterion
- For each criterion in the gate's table:
  - Run the specified check (build command, file existence, count verification)
  - Record result as PASS or FAIL with evidence
  - For automated checks: capture actual command output (not AI assertions — per PRH-005)

### 3. Security Checklist (if applicable)
- Verify cumulative security criteria for this gate phase (see gate-criteria.md § Security Tracking)
- Update `security-status.md` with new checks

### 4. Generate Gate Report
Use the council's Display Template or Gate Report Template from council rules.

### 5. Gate Decision
**If ALL criteria PASS:**
- Update `project-context.md` with gate status
- Update `council-state/{council}/current-state.md` with timestamp
- If multi-run: update `run-tracker.md`
- Announce PASS with next workflow

**If ANY criterion FAILS:**
- Apply Gate Failure Protocol (see gate-criteria.md § Gate Failure Protocol)
- Escalation ladder: 1st failure → targeted fix; 2nd same → root cause; 3rd same → STOP and ask user
- Maximum 5 total attempts per gate

### 6. State Updates
- project-context.md: Gate status
- current-state.md: Gate passed timestamp
- WORKING-MEMORY.md: Gate evidence summary
- run-tracker.md: Gate checkbox (if multi-run)
- If council-final gate: prepare for council transition

## Council Transition Gates

These gates trigger council transitions on PASS:
- **Gate 8** (Planning → Development): Generate planning-handoff.md
- **Gate I8** (Development → Audit): Generate development-handoff.md
- **Gate A3** (Audit → Validation): Generate audit-handoff.md + defect-log.md
- **Gate S2** (Validation → Release): Generate validation-handoff.md

Handoff documents must validate against `.context/handoff-schemas/`.
