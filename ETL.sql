ALTER TABLE orders
ADD FOREIGN KEY(customer_id)
REFERENCES customers(customer_id);
SELECT * FROM customers;

-- Replace NULL quantity with 0.
SELECT order_id, customer_id, product_id,
	   COALESCE(quantity, 0) AS quantity,
	   order_date
FROM orders;

-- Create a column total_price assuming price_per_product = 50.
SELECT order_id, customer_id, product_id,
	   COALESCE(quantity, 0) AS quantity, order_date,
	   COALESCE (quantity, 0) * 50 AS total_price
FROM orders;

-- Enrich orders with customer name.
SELECT o.order_id, c.name, o.product_id, COALESCE(o.quantity, 0) AS quantity, o.order_date
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id;

-- Compute total quantity per customer.
SELECT c.name, SUM(COALESCE(o.quantity, 0) * 50)
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.name;

-- Find customers with total quantity > 3.
SELECT c.name, SUM(COALESCE(o.quantity, 0)) AS total_sale
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.name
HAVING SUM(COALESCE(o.quantity, 0)) > 3;

-- Get latest order per customer per product.
WITH ranked_orders AS (
    SELECT o.*,
           ROW_NUMBER() OVER (
               PARTITION BY order_id, product_id
               ORDER BY order_date DESC
           ) AS rn
    FROM orders o
)
SELECT order_id, customer_id, product_id, COALESCE(quantity, 0), order_date
FROM ranked_orders
WHERE rn = 1;

-- Convert order_date string to DATE type (if it’s stored as text).
SELECT CAST(order_date AS DATE)
FROM orders;

--Staging, Partition by, Increamental load, Broadcast join/ Shuffle join--

CREATE TABLE orders_staging AS 
SELECT * FROM orders;

CREATE TABLE orders_final AS
SELECT customer_id,
       product_id,
       quantity,
       order_date
FROM orders_staging;

INSERT INTO orders_final (customer_id, product_id, quantity, order_date)
SELECT s.customer_id, s.product_id, s.quantity, s.order_date
FROM orders_staging s
WHERE s.order_date > COALESCE((SELECT MAX(order_date) FROM orders_final), '1900-01-01');

SELECT /*+ BROADCAST(c) */ 
        o.customer_id, c.name, o.product_id, o.quantity
FROM orders_final o
JOIN customers c
ON o.customer_id = c.customer_id;

CREATE TABLE orders_partitioned
PARTITION BY DATE(order_date) AS
SELECT * FROM orders_final;






















