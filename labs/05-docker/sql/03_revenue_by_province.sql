-- Completed revenue by province (no matching customer = 'Unknown')
SELECT COALESCE(c.province, 'Unknown') AS province,
       SUM(o.amount) AS province_amount
FROM orders AS o
LEFT JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.status = 'completed'
GROUP BY COALESCE(c.province, 'Unknown')
ORDER BY province_amount DESC, province;
