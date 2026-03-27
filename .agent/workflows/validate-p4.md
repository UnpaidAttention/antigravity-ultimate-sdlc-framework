---
description: Execute Production Track P4 - Security Hardening. Final security review and hardening before release.
skills_required:
  - security-hardening
  - vulnerability-scanning
  - owasp-compliance
  - security-patterns
  - rarv-cycle
---

# /validate-p4 - Security Hardening

## Lens / Skills / Model
**Lens**: `[Security]` | **Model**: Claude Opus 4.5
> Apply RARV cycle, session protocol per council-validation.md

## Prerequisites

- P3 (Performance Optimization) must be complete

If prerequisites not met:
```
P3 not complete. Run /validate-p3 first.
```

---

## Workflow

### Step 1: Update Project State

Update `project-context.md`:
- Set `Current Phase`: P4 - Security Hardening
- Set `Status`: in_progress

### Step 2: Security Checklist

Complete security hardening checklist:

Use **Display Template** from `council-validation.md` to show: Security Hardening Checklist

### Step 3: Vulnerability Scan

Run security scans using available tools (MCP servers preferred, terminal fallbacks provided):

**Dependency Scan** (always available via terminal):
- Node: `npm audit` or `npx snyk test`
- Python: `pip-audit` or `safety check`
- Rust: `cargo audit`

**SAST Scan:**
- Use Semgrep MCP if available (5,000+ rules, OWASP coverage)
- If Semgrep MCP unavailable: run `npx semgrep --config=auto .` via terminal
- Alternatively: use Snyk CLI (`npx snyk code test`) for code-level scanning

**DAST Scan (recommended):**
- Use ZAP MCP if available — run spider + active scan on running application
- If ZAP MCP unavailable: use Antigravity browser extension to manually test injection points (SQLi, XSS, CSRF) against running application
- If neither available: run `nikto -h <url>` via terminal for basic scanning

**Container Scan (if Docker used):**
- Use Trivy MCP if available for Docker image scanning
- If Trivy MCP unavailable: run `trivy image <image-name>` via terminal
- Alternatively: `docker scan <image-name>`

See `.reference/mcp-tool-guide.md` for tool setup and verification.

Use **Display Template** from `council-validation.md` to show: Security Scan Results

### Step 4: Remediation

For each finding:

Use **Display Template** from `council-validation.md` to show: Security Finding: [ID]

### Step 5: Phase Completion Criteria

- [ ] Security checklist complete
- [ ] All critical/high vulnerabilities resolved
- [ ] Dependency vulnerabilities addressed
- [ ] Security scan clean or accepted risk

### Step 6: Complete Phase

Use **Display Template** from `council-validation.md` to show: P4: Security Hardening - Complete

---
