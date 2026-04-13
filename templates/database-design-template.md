# Database Design Document: [PRODUCT_NAME]

**Created**: [DATE]
**Source**: Planning Council Phase 2 (Architecture)
**Status**: Draft | Reviewed
**Database Engine**: [e.g., PostgreSQL 16, SQLite, Cloud SQL]

---

## 1. Data Model Overview

*Describe the conceptual data model — major entity groups, their purpose, and how they relate.*

[OVERVIEW — 2-3 paragraphs describing the domain model at a high level]

---

## 2. Schema Design

*For EACH table, define the complete specification.*

### Table: [table_name]

**Purpose**: [One sentence]
**Estimated rows (1yr)**: [Number]
**Row lifecycle**: Insert-only / Updateable / Soft-delete / Hard-delete

| Column | Type | Constraints | Default | Notes |
|--------|------|------------|---------|-------|
| id | UUID | PK, NOT NULL | gen_random_uuid() | |
| [column] | [type] | [FK, NOT NULL, UNIQUE, CHECK] | [default] | [notes] |
| created_at | TIMESTAMPTZ | NOT NULL | NOW() | |
| updated_at | TIMESTAMPTZ | NOT NULL | NOW() | Auto-updated by trigger |

**Indexes**:
| Name | Columns | Type | Partial Condition |
|------|---------|------|-------------------|
| [idx_name] | [columns] | B-tree / GIN / GiST | [condition or N/A] |

---

## 3. Relationship Diagram

*All foreign key relationships.*

| Parent Table | Child Table | Cardinality | ON DELETE | ON UPDATE |
|-------------|-------------|-------------|-----------|-----------|
| [parent] | [child] | 1:N / 1:1 / M:N | CASCADE / SET NULL / RESTRICT | CASCADE / NO ACTION |

*For M:N relationships, specify the join table and its columns.*

---

## 4. Enumeration Types

| Enum Name | Valid Values | Used By |
|-----------|-------------|---------|
| [enum_name] | value_1, value_2, value_3 | [table.column] |

---

## 5. Time-Series Data Strategy

*If the product stores metrics, monitoring, or event data:*

- Partition scheme: [By day / week / month]
- Retention policy: Hot [duration], Warm [duration], Cold [duration], Archive/Delete [duration]
- Aggregation: Raw → [Hourly rollup] → [Daily rollup]
- Query optimization: [Indexes, materialized views, partition pruning strategy]

*If not applicable, write "N/A — no time-series data in this product."*

---

## 6. Caching Layer Design

| Cache Key Pattern | Data Cached | TTL | Invalidation Trigger |
|-------------------|------------|-----|---------------------|
| [pattern — e.g., `user:{id}:profile`] | [What's cached] | [Duration] | [What causes invalidation] |

*Cache technology: [e.g., Redis, Memorystore, in-memory]*

---

## 7. Migration Strategy

- Migration tooling: [e.g., Prisma Migrate, Flyway, Alembic, Diesel]
- Naming convention: [e.g., `YYYYMMDDHHMMSS_description.sql`]
- Rollback approach: [Every migration has a corresponding down migration / Compensating migrations]
- Seed data: [Reference data, initial config, test fixtures]

---

## 8. Security & Access Control

- Row-level security: [Policies or N/A]
- Database roles: [List roles and permissions]
- Connection security: [SSL required, IAM auth, connection pooling]
- Sensitive data: [Columns requiring encryption or masking]
- PII handling: [Specific columns, anonymization strategy]

---

## 9. Performance Considerations

- Expected query patterns: [Read-heavy / Write-heavy / Mixed]
- Connection pooling: [Pool size, tool — e.g., PgBouncer, built-in]
- Vacuum/maintenance: [Strategy for large tables]
- Monitoring: [Slow query log config, pg_stat_statements setup]

---

## Traceability

*This document is referenced by:*
- Phase 3 (Features) — FEAT spec "Data Requirements" validated against this schema
- Phase 3.5 (AIOUs) — Wave 2 AIOUs reference this as implementation blueprint
- Development Wave 2 — Direct implementation guide
- Gate I4 — Schema implemented matches design

*This document references:*
- `specs/adrs/ADR-XXX.md` — Database technology selection ADR
- `specs/scope-lock.md` — Features driving data requirements
- `product-concept.md` — Data entities from concept
