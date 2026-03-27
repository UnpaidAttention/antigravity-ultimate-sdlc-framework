---
description: Switch between councils (Planning, Development, Audit, Validation) with state preservation.
skills_required:
  - memory-system
  - orchestration-patterns
  - verification-testing
  - handoff-protocols
  - rarv-cycle
---

# /council-switch - Change Active Council

---

## Lens / Skills / Model
**Lens**: `[Architecture]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocol per the active council rules file

## Arguments
| Argument | Required | Description |
|----------|----------|-------------|
| (none) | — | Session auto-detects state |

---

## CRITICAL RULES

1. **Verify gate completion** before switching
2. **Save current state** before transition
3. **Load new council state** after switch
4. **Update config.yml** with new active council

---

## Task

Switch to a different council:

### 1. Pre-Switch Verification

```
IF switching FROM Planning:
  - Verify Gate 8 (Launch Ready) complete
  - Ensure planning-handoff.md exists

IF switching FROM Development:
  - Verify Gate I8 (Integration) complete
  - Ensure all AIOs marked complete

IF switching FROM Audit:
  - Ensure audit-handoff.md complete
  - Ensure defect-log.md complete

IF switching FROM Validation:
  - Only if returning to earlier council for fixes
```

### 2. State Preservation

- Save current progress to `council-state/{current}/current-state.md`
- Update `progress.md` with session summary

### 3. Council Activation

- Update `config.yml` active_council field
- Load `council-state/{new}/current-state.md`
- Display new council status

---

## Arguments

| Argument | Description |
|----------|-------------|
| planning | Switch to Planning Council |
| development | Switch to Development Council |
| audit | Switch to Audit Council |
| validation | Switch to Validation Council |

---

## Usage

```
/council-switch development
/council-switch audit
/council-switch validation
```
