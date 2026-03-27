---
description: Apply multi-lens analysis to a feature or system
skills_required:
  - multi-lens-analysis
  - user-analysis
  - security-analysis
  - performance-analysis
  - rarv-cycle
---

# Workflow: validate-lens

---

## Lens / Skills / Model
**Lens**: `[Requirements]` | **Model**: Claude Sonnet 4
> Apply session protocol per `council-validation.md`
---

Apply multi-lens analysis to a feature or system.

## Trigger
`/validate-lens [feature] [lens]` or "Analyze [feature] from [lens] perspective"

Available lenses: user, operations, security, performance, business, all

## Behavior

1. Identify target feature/component
2. Apply specified lens (or all lenses)
3. Evaluate from that perspective
4. Identify gaps and opportunities
5. Provide recommendations

## The Five Lenses

| Lens | Emoji | Focus | Key Questions |
|------|-------|-------|---------------|
| User | 👤 | End-user experience | Intuitive? Accessible? Delightful? |
| Operations | ⚙️ | Production concerns | Monitorable? Recoverable? Maintainable? |
| Security | 🔒 | Attack surface | Authenticated? Validated? Protected? |
| Performance | ⚡ | Speed & scale | Fast? Scalable? Efficient? |
| Business | 💼 | Value delivery | Goal-aligned? Valuable? ROI-positive? |

## Output

Use **Display Template** from `council-validation.md` to show: Multi-Lens Analysis: [Feature Name]

## Notes
- Each lens reveals different issues
- Don't skip any lens for "all"
- Be specific about gaps
- Actionable recommendations
