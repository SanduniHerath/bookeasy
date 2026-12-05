# ADR-001: Use PostgreSQL as the main database

- **Status:** Accepted
- **Date:** 2026-12-05

## Context

BookEasy needs one main database for the MVP. The [user stories](../requirements/user-stories.md) and the [database design](../database/README.md) show what it must support:

- **Relational data.** Businesses own courts, courts have bookings, bookings belong to customers and have payments. These links must stay consistent.
- **No double bookings.** Two customers must never book the same court for overlapping times, even when their requests arrive at the same moment (US-10). This is the core promise of the product.
- **Flexible fields per business type.** A court has a sport, and later a stylist will have a speciality. These fields should not need a new table for every business type.
- **Vector search.** The AI assistant will search business information using embeddings, for RAG (US-29).
- **Free hosting.** The project must run on free tiers.

## Options considered

| Need | PostgreSQL | MySQL | MongoDB |
|---|---|---|---|
| Prevent overlapping bookings in the database | ✅ Range types (`tstzrange`) and exclusion constraints are built in | ❌ No range types or exclusion constraints. The application must lock rows and check for overlaps itself | ❌ No equivalent. The application must check for overlaps, or store one document per slot |
| Relationships and foreign keys | ✅ | ✅ | ❌ No foreign keys. Links between documents are not enforced |
| Flexible fields | ✅ `jsonb`, which can be indexed and searched | ⚠️ `JSON` type. Indexing needs generated columns | ✅ Documents are flexible by design |
| Vector search | ✅ The `pgvector` extension, available on free hosts | ⚠️ A `VECTOR` type since MySQL 9, but vector search is mainly offered in Oracle's HeatWave cloud service | ⚠️ Atlas Vector Search, only on MongoDB Atlas |
| Free hosting | ✅ Neon, Supabase | ⚠️ Fewer free managed options | ✅ MongoDB Atlas free tier |

**MySQL** would handle the relational data well, but preventing double bookings would depend on correct locking in the application code. A single mistake, or a new code path such as the AI assistant, could allow overlapping bookings.

**MongoDB** suits flexible data, but bookings, customers and payments are relational. Without foreign keys or overlap constraints, the database could not protect the most important rules.

## Decision

Use **PostgreSQL** as the main database.

Its **exclusion constraint** makes double bookings impossible at the database level, whichever part of the system creates the booking:

```sql
ALTER TABLE bookings ADD CONSTRAINT no_overlapping_bookings
  EXCLUDE USING gist (resource_id WITH =, time_range WITH &&)
  WHERE (status NOT IN ('CANCELLED', 'EXPIRED'));
```

PostgreSQL also covers the other needs in one database: foreign keys for relational data, `jsonb` for flexible fields, and `pgvector` for the AI assistant. It will be hosted on **Neon** (free tier).

## Consequences

### Positive

- The database guarantees that bookings never overlap, even with simultaneous requests from the web app, the owner's dashboard and the AI assistant.
- Relational data, flexible fields and vector search live in one database, so there are fewer services to run, back up and learn.
- Integration tests can run against a real PostgreSQL database using Testcontainers, so the exclusion constraint is tested exactly as it runs in production.
- PostgreSQL is widely used, and its skills transfer to most backend jobs.

### Negative

- **Tied to PostgreSQL.** Range types, exclusion constraints and `pgvector` are PostgreSQL features. Moving to another database later would mean redesigning double-booking prevention.
- **Extra work with JPA.** Hibernate does not map `tstzrange` out of the box. A planned solution for Phase 2 is to store `start_at` and `end_at` as normal timestamp columns, and make `time_range` a generated column built from them. The Java code then only works with normal timestamps.
- **More to learn.** Exclusion constraints, GiST indexes and `pgvector` are less common than basic SQL, and need to be learned along the way.
- **Free tier limits.** Neon's free tier limits storage and pauses the database when it is idle, so the first request after a quiet period is slower. This is acceptable for an MVP.
