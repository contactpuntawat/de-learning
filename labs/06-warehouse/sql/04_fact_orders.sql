-- fact_orders: grain = 1 row per order
DROP TABLE IF EXISTS dw.fact_orders;

CREATE TABLE dw.fact_orders (
    order_id      INT PRIMARY KEY,
    date_key      INT NOT NULL REFERENCES dw.dim_date,
    customer_key  INT NOT NULL REFERENCES dw.dim_customer,
    product_key   INT NOT NULL REFERENCES dw.dim_product,
    status        TEXT,
    amount        NUMERIC(10,2)
);

INSERT INTO dw.fact_orders
SELECT o.order_id,
       d.date_key,
       COALESCE(c.customer_key, 0),      -- หาลูกค้าไม่เจอ ใช้ key อะไร
       p.product_key,
       o.status,
       o.amount
FROM orders AS o
LEFT JOIN dw.dim_date     AS d ON o.order_date  = d.full_date
LEFT JOIN dw.dim_customer AS c ON o.customer_id = c.customer_id
LEFT JOIN dw.dim_product  AS p ON o.product     = p.product_name;

SELECT * FROM dw.fact_orders ORDER BY order_id;

-- Reconcile: must equal raw orders (completed = 14220)
SELECT SUM(amount) AS revenue FROM dw.fact_orders WHERE status = 'completed';
