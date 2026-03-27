# Technical Decision Framework

## Purpose

Structured methodology for technical decisions when no human is available to consult.
Load this file when facing architecture, library, or pattern choices during Planning Phase 2 or Development waves.

## Core Principle

Choose the SIMPLEST option that meets all requirements. When in doubt, prefer boring technology over cutting-edge. Every dependency is a liability; every abstraction is a cost.

---

## 1. Architecture Pattern Selection

### Decision Matrix

| Factor | Question | If Yes → |
|--------|----------|----------|
| Single deployment | Will this deploy as one unit? | Monolith (modular) |
| Independent scaling | Do components need to scale independently? | Services |
| Team boundaries | Are different teams owning different parts? | Services |
| Simple data model | <10 entities, no complex relationships? | Document store OK |
| Complex relationships | Many-to-many, joins, transactions? | Relational DB |
| Real-time updates | Do clients need live data? | WebSocket/SSE |
| Request-response only | Standard CRUD? | REST |
| Complex queries from frontend | Many filter/sort/paginate combos? | Consider GraphQL |

### Default Stack by Project Type

| project_type | Default Architecture |
|-------------|---------------------|
| web-app | Next.js (or framework per product-concept) + PostgreSQL + ORM |
| api-service | Express/Fastify/Hono + PostgreSQL + ORM |
| cli-tool | Single binary or script, no framework, minimal dependencies |
| library | Zero runtime dependencies, TypeScript, comprehensive types |
| mobile-app | React Native + Expo (or per product-concept) |
| ml-pipeline | Python + established ML framework per product-concept |

Override via ADR when project requirements differ. Document rationale.

### When to Write an ADR

- Choosing a non-default stack component
- Introducing a new architectural pattern
- Selecting between competing approaches with significant tradeoffs
- Any decision that would be hard to reverse later

ADR format: see `/planning-adr` workflow.

---

## 2. Library Selection Criteria

Before adding ANY dependency, verify ALL criteria:

| Criterion | Threshold | How to Check |
|-----------|-----------|-------------|
| Maintained | Last commit <6 months | GitHub repo |
| Adopted | >1,000 GitHub stars OR part of major ecosystem | GitHub |
| Typed | TypeScript types available (built-in or @types/) | npm |
| Sized | <100KB bundle impact (frontend deps only) | bundlephobia.com |
| Secure | No known high/critical vulnerabilities | `npm audit` / `pip-audit` |
| Licensed | MIT, Apache 2.0, BSD, or ISC | package.json license field |

### Selection Priority (use the FIRST that works)

1. Language/framework standard library
2. Dependency already in the project
3. Widely-adopted library (>10K stars, active maintenance)
4. Newer alternative with clear advantages (document in ADR)
5. Custom implementation (last resort — document why libraries don't fit)

### Tiebreaker

If two libraries are equivalent on all criteria: choose the one with more weekly downloads.

### Must Document in ADR

Any library that is: a major dependency (ORM, framework, state management, auth), not the obvious default choice, or has a competing alternative already in the project.

---

## 3. Error Handling Architecture

### Default Pattern by Project Type

| project_type | Pattern |
|-------------|---------|
| web-app | React Error Boundaries (UI) + API error middleware (server) + typed errors for services |
| api-service | Error middleware + typed error classes + structured logging (JSON) |
| cli-tool | Exit codes (0=success, 1=error, 2=usage) + stderr for errors + `--verbose` flag for details |
| library | Never throw from public API. Return typed Result/Either or use documented error subclasses. |
| mobile-app | Component error boundaries + API error handling + crash reporting |
| ml-pipeline | Structured logging + checkpoint recovery + graceful degradation |

### Error Handling Rules

1. **Catch at boundaries** — API handlers, event handlers, CLI entry points, task runners
2. **Propagate through business logic** — Do NOT catch-and-ignore in service/domain layers
3. **Log with context** — Always include: userId (if available), requestId/traceId, operation name, relevant parameters (sanitized)
4. **User-safe messages** — Never expose stack traces, internal paths, or system details to end users
5. **Typed errors** — Use error classes or codes, not raw string messages. Every error should be categorizable.
6. **Retry policy** — Network/transient errors: retry with exponential backoff (max 3). Logic/validation errors: never retry.

### Logging Standards

```
Every log entry MUST include: timestamp (UTC ISO 8601), level, service name, traceId
Levels: ERROR (action required), WARN (investigate soon), INFO (normal operations), DEBUG (development only)
NEVER log: passwords, tokens, credit card numbers, PII, session secrets
ALWAYS log: safe identifiers (userId, orderId, action name)
```

---

## 4. State Management Selection (Frontend)

| Complexity | Solution | When |
|-----------|----------|------|
| Prop drilling ≤2 levels | Props | Simple parent-child |
| 3-5 components sharing state | React Context + useReducer | Auth state, theme, locale |
| Server/API data | TanStack Query (React Query) | Any data from API endpoints |
| Form state | React Hook Form or native form handling | Any forms |
| 5-20 components, client state | Zustand | Shopping cart, UI preferences, wizards |
| Complex client flows | Zustand with slices pattern | Multi-step processes, real-time collaboration |

### Rules

- Server state and client state use DIFFERENT solutions (TanStack Query for server, Zustand for client)
- Never duplicate server data in client state — let the query cache be the source of truth
- If unsure: start with the simpler option and migrate later if needed

---

## 5. API Design Defaults

| Decision | Default | Override When |
|----------|---------|--------------|
| Protocol | REST | Complex nested queries from multiple clients → GraphQL |
| Format | JSON | File transfer → multipart; real-time → WebSocket/SSE |
| Auth | JWT in httpOnly cookie (web) or Bearer token (API-to-API) | OAuth2 if third-party integrations required |
| Versioning | URL path (`/v1/`) for breaking changes | Additive changes don't need versioning |
| Pagination | Cursor-based | Small datasets (<1000 items) → offset OK |
| Rate limiting | Token bucket, configurable per route | Public APIs: strict. Internal: lenient. |
| Validation | Schema validation at API boundary (Zod, Joi, Pydantic) | Always validate; never trust input |
| Error format | `{ error: { code: string, message: string, details?: object } }` | Consistent across all endpoints |

### URL Conventions

```
GET    /v1/resources          — List (with pagination)
GET    /v1/resources/:id      — Get one
POST   /v1/resources          — Create
PUT    /v1/resources/:id      — Full update
PATCH  /v1/resources/:id      — Partial update
DELETE /v1/resources/:id      — Delete

Use plural nouns. Use kebab-case for multi-word resources.
Nest only for true parent-child: /v1/users/:id/orders
Max nesting depth: 2 levels.
```

---

## 6. Testing Strategy Defaults

| Layer | Tool Selection Priority | Coverage Target |
|-------|------------------------|-----------------|
| Unit | Framework built-in (Jest, pytest, cargo test, go test) | ≥80% |
| Integration | Same framework + test database | ≥70% |
| E2E | Playwright (web), Detox (mobile), CLI test harness | Critical user journeys |
| API | Supertest/httpx + schema validation | All endpoints |

### Testing Rules

1. Tests must be deterministic — no flaky tests allowed
2. Tests must be fast — unit tests <5s total, integration <30s
3. Each test tests ONE thing — single assertion focus
4. Test names describe behavior: `should_return_404_when_user_not_found`
5. No test-to-test dependencies — each test sets up its own state
6. Mock external services, not internal modules

---

## 7. Decision Escalation

When this framework doesn't cover a decision:

1. **Check ADRs** — Has this been decided before in this project?
2. **Check project-intelligence.md** — Is there a recorded pattern?
3. **Apply simplicity principle** — Choose the simpler option
4. **Document the decision** — Add to project-intelligence.md with rationale
5. **If truly uncertain** — Flag to user with options and tradeoffs rather than guessing
