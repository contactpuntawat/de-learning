-- Dedup customers: keep the newest row per customer_id (by signup_date)
-- Expected: 1 row per customer_id (7 rows on current data)
-- Tested: copied customers.csv to /tmp, appended a 2nd C001 row (Nonthaburi),
--         joined orders with the deduped result -> 12 rows / 14220 (no fan-out)
WITH customers_dedup AS (
         SELECT customer_id,
                customer_name,
                province,
                signup_date,
                ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY signup_date DESC) AS rn
         FROM 'data/customers.csv'
)
SELECT customer_id, customer_name, province, signup_date
FROM customers_dedup
WHERE rn = 1
ORDER BY customer_id;
