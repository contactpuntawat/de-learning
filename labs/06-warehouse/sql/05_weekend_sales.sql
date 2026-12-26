-- Completed revenue: weekend vs weekday
SELECT d.is_weekend, SUM(f.amount) AS revenue
FROM dw.fact_orders AS f
JOIN dw.dim_date AS d ON f.date_key = d.date_key
WHERE f.status = 'completed'
GROUP BY d.is_weekend;
