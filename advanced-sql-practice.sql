


-- JOIN statement, WHERE clause
SELECT orders.id, order_date, total_amount, customers.first_name, customers.last_name
FROM orders 
INNER JOIN customers ON orders.customer_id = customers.id
WHERE total_amount > 150;

-- GROUP BY sum
SELECT order_date, SUM(total_amount)
FROM orders
GROUP BY order_date;

-- GROUP BY count
SELECT customer_id, COUNT(total_amount)
FROM orders
WHERE total_amount > 150
GROUP BY customer_id;

-- HAVING clause
SELECT order_date, SUM(total_amount)
FROM orders
GROUP BY order_date
HAVING SUM(total_amount) > 500;

-- SubQueries for dynamic filters

SELECT last_name
FROM (SELECT id, first_name, last_name FROM customers)
AS last;

SELECT id, order_date
FROM orders
WHERE id IN (SELECT id FROM orders WHERE total_amount <=150);
