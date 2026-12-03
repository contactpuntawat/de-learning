-- Top 1 >> The top-selling product (by number of sales) in each category
-- 2 CTE
-- 1st CTE: product_counts = count order 'completed' per (category, product)
-- 2nd CTE: ranked = put ROW_NUMBER() in each category and sort order_count DESC(if it equal sorted by name)
WITH product_counts AS (
     SELECT category, product, COUNT(*) AS order_count
     FROM 'data/orders.csv'
     WHERE status = 'completed'
     GROUP BY category, product),
ranked AS (
     SELECT *, ROW_NUMBER() OVER (PARTITION BY category ORDER BY order_count DESC, product) AS rn
     FROM product_counts)
SELECT *
FROM ranked
WHERE rn = 1
ORDER BY category;
