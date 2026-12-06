# Database Design

BookEasy uses **PostgreSQL**. The design is based on the [user stories](../requirements/user-stories.md), and each table notes the stories it supports.

![BookEasy ERD](erd.png)

- **Source:** [`erd.dbml`](erd.dbml), written in [DBML](https://dbml.dbdiagram.io/docs/). Paste it into [dbdiagram.io](https://dbdiagram.io) to view or edit the diagram.
- **Scope:** the MVP for indoor sports courts.

## Tables

| Table | Purpose |
|---|---|
| `users` | People who log in: owners, admins and customers with accounts |
| `business_types` | Courts now; salons, clinics and vehicle service later |
| `businesses` | A business, its booking link (`slug`), approval status and booking rules |
| `opening_hours` | Opening and closing times for each day of the week |
| `resources` | Anything that can be booked for a time. In the MVP, a court |
| `customers` | Each business's customer list, including guests without accounts |
| `bookings` | A customer's booking of a resource for a time range |
| `blocked_slots` | Times the owner closes a court (Should priority) |
| `payments` | Deposit payments through PayHere |
| `notifications` | Confirmation, reminder and cancellation emails |

## Relationships

- One **user** (owner) has many **businesses**.
- One **business** has many **opening hours**, **resources**, **customers** and **bookings**.
- One **resource** has many **bookings** and **blocked slots**.
- One **customer** has many **bookings**.
- One **booking** has many **payments** (for example, a failed attempt and then a successful one) and many **notifications**.

## Design decisions

### 1. A generic "resource", not a "court" table
A court, a hairstylist and a vehicle service bay are all *something that is booked for a time*. They all go in one `resources` table. Details that differ between business types, such as the sport or the court surface, go in a JSONB column called `attributes`, for example `{"sport": "badminton"}`. Adding salons later will not need a new bookings system.

### 2. Customers are separate from users
Most customers will book as guests with just a name and phone number (US-10), and owners add phone bookings for customers who have no account (US-19). However, the owner still needs to see each customer's history and no-show count (US-21, US-23). So each business has its own `customers` table, matched by phone number. `user_id` is only set when the customer also has an account.

### 3. The price is copied into each booking
US-07 says a price change must not affect existing bookings. `bookings.price` stores the price at the time of booking, rather than reading the court's current price every time.

### 4. Double bookings are prevented by the database
Each booking has a `start_at` and an `end_at` time. From these, the database generates a `time_range` column of type `tstzrange` (a range from start time to end time). A PostgreSQL **exclusion constraint** rejects any new booking whose time overlaps an active booking for the same resource:

```sql
CREATE EXTENSION IF NOT EXISTS btree_gist;

-- inside CREATE TABLE bookings
start_at   TIMESTAMPTZ NOT NULL,
end_at     TIMESTAMPTZ NOT NULL,
time_range TSTZRANGE GENERATED ALWAYS AS (tstzrange(start_at, end_at, '[)')) STORED,
CONSTRAINT chk_bookings_time CHECK (end_at > start_at)

ALTER TABLE bookings ADD CONSTRAINT no_overlapping_bookings
  EXCLUDE USING gist (resource_id WITH =, time_range WITH &&)
  WHERE (status NOT IN ('CANCELLED', 'EXPIRED'));
```

- `&&` means "overlaps". `btree_gist` lets the same index also check `resource_id WITH =`.
- Checking in the application code alone is not enough. Two requests that arrive at the same moment could both see the slot as free. The database checks every insert, so only one of them succeeds (US-10, criterion 3).
- The `WHERE` condition ignores cancelled and expired bookings, so their slots become free again.
- `'[)'` includes the start time and excludes the end time, so a 19:00–20:00 booking and a 20:00–21:00 booking do not overlap.
- Java works with the plain `start_at` and `end_at` timestamps, because Hibernate does not map `tstzrange` out of the box. The database builds `time_range` itself (see [ADR-001](../adr/001-use-postgresql.md)).
- `CHECK (end_at > start_at)` is needed as well. A booking from 19:00 to 19:00 gives an *empty* range, and an empty range overlaps nothing, so without the check it would get past the exclusion constraint.

The full SQL is in the Flyway migration [`V1__create_schema.sql`](../../backend/src/main/resources/db/migration/V1__create_schema.sql). `blocked_slots` uses the same `start_at`, `end_at` and generated `time_range` columns.

The 5-minute slot hold while a customer pays (US-11) is handled in Redis, before the booking reaches the database.

### 5. Data types
| Type | Used for | Why |
|---|---|---|
| `uuid` | All primary keys | IDs cannot be guessed. Someone who sees booking 123 cannot just try 124 |
| `numeric(10,2)` | Money | Exact. `float` causes rounding errors with money |
| `timestamptz` | Times | Stores the time zone, so times are always correct |
| `tstzrange` | Booking times (generated from `start_at` and `end_at`) | Needed for the exclusion constraint |
| `jsonb` | Resource attributes | Flexible fields per business type that can still be searched |
| `varchar` + `CHECK` | Statuses and types | Simpler to change than PostgreSQL enum types, and maps easily to Java enums |

### 6. Guests can cancel without logging in
Each booking has a random, unique `cancel_token`. The cancellation link in the confirmation email contains this token, so a guest can cancel without an account (US-13). The token cannot be guessed, unlike the booking reference.

### 7. Notifications are recorded
Reminders (US-27) are rows in `notifications` with a `scheduled_at` time. A scheduled job sends the pending rows that are due and marks them `SENT`. This means a reminder is never sent twice. When a booking is cancelled, its pending reminder is marked `SKIPPED`.

## Not in the MVP schema

These tables will be added later with database migrations (Flyway) when their features are built:

| Table | When |
|---|---|
| `services` and `resource_services` | Salon module (for example, which stylists offer which services, a many-to-many relationship) |
| `knowledge_chunks` (pgvector) | AI assistant phase, for searching business information |
| `recurring_bookings` | Weekly recurring bookings (US-16) |
