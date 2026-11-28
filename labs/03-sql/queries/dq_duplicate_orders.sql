-- Check: order_id must be unique (expected 0 rows)
-- Tested: appended a duplicate row of 1015 to a copy in /tmp -> query returned 1015 x2
SELECT order_id, COUNT(*) AS times
FROM 'data/orders.csv'
GROUP BY order_id
HAVING COUNT(*) > 1;
