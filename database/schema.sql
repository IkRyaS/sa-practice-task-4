DROP TABLE IF EXISTS quota CASCADE;
DROP TABLE IF EXISTS rate_plan CASCADE;
DROP TABLE IF EXISTS room_category CASCADE;
DROP TABLE IF EXISTS hotel CASCADE;

CREATE TABLE hotel (
    hotel_id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'archive')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE room_category (
    category_id UUID PRIMARY KEY,
    hotel_id UUID NOT NULL REFERENCES hotel(hotel_id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    description TEXT
);

CREATE TABLE quota (
    quota_id UUID PRIMARY KEY,
    category_id UUID NOT NULL REFERENCES room_category(category_id) ON DELETE CASCADE,
    stay_date DATE NOT NULL,
    total INT NOT NULL CHECK (total >= 0),
    sold INT NOT NULL CHECK (sold >= 0),
    available INT NOT NULL CHECK (available >= 0),
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_quota_sold_le_total CHECK (sold <= total),
    CONSTRAINT chk_quota_available CHECK (available = total - sold),
    CONSTRAINT uq_quota_category_date UNIQUE (category_id, stay_date)
);

CREATE TABLE rate_plan (
    rate_plan_id UUID PRIMARY KEY,
    category_id UUID NOT NULL REFERENCES room_category(category_id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    meal_plan VARCHAR(50),
    cancellation_policy TEXT,
    valid_from DATE NOT NULL,
    valid_to DATE NOT NULL,
    CONSTRAINT chk_rate_plan_dates CHECK (valid_from <= valid_to)
);

CREATE INDEX idx_room_category_hotel ON room_category(hotel_id);
CREATE INDEX idx_quota_category_date ON quota(category_id, stay_date);
CREATE INDEX idx_rate_plan_category ON rate_plan(category_id);