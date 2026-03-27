# Config Reader Protocol

## Purpose

Standard protocol for how workflows read runtime configuration from `config.yml`.

---

## Required Reads

Every `-start` workflow and every `-gate` workflow MUST read these values before executing:

| Field | Location | Used For |
|-------|----------|----------|
| `governance_mode` | `config.yml → governance_mode` | Phase skipping, gate activation, track compression |
| `project_type` | `config.yml → project_type` | Wave presets, feature categories, verification layers |
| `active_council` | `config.yml → active_council` | Position confirmation |

## How to Read

1. Open `config.yml` (project root)
2. Extract `governance_mode`, `project_type`, `active_council`
3. Apply mode-specific behavior per `governance-modes.md`
4. Apply type-specific content per `project-presets.md`

## Mode-Conditional Syntax

Workflows use these prefixes to mark mode-conditional steps:

| Prefix | Meaning |
|--------|---------|
| **[Standard+]** | Execute in Standard and Enterprise modes only |
| **[Enterprise]** | Execute in Enterprise mode only |
| *(no prefix)* | Execute in all modes |

Steps without a prefix always execute. Steps prefixed with a mode marker are skipped when `governance_mode` doesn't match.
