# Security Tracking Template

## Purpose

Cumulative security status file that replaces per-gate security checklists. Create as `security-status.md` in the project root at cycle start. Each gate verifies only the criteria new to its phase — previous criteria are inherited.

---

## Template

```markdown
# Security Status — [Cycle Name]

## Planning Phase (Gates 1.5, 3.5, 8)
- [ ] Security requirements documented in specs/security/
- [ ] Threat model referenced or created (specs/security/threat-model.md)
- [ ] Authentication approach defined
- [ ] Authorization approach defined

## Development Phase (Gates I4, I8)
- [ ] No hardcoded secrets (grep: password, api_key, secret, token, credential = 0 matches)
- [ ] Input validation implemented (schemas or middleware on all user inputs)
- [ ] Parameterized queries only (no string concatenation in queries)
- [ ] Authentication implemented and tested
- [ ] Authorization implemented and tested
- [ ] Output encoding on all rendered outputs

## Audit Phase (Gates T3, A2, A3)
- [ ] Security scan clean (Semgrep, npm audit, or equivalent)
- [ ] Vulnerability count: 0 high/critical
- [ ] No information leakage to client (generic errors to client, detailed to logs)
- [ ] Rate limiting on sensitive endpoints

## Validation Phase (Gates V5, C4, P4, E4, S2)
- [ ] OWASP Top 10 verified — all 10 categories reviewed
- [ ] Penetration test passed (Enterprise mode only)
- [ ] Security hardening complete (headers, CORS, CSP)
- [ ] Final security scan clean

## Cumulative Evidence
| Check | Gate Verified | Evidence |
|-------|--------------|----------|
| No secrets | I4 | `grep` output — 0 matches |
| Auth flow | I4 | Login test passes — screenshot/output |
| Input validation | I4 | Schema tests pass — output |
| Security scan | A2 | Scan tool output — 0 high/critical |
| OWASP review | V5 | Security review document |
| Final scan | P4 | Scan tool output — clean |
```

---

## Usage

1. Create `security-status.md` from this template at cycle start (during `/init` or `/new-cycle`)
2. At each gate, check only the criteria in the current phase section
3. Mark criteria with `[x]` and add evidence to the Cumulative Evidence table
4. Previous phase criteria are inherited — do NOT re-verify unless code has changed
5. If a previously-passing criterion is broken by new code, flag immediately and fix before gate
