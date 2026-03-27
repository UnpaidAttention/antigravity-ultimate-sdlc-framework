# Skill Dependencies

## Purpose
Documents dependency relationships between skills to ensure correct loading order and prevent circular loading.

---

## Dependency Notation

```
skill-a → skill-b  (skill-a depends on skill-b, load skill-b first)
skill-c ⊥          (skill-c has no dependencies, load anytime)
```

---

## Core Skills (Always Load First)

These skills have no dependencies and can be loaded in any order:

| Skill | Dependencies |
|-------|--------------|
| `rarv-cycle` | ⊥ None |
| `documentation-standards` | ⊥ None |
| `clean-code` | ⊥ None |

**Rule**: `rarv-cycle` should be loaded first as it's used by most other skills.

---

## Planning Skills

| Skill | Dependencies |
|-------|--------------|
| `requirements-engineering` | ⊥ None |
| `brainstorming` | ⊥ None |
| `product-vision` | ⊥ None |
| `architecture-design` | `requirements-engineering` (needs requirements context) |
| `feature-specification` | `requirements-engineering`, `architecture-design` |
| `aiou-decomposition` | `feature-specification` |
| `security-threat-modeling` | `architecture-design` |
| `test-strategy` | `feature-specification` |

---

## Development Skills

| Skill | Dependencies |
|-------|--------------|
| `typescript-expert` | ⊥ None |
| `react-design-patterns` | `typescript-expert` |
| `nextjs-fullstack` | `typescript-expert`, `react-design-patterns` |
| `prisma-expert` | `typescript-expert` |
| `api-design` | `typescript-expert` |
| `database-design` | ⊥ None |
| `testing-patterns` | ⊥ None |
| `frontend-styling` | ⊥ None |
| `mobile-development` | `typescript-expert` |
| `game-development` | ⊥ None |

---

## Audit Skills

| Skill | Dependencies |
|-------|--------------|
| `functional-testing` | ⊥ None |
| `systematic-evaluation` | ⊥ None |
| `gap-analysis` | `systematic-evaluation` |
| `navigation-flow` | ⊥ None |
| `audit-orchestration` | `systematic-evaluation` |
| `test-case-design` | `functional-testing` |

---

## Validation Skills

| Skill | Dependencies |
|-------|--------------|
| `intent-extraction` | ⊥ None |
| `multi-lens-analysis` | `intent-extraction` |
| `verification-testing` | `functional-testing` (from Audit) |
| `targeted-correction` | ⊥ None |
| `failure-mode-analysis` | `systematic-evaluation` |

---

## Loading Algorithm

```
function loadSkills(requiredSkills):
    loaded = []
    
    for skill in requiredSkills:
        if skill in loaded:
            skip (already loaded)
            continue
            
        dependencies = getDependencies(skill)
        for dep in dependencies:
            if dep not in loaded:
                loadSkill(dep)
                loaded.append(dep)
        
        loadSkill(skill)
        loaded.append(skill)
        
        if len(loaded) >= 7:
            break with warning
    
    return loaded
```

---

## Circular Dependency Prevention

**No circular dependencies exist in the current skill set.**

If adding new skills, verify:
1. Skill A depends on Skill B
2. Skill B does NOT depend on Skill A (directly or transitively)
3. Add to this document before deploying

---

## Quick Reference: Recommended Loading Order

For a typical session, load in this order:

1. `rarv-cycle` (always first)
2. Category-independent skills (clean-code, documentation-standards)
3. Category-specific foundational skills
4. Category-specific advanced skills
5. Max 7 total
