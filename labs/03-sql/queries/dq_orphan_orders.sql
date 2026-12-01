-- find order that not appear(cannot find it)
SELECT o.order_id, o.customer_id
FROM 'data/orders.csv' AS o
LEFT JOIN 'data/customers.csv' AS c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
