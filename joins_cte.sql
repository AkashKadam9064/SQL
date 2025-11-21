WITH total_sales AS (
	SELECT customer_id, SUM(COALESCE(quantity, 0) * 50) AS total
	FROM orders
	GROUP BY customer_id
)
SELECT *
FROM total_sales 
WHERE total > 100;

WITH total_sales AS (
	SELECT customer_id, 
		   SUM(COALESCE(quantity, 0) * 50) AS total_sales
	FROM orders
	GROUP BY customer_id
),
customer_category AS (
	SELECT customer_id, total_sales,
	CASE WHEN total_sales >= 200 THEN 'Premium' ELSE 'Regular' END AS category
	FROM total_sales
),
total_customers AS (
	SELECT category, COUNT(customer_category) AS total_no
	FROM customer_category
	GROUP BY category
)
SELECT category, total_no
FROM total_customers;

SELECT o.order_id, c.name, o.product_id, o.quantity
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;

SELECT o.order_id, c.name, o.product_id, o.quantity
FROM customers c
LEFT JOIN orders o
ON o.customer_id = c.customer_id;

CREATE TABLE customers_new (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO customers_new (customer_id, name) VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Carol'),
(4, 'Dave'),
(5, 'Eve');

CREATE TABLE orders_new (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    quantity INT
);

INSERT INTO orders_new (order_id, customer_id, product, quantity) VALUES
(101, 1, 'Laptop', 2),
(102, 1, 'Mouse', 1),
(103, 2, 'Keyboard', 1),
(104, 6, 'Monitor', 3);  

SELECT c.customer_id, c.name, o.order_id, o.product_id, o.quantity
FROM orders o
FULL OUTER JOIN customers c
ON c.customer_id = o.customer_id;

-- Calculate total quantity ordered per product_id and Show only products with total quantity > 5
SELECT product_id, SUM(quantity)
FROM orders
GROUP BY product_id
HAVING SUM(quantity) > 2;

-- Find total quantity per customer per product, Include subtotal per customer and Include grand total(ROLLUP, GROUPING SETS, CUBE)
SELECT customer_id, product_id, SUM(quantity) AS total
FROM orders
GROUP BY ROLLUP(customer_id, product_id);

SELECT customer_id, product_id, SUM(quantity) AS total
FROM orders
GROUP BY GROUPING SETS(customer_id, product_id);

SELECT customer_id, product_id, SUM(quantity) AS total
FROM orders
GROUP BY CUBE(customer_id, product_id);



















