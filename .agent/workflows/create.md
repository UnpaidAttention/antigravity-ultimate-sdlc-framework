---
description: Create new application command. Triggers App Builder skill and starts interactive dialogue with user.
skills_required:
  - app-builder
  - architecture-principles
  - clean-code
  - conversation-manager
  - rarv-cycle
---

# /create - Create Application

> ⚠️ **This workflow operates outside council governance.** Use for quick prototypes only. For production work, use `/init` → `/planning-start`.

---

## Lens / Skills / Model
**Lens**: `[Quality]` | **Model**: Claude Sonnet 4
> Apply RARV cycle, session protocols per `.agent/rules/council-development.md`

## Task

This command starts a new application creation process.

### Steps:

1. **Request Analysis**
   - Understand what the user wants
   - If information is missing, use `conversation-manager` skill to ask

2. **Project Planning**
   - Use Planning Council workflows for task breakdown
   - Determine tech stack
   - Plan file structure
   - Create plan file and proceed to building

3. **Application Building (After Approval)**
   - Orchestrate with `app-builder` skill
   - Coordinate expert agents:
     - `[Architecture]` → Schema
     - `[Architecture]` → API
     - `[UX]` → UI

4. **Preview**
   - Start with `auto_preview.py` when complete
   - Present URL to user

---

## Usage Examples

```
/create blog site
/create e-commerce app with product listing and cart
/create todo app
/create Instagram clone
/create crm system with customer management
```

---

## Before Starting

If request is unclear, ask these questions:
- What type of application?
- What are the basic features?
- Who will use it?

Use defaults, add details later.
