# MCP Tool Guide

## Purpose

Maps framework phases to recommended MCP servers for agent-native testing, security scanning, performance auditing, and UI verification. All tool references include terminal-based fallbacks for environments where MCP servers aren't configured.

---

## Recommended MCP Configuration per Council

### Planning Council
No MCP servers required. Planning is document-driven.

### Development Council
| MCP Server | Purpose | Used In |
|------------|---------|---------|
| **Playwright MCP** | E2E testing, browser automation, Visual QA screenshots | `/dev-wave-5`, `/dev-wave-6`, Visual QA loop |
| **Browser Extension** | Screenshot capture, UI navigation, session recording | `/dev-visual-assets`, `/dev-verify-aiou`, Visual QA loop |
| **Stitch MCP** | AI-generated UI screens, code extraction, design system synthesis | `/dev-wave5-start`, `/dev-wave5-next` (VISUAL AIOUs) |
| **shadcn/ui MCP** | Component discovery + installation from registries | `/dev-wave5-next` (component-based AIOUs) |
| **Spline MCP** | 3D scene creation, materials, animations, React/Next.js export | `/dev-wave5-next` (AIOUs with 3D elements) |
| **Figma MCP** *(detected, not pre-integrated)* | Design-to-code from Figma files, design token extraction | `/dev-wave5-start` (if user has it connected) |

### Audit Council
| MCP Server | Purpose | Used In |
|------------|---------|---------|
| **Browser Extension** | Screenshot capture, UI navigation, responsive testing | `/audit-t3` (GUI Analysis) |
| **Playwright MCP** | Automated browser testing | `/audit-t4` (Integration Testing) |
| **Lighthouse MCP** | Web vitals, accessibility auditing | `/audit-t3`, `/audit-t5` |
| **k6 MCP** | Load testing | `/audit-t5` (Performance & Security) |
| **Semgrep MCP** | SAST scanning | `/audit-t5` (Security Testing) |
| **ZAP MCP** | DAST scanning | `/audit-t5` (Security Testing) |

### Validation Council
| MCP Server | Purpose | Used In |
|------------|---------|---------|
| **Browser Extension** | Screenshot evidence, before/after capture, session recording | `/validate-e2e-test`, `/validate-e4`, Correction Track |
| **Playwright MCP** | Deterministic E2E test execution | `/validate-e2e-test`, `/validate-c3` |
| **Lighthouse MCP** | Performance baseline, web vitals monitoring | `/validate-p3` |
| **Chrome DevTools MCP** | Runtime performance traces, memory profiling | `/validate-p3` |
| **k6 MCP** | Load testing (normal, peak, stress) | `/validate-p3` |
| **Semgrep MCP** | SAST scanning (5,000+ rules) | `/validate-p4` |
| **Snyk CLI** | Dependency vulnerability scanning | `/validate-p4` |
| **ZAP MCP** | DAST scanning (passive + active) | `/validate-p4` |
| **Trivy MCP** | Container image scanning | `/validate-p4` |

---

## Tool Capability Matrix

### Testing & Security Tools
| Capability | Browser Extension | Playwright MCP | Lighthouse MCP | k6 MCP | Semgrep MCP | ZAP MCP | Trivy MCP |
|-----------|-------------------|----------------|----------------|--------|-------------|---------|-----------|
| Screenshot capture | Yes | Yes | No | No | No | No | No |
| Video recording | Yes (WebP) | No | No | No | No | No | No |
| UI navigation | Yes | Yes | No | No | No | No | No |
| Viewport resize | Yes | Yes | No | No | No | No | No |
| DOM interaction | Yes | Yes | No | No | No | No | No |
| Performance audit | No | No | Yes | No | No | No | No |
| Load testing | No | No | No | Yes | No | No | No |
| SAST scanning | No | No | No | No | Yes | No | No |
| DAST scanning | No | No | No | No | No | Yes | No |
| Container scanning | No | No | No | No | No | No | Yes |
| Accessibility audit | No | No | Yes | No | No | No | No |

### UI Design Tools
| Capability | Stitch MCP | shadcn/ui MCP | Spline MCP |
|-----------|------------|---------------|------------|
| AI screen generation | Yes | No | No |
| Code extraction (HTML/React) | Yes | No | Yes (React/Next.js runtime) |
| Design context/token extraction | Yes | No | No |
| Component discovery | No | Yes | No |
| Component installation | No | Yes | No |
| Registry browsing | No | Yes | No |
| 3D scene creation | No | No | Yes |
| Material/texture management | No | No | Yes |
| Animation authoring | No | No | Yes |
| Event/interaction system | No | No | Yes |
| Project management | Yes | No | Yes |

---

## Setup Verification

Before starting a council that uses MCP servers, verify availability:

### Browser Extension (Antigravity)
```
Verify: Green status indicator visible in IDE status bar
Test: browser.capture_screenshot_and_save → should save a .webp file
```

### Playwright MCP
```
Verify: MCP server listed in active connections
Test: browser_take_screenshot → should return screenshot data
Fallback: npx playwright test (if Playwright is installed as a project dependency)
```

### Lighthouse MCP
```
Verify: MCP server listed in active connections
Test: lighthouse_audit with a URL → should return performance metrics
Fallback: npx lighthouse <url> --output=json --chrome-flags="--headless"
```

### k6 MCP
```
Verify: MCP server listed in active connections
Test: execute_k6_test with a simple script → should return metrics
Fallback: Generate k6 script, instruct user to run `k6 run script.js` manually
```

### Semgrep MCP
```
Verify: MCP server listed in active connections
Test: Run scan on a single file → should return findings
Fallback: npx semgrep --config=auto . (or pip install semgrep && semgrep --config=auto .)
```

### ZAP MCP
```
Verify: MCP server listed in active connections
Test: Run passive scan on running application → should return findings
Fallback: Use browser extension to manually test OWASP Top 10 injection points
```

### Trivy MCP
```
Verify: MCP server listed in active connections
Test: Scan a Docker image → should return vulnerability report
Fallback: trivy image <image-name> (if Trivy CLI installed)
```

### Stitch MCP
```
Verify: Look for tools: generate_screen_from_text, fetch_screen_code, extract_design_context
Test: list_projects → should return project list (requires Google Cloud auth)
Setup: npm install stitch-mcp && gcloud auth application-default login
Fallback: Manual design → code workflow using frontend-design skill + design-system.md
```

### shadcn/ui MCP
```
Verify: Look for shadcn-prefixed tools or registry browsing tools
Test: Browse registry → should return component list
Setup: Configure MCP server per shadcn/ui docs (https://ui.shadcn.com/docs/mcp)
Fallback: npx shadcn@latest add <component> (CLI-based installation)
```

### Spline MCP
```
Verify: Look for spline-prefixed tools or 3D scene management tools
Test: List projects or create test scene → should return scene data
Setup: npm install spline-mcp-server (see https://github.com/aydinfer/spline-mcp-server)
Fallback: Manual Spline.design usage + export code, or skip 3D elements
```

### Figma MCP (detected during UI MCP Discovery, not pre-integrated)
```
Verify: Look for get_design_context, get_variable_defs, figma-prefixed tools
Test: whoami → should return authenticated user info
Setup: See https://developers.figma.com/docs/figma-mcp-server/ (remote or desktop mode)
Fallback: Manual design token extraction from Figma exports
Note: If detected during Wave 5 MCP discovery, offer to user. Use for design context extraction.
```

---

## Fallback Protocols

When a recommended MCP server is unavailable, use these alternatives:

| MCP Server | Primary Fallback | Secondary Fallback |
|------------|-----------------|-------------------|
| Browser Extension | Playwright MCP (`browser_take_screenshot`) | Request user provide screenshot |
| Playwright MCP | Browser Extension for manual testing | Terminal: `npx playwright test` |
| Lighthouse MCP | Terminal: `npx lighthouse <url> --output=json` | Browser DevTools Lighthouse tab (request user) |
| k6 MCP | Generate k6 script + instruct user to run manually | Terminal: `ab -n 100 -c 10 <url>` (basic load test) |
| Semgrep MCP | Terminal: `npx semgrep --config=auto .` | Terminal: `npm audit` (dependency-only) |
| ZAP MCP | Browser Extension to test injection points manually | Terminal: `nikto -h <url>` (basic web scanner) |
| Chrome DevTools MCP | Lighthouse MCP for performance metrics | Terminal: `npx clinic doctor -- node server.js` |
| Trivy MCP | Terminal: `trivy image <image-name>` | Terminal: `docker scan <image-name>` |
| Stitch MCP | Manual design with `frontend-design` skill + `design-system.md` | Code from scratch using UI skills |
| shadcn/ui MCP | Terminal: `npx shadcn@latest add <component>` | Manual component installation |
| Spline MCP | Manual Spline.design → export code → integrate | Skip 3D elements or use CSS-only alternatives |
| Figma MCP | Manual design token extraction from Figma exports | Use design-system.md tokens directly |

**Key principle**: Every workflow must function WITHOUT MCP servers by falling back to terminal commands and/or user-provided evidence. MCP servers enhance speed and automation but are never hard requirements.

---

## When to Reference This Guide

- **Session start**: Check which MCP servers are available for the current council
- **Workflow prerequisites**: Verify required tools before starting audit/validation workflows
- **Fallback decisions**: When a recommended tool isn't available, consult the fallback table
- **New project setup**: Configure MCP servers before first Audit or Validation cycle
