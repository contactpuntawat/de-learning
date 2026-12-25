-- Customers table: 1 row per customer
CREATE TABLE IF NOT EXISTS customers (
    customer_id   TEXT PRIMARY KEY,
    customer_name TEXT,
    province      TEXT,
    signup_date   DATE NOT NULL
);
