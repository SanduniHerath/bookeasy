-- BookEasy schema, version 1 (MVP: indoor sports courts).
-- Source of truth for the design: docs/database/erd.dbml
-- Flyway runs this file once. Never edit it after it is merged: add a new V2, V3, ... file instead.

-- Lets a GiST index combine "equals" on UUIDs with "overlaps" on time ranges.
-- Needed by the exclusion constraint on bookings.
CREATE EXTENSION IF NOT EXISTS btree_gist;

-- ---------- Accounts ----------

CREATE TABLE users (
    id                 UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    full_name          VARCHAR(100) NOT NULL,
    email              VARCHAR(255) NOT NULL UNIQUE,
    phone              VARCHAR(20),
    password_hash      VARCHAR(255) NOT NULL,
    role               VARCHAR(20)  NOT NULL CHECK (role IN ('CUSTOMER', 'OWNER', 'ADMIN')),
    preferred_language VARCHAR(5)   NOT NULL DEFAULT 'en' CHECK (preferred_language IN ('en', 'si', 'ta')),
    created_at         TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at         TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- ---------- Business setup ----------

CREATE TABLE business_types (
    id   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code VARCHAR(30)  NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE businesses (
    id                        UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id                  UUID          NOT NULL REFERENCES users (id),
    business_type_id          UUID          NOT NULL REFERENCES business_types (id),
    name                      VARCHAR(100)  NOT NULL,
    slug                      VARCHAR(100)  NOT NULL UNIQUE,
    description               TEXT,
    address                   VARCHAR(255)  NOT NULL,
    city                      VARCHAR(100),
    phone                     VARCHAR(20)   NOT NULL,
    logo_url                  VARCHAR(500),
    status                    VARCHAR(20)   NOT NULL DEFAULT 'PENDING'
                                  CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    rejection_reason          TEXT,
    slot_length_minutes       INT           NOT NULL DEFAULT 60 CHECK (slot_length_minutes > 0),
    cancellation_cutoff_hours INT           NOT NULL DEFAULT 6 CHECK (cancellation_cutoff_hours >= 0),
    deposit_type              VARCHAR(10)   NOT NULL DEFAULT 'NONE'
                                  CHECK (deposit_type IN ('NONE', 'FIXED', 'PERCENT')),
    deposit_value             NUMERIC(10, 2),
    refund_policy             TEXT,
    created_at                TIMESTAMPTZ   NOT NULL DEFAULT now(),
    updated_at                TIMESTAMPTZ   NOT NULL DEFAULT now(),

    -- NONE needs no value. FIXED needs an amount of 0 or more. PERCENT needs 0 to 100.
    CONSTRAINT chk_businesses_deposit CHECK (
        deposit_type = 'NONE'
        OR (deposit_type = 'FIXED' AND deposit_value >= 0)
        OR (deposit_type = 'PERCENT' AND deposit_value BETWEEN 0 AND 100)
    )
);

CREATE INDEX idx_businesses_owner ON businesses (owner_id);
CREATE INDEX idx_businesses_type ON businesses (business_type_id);

CREATE TABLE opening_hours (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    business_id UUID     NOT NULL REFERENCES businesses (id),
    day_of_week SMALLINT NOT NULL CHECK (day_of_week BETWEEN 1 AND 7), -- 1 = Monday ... 7 = Sunday (ISO 8601)
    open_time   TIME,
    close_time  TIME,
    is_closed   BOOLEAN  NOT NULL DEFAULT FALSE,

    UNIQUE (business_id, day_of_week),

    -- An open day needs both times. There is no "close > open" check on purpose,
    -- because some courts close at midnight or later (e.g. 16:00 to 00:00).
    CONSTRAINT chk_opening_hours_times CHECK (
        is_closed OR (open_time IS NOT NULL AND close_time IS NOT NULL)
    )
);
-- The UNIQUE (business_id, day_of_week) index also serves lookups by business_id.

-- ---------- Resources (courts) ----------

CREATE TABLE resources (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    business_id    UUID           NOT NULL REFERENCES businesses (id),
    name           VARCHAR(100)   NOT NULL,
    attributes     JSONB          NOT NULL DEFAULT '{}',
    price_per_hour NUMERIC(10, 2) NOT NULL CHECK (price_per_hour >= 0),
    is_active      BOOLEAN        NOT NULL DEFAULT TRUE,
    created_at     TIMESTAMPTZ    NOT NULL DEFAULT now(),
    updated_at     TIMESTAMPTZ    NOT NULL DEFAULT now()
);

CREATE INDEX idx_resources_business ON resources (business_id);

-- ---------- Customers ----------

CREATE TABLE customers (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    business_id UUID         NOT NULL REFERENCES businesses (id),
    user_id     UUID         REFERENCES users (id),
    full_name   VARCHAR(100) NOT NULL,
    phone       VARCHAR(20)  NOT NULL,
    email       VARCHAR(255),
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),

    UNIQUE (business_id, phone)
);
-- The UNIQUE (business_id, phone) index also serves lookups by business_id.
CREATE INDEX idx_customers_user ON customers (user_id);

-- ---------- Bookings ----------

-- The ERD shows a single time_range column. Here the booking has two plain columns,
-- start_at and end_at, which map easily to Java, and time_range is generated from them
-- for the database to use. '[)' = start included, end excluded, so 19:00-20:00 and
-- 20:00-21:00 do not overlap and back-to-back bookings are allowed. (See ADR-001.)
CREATE TABLE bookings (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    reference      VARCHAR(12)    NOT NULL UNIQUE,
    business_id    UUID           NOT NULL REFERENCES businesses (id),
    resource_id    UUID           NOT NULL REFERENCES resources (id),
    customer_id    UUID           NOT NULL REFERENCES customers (id),
    created_by     UUID           REFERENCES users (id),
    start_at       TIMESTAMPTZ    NOT NULL,
    end_at         TIMESTAMPTZ    NOT NULL,
    time_range     TSTZRANGE      GENERATED ALWAYS AS (tstzrange(start_at, end_at, '[)')) STORED,
    status         VARCHAR(20)    NOT NULL CHECK (status IN (
                                      'PENDING_PAYMENT', 'CONFIRMED', 'CANCELLED',
                                      'EXPIRED', 'NO_SHOW', 'COMPLETED')),
    source         VARCHAR(10)    NOT NULL CHECK (source IN ('ONLINE', 'PHONE', 'CHAT')),
    price          NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    deposit_amount NUMERIC(10, 2) NOT NULL DEFAULT 0,
    payment_status VARCHAR(20)    NOT NULL CHECK (payment_status IN (
                                      'UNPAID', 'PAY_AT_VENUE', 'DEPOSIT_PAID', 'PAID', 'REFUNDED')),
    cancel_token   VARCHAR(64)    NOT NULL UNIQUE,
    cancel_reason  TEXT,
    cancelled_at   TIMESTAMPTZ,
    created_at     TIMESTAMPTZ    NOT NULL DEFAULT now(),
    updated_at     TIMESTAMPTZ    NOT NULL DEFAULT now(),

    CONSTRAINT chk_bookings_time CHECK (end_at > start_at),
    CONSTRAINT chk_bookings_deposit CHECK (deposit_amount >= 0 AND deposit_amount <= price)
);

-- The core rule of BookEasy: two active bookings for the same court can never overlap.
-- PostgreSQL enforces this even when two requests arrive at the same moment.
-- Cancelled and expired bookings are ignored, so their slots become free again.
-- This also creates a GiST index on (resource_id, time_range), which serves lookups by resource_id.
ALTER TABLE bookings ADD CONSTRAINT no_overlapping_bookings
    EXCLUDE USING gist (resource_id WITH =, time_range WITH &&)
    WHERE (status NOT IN ('CANCELLED', 'EXPIRED'));

-- The owner's daily schedule: "all bookings for this business that overlap this day".
-- It also serves lookups by business_id.
CREATE INDEX idx_bookings_business_time ON bookings USING gist (business_id, time_range);
CREATE INDEX idx_bookings_customer ON bookings (customer_id);
CREATE INDEX idx_bookings_created_by ON bookings (created_by);

CREATE TABLE blocked_slots (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    resource_id UUID         NOT NULL REFERENCES resources (id),
    start_at    TIMESTAMPTZ  NOT NULL,
    end_at      TIMESTAMPTZ  NOT NULL,
    time_range  TSTZRANGE    GENERATED ALWAYS AS (tstzrange(start_at, end_at, '[)')) STORED,
    reason      VARCHAR(255),
    created_by  UUID         NOT NULL REFERENCES users (id),
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),

    CONSTRAINT chk_blocked_slots_time CHECK (end_at > start_at)
);

-- "Which blocked slots for this court overlap this day?" It also serves lookups by resource_id.
CREATE INDEX idx_blocked_slots_resource_time ON blocked_slots USING gist (resource_id, time_range);
CREATE INDEX idx_blocked_slots_created_by ON blocked_slots (created_by);

-- ---------- Payments and notifications ----------

CREATE TABLE payments (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    booking_id          UUID           NOT NULL REFERENCES bookings (id),
    amount              NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
    currency            CHAR(3)        NOT NULL DEFAULT 'LKR',
    provider            VARCHAR(20)    NOT NULL DEFAULT 'PAYHERE',
    provider_order_id   VARCHAR(100)   NOT NULL UNIQUE,
    provider_payment_id VARCHAR(100),
    status              VARCHAR(20)    NOT NULL CHECK (status IN ('PENDING', 'SUCCESS', 'FAILED', 'REFUNDED')),
    paid_at             TIMESTAMPTZ,
    created_at          TIMESTAMPTZ    NOT NULL DEFAULT now()
);

CREATE INDEX idx_payments_booking ON payments (booking_id);

CREATE TABLE notifications (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    booking_id   UUID        NOT NULL REFERENCES bookings (id),
    channel      VARCHAR(10) NOT NULL DEFAULT 'EMAIL' CHECK (channel IN ('EMAIL', 'SMS', 'WHATSAPP')),
    type         VARCHAR(20) NOT NULL CHECK (type IN ('CONFIRMATION', 'REMINDER', 'CANCELLATION')),
    status       VARCHAR(10) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'SENT', 'FAILED', 'SKIPPED')),
    scheduled_at TIMESTAMPTZ NOT NULL,
    sent_at      TIMESTAMPTZ
);

CREATE INDEX idx_notifications_booking ON notifications (booking_id);
-- The scheduled job asks: "PENDING notifications whose scheduled_at has passed".
CREATE INDEX idx_notifications_status_scheduled ON notifications (status, scheduled_at);
