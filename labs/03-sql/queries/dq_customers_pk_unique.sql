-- this is query to check that we have a duplicated data or not
-- SELECT ..'(column name that you want)', COUNT(*)
-- FROM ..
-- GROUP BY ..
-- HAVING COUNT(*) > 1

-- if you check the PK data -> it should not duplicate or more than one
-- Check: customer_id in customers must be unique (expected 0 rows)
-- Tested: appended a 2nd C001 row to a copy in /tmp -> query returned C001 x2

SELECT customer_id, COUNT(*) AS times
FROM 'data/customers.csv'
GROUP BY customer_id
HAVING COUNT(*) > 1;
