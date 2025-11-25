-- =================================================
-- Retail SQL Portfolio Project
-- Author: Brendon Chisakuwana
-- Description: Simple retail dataset analysis using SQL
-- =================================================

-- STEP 1: Create Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- STEP 2: Insert Sample Data
INSERT INTO customers VALUES
(1, 'Alice Johnson', 'Poland'),
(2, 'Brendon Chisakuwana', 'Poland'),
(3, 'Ravi Patel', 'Netherlands'),
(4, 'Maria Gomez', 'Germany');

INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 1200),
(2, 'Mouse', 'Electronics', 25),
(3, 'Headphones', 'Electronics', 75),
(4, 'Office Chair', 'Furniture', 300);

INSERT INTO orders VALUES
(1001, 1, '2024-01-12'),
(1002, 2, '2024-01-14'),
(1003, 3, '2024-01-15'),
(1004, 1, '2024-01-16');

INSERT INTO order_items VALUES
(1, 1001, 1, 1),
(2, 1001, 2, 2),
(3, 1002, 4, 1),
(4, 1003, 3, 1),
(5, 1004, 2, 3);

-- =================================================
-- QUERY 1: Total revenue for the entire dataset
-- =================================================
SELECT SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;

-- =================================================
-- QUERY 2: Total revenue per customer
-- =================================================
SELECT c.customer_name,
       SUM(oi.quantity * p.price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_revenue DESC;

-- =================================================
-- QUERY 3: Most popular product by quantity sold
-- =================================================
SELECT p.product_name,
       SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;

-- =================================================
-- QUERY 4: Total revenue per product
-- =================================================
SELECT p.product_name,
       SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- =================================================
-- QUERY 5: Total number of orders per customer
-- =================================================
SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_orders DESC;

-- =================================================
-- QUERY 6: Average order value per customer
-- =================================================
SELECT c.customer_name,
       AVG(oi.quantity * p.price) AS average_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY average_order_value DESC;

-- =================================================
-- QUERY 7: Total revenue per country
-- =================================================
SELECT c.country,
       SUM(oi.quantity * p.price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.country
ORDER BY total_revenue DESC;

-- =================================================
-- QUERY 8: Top-selling category by revenue
-- =================================================
SELECT p.category,
       SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 1;

-- =================================================
-- QUERY 9: Total quantity sold per category
-- =================================================
SELECT p.category,
       SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_quantity_sold DESC;

-- =================================================
-- QUERY 10: Customer with the highest single order
-- =================================================
SELECT c.customer_name,
       o.order_id,
       SUM(oi.quantity * p.price) AS order_total
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name, o.order_id
ORDER BY order_total DESC
LIMIT 1;
