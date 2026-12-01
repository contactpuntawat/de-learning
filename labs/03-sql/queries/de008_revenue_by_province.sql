-- province sales and separate by Province(unknown order marked as 'Unknown')

-- province_sales: GROUP BY
-- only 'completed' order: WHERE .. = 'completed'
-- ORDER BY province_amount DESC
SELECT COALESCE(c.province, 'Unknown') AS province, SUM(o.amount) AS province_amount
FROM 'data/orders.csv' AS o
LEFT JOIN 'data/customers.csv' AS c
ON o.customer_id = c.customer_id
WHERE o.status = 'completed'
GROUP BY COALESCE(c.province, 'Unknown')
ORDER BY province_amount DESC, province;

-- Reconcile: must equal sum of all provinces above
SELECT SUM(amount) AS total_revenue
FROM 'data/orders.csv'
WHERE status = 'completed';

