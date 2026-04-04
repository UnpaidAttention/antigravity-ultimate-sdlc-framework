# API Design Specification: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Planning Council Phase 3.5 (AIOU Decomposition)
**Status**: Draft | Reviewed
**API Style**: [REST / GraphQL / gRPC / Hybrid]
**Base URL**: [e.g., `/api/v1`]

---

## 1. API Design Principles

### Conventions
- **Naming**: [e.g., kebab-case for URLs, camelCase for JSON fields]
- **Versioning**: [e.g., URL prefix `/api/v1`]
- **Pagination**: [e.g., cursor-based with `?cursor=X&limit=N`]
- **Filtering**: [e.g., query params `?status=active&type=admin`]
- **Sorting**: [e.g., `?sort=created_at&order=desc`]
- **Date format**: [e.g., ISO 8601 UTC]

### Standard Response Envelope
```json
{
  "success": true,
  "data": { },
  "error": null,
  "meta": {
    "total": 100,
    "page": 1,
    "limit": 20,
    "cursor": "abc123"
  }
}
```

---

## 2. Authentication & Authorization

- **Auth flow**: [e.g., Google SSO → JWT access token + refresh token]
- **Header format**: `Authorization: Bearer <token>`
- **Token lifecycle**: Access [duration], Refresh [duration], Revocation [method]
- **Role-based access**:

| Role | Endpoints Accessible | Restrictions |
|------|---------------------|-------------|
| [admin] | All | None |
| [user] | [List] | [What's restricted] |
| [viewer] | [List] | Read-only |

---

## 3. Endpoint Specifications

*For each endpoint, grouped by module/domain.*

### Module: [Module Name]

#### `[METHOD] /api/v1/[resource]`

**Purpose**: [One sentence]
**Auth**: [Role(s) required]
**Rate limit**: [e.g., 100 req/min per user]
**Cache**: [e.g., `Cache-Control: max-age=300` or None]

**Request**:
| Parameter | Location | Type | Required | Validation | Description |
|-----------|----------|------|----------|------------|-------------|
| [param] | path/query/body | [type] | Yes/No | [Rules] | [Description] |

**Responses**:
| Status | Condition | Body Schema |
|--------|-----------|-------------|
| 200 | Success | `{ "success": true, "data": { ... } }` |
| 400 | Validation error | `{ "success": false, "error": { "code": "VALIDATION_ERROR", "message": "...", "fields": [...] } }` |
| 401 | Not authenticated | `{ "success": false, "error": { "code": "UNAUTHORIZED" } }` |
| 403 | Not authorized | `{ "success": false, "error": { "code": "FORBIDDEN" } }` |
| 404 | Resource not found | `{ "success": false, "error": { "code": "NOT_FOUND" } }` |
| 500 | Server error | `{ "success": false, "error": { "code": "INTERNAL_ERROR" } }` |

---

## 4. WebSocket / Real-Time Specifications

*If the product has real-time features:*

### Connection: `ws://[host]/api/v1/[channel]`

- **Auth handshake**: [How authentication works on connect]
- **Message types**:

| Type | Direction | Schema | Description |
|------|-----------|--------|-------------|
| subscribe | Client → Server | `{ "type": "subscribe", "channel": "..." }` | [Description] |
| data | Server → Client | `{ "type": "data", "payload": { ... } }` | [Description] |
| error | Server → Client | `{ "type": "error", "code": "...", "message": "..." }` | [Description] |

- **Reconnection**: [Strategy — e.g., exponential backoff, max 5 retries]

*If not applicable, write "N/A — no real-time features."*

---

## 5. Error Handling Standard

### Error Response Schema
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable message",
    "details": { },
    "request_id": "uuid"
  }
}
```

### Error Code Registry
| Code | HTTP Status | Description | Retry? |
|------|------------|-------------|--------|
| VALIDATION_ERROR | 400 | Input validation failed | No — fix input |
| UNAUTHORIZED | 401 | Missing or invalid auth | No — re-authenticate |
| FORBIDDEN | 403 | Insufficient permissions | No |
| NOT_FOUND | 404 | Resource doesn't exist | No |
| RATE_LIMITED | 429 | Too many requests | Yes — after Retry-After header |
| INTERNAL_ERROR | 500 | Unexpected server error | Yes — with backoff |
| SERVICE_UNAVAILABLE | 503 | Dependency down | Yes — with backoff |

---

## 6. Webhook Specifications

*If the product sends webhooks:*

| Event Type | Trigger | Payload Schema | Retry Policy |
|-----------|---------|---------------|-------------|
| [event] | [When fired] | `{ ... }` | [Retries, backoff] |

- **Signature verification**: [e.g., HMAC-SHA256 in `X-Signature` header]
- **Delivery guarantee**: [At-least-once / Best-effort]

*If not applicable, write "N/A — no webhooks."*

---

## Traceability

### Endpoint ↔ Feature Map
| Endpoint | Powers Feature(s) | AIOU(s) |
|----------|------------------|---------|
| [endpoint] | FEAT-XXX | AIOU-XXX |

*Every screen and feature in the FEAT specs should be traceable to the API endpoints that power it.*

*This document is referenced by:*
- Development Wave 4 (API Layer) — Implementation blueprint
- Gate I4 — Verify all endpoints implemented with correct response codes
- Gate I8 — Verify all endpoints tested

*This document references:*
- All `specs/features/FEAT-XXX.md` — Feature-level API requirements
- `specs/architecture/database-design.md` — Data model powering responses
- `specs/adrs/ADR-XXX.md` — API style and framework decisions
