CREATE TABLE IF NOT EXISTS orders (
    order_id    INT PRIMARY KEY,
    order_date  DATE NOT NULL,
    customer_id TEXT,
    product     TEXT,
    category    TEXT,
    amount      NUMERIC(10,2),
    status      TEXT
);
