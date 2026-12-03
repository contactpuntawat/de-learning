-- Daily Sales Table (completed) includes the following columns: 
-- 1.Date, 2.Daily Sales, 3.Running Total, 4.Previous Day Sales, 5.Day over Day Change, 6.Percentage Change(2 decimal)
-- 2 CTE

WITH daily AS (
     SELECT order_date, SUM(amount) AS daily_sales
     FROM 'data/orders.csv'
     WHERE status = 'completed'
     GROUP BY order_date),
with_prev AS (
     SELECT order_date,
     daily_sales,
     SUM(daily_sales) OVER (ORDER BY order_date) AS running_total,
     LAG(daily_sales) OVER (ORDER BY order_date) AS prev_day_sales
     FROM daily)
SELECT order_date,
       daily_sales,
       running_total,
       prev_day_sales,
       daily_sales - prev_day_sales AS day_over_day_change,
       ROUND((daily_sales - prev_day_sales) * 100.0 / NULLIF(prev_day_sales, 0), 2) AS pct_change
       FROM with_prev
       ORDER BY order_date;
