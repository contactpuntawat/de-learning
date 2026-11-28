-- loyal customer: HAVING COUNT(*) >= 2
-- status = 'completed'
-- show: number of order(COUNT order_id) and total of amount(SUM amount)
-- no contain anonymous customer: and customer_id IS NOT NULL
-- ORDER BY total_amount DESC
SELECT customer_id, COUNT(order_id) AS order_count, SUM(amount) AS total_amount
FROM 'data/orders.csv'
WHERE status = 'completed' AND customer_id IS NOT NULL
GROUP BY customer_id
HAVING COUNT(customer_id) >= 2
ORDER BY total_amount DESC;
