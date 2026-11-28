-- daily sale: SUM(amount) 
-- GROUP BY order_date
-- only completed: status = 'completed'
-- sorted by date: ORDER BY order_date ASC
SELECT order_date, SUM(amount) as daily_sales
FROM 'data/orders.csv'
WHERE status = 'completed'
GROUP BY order_date
ORDER BY order_date ASC;
