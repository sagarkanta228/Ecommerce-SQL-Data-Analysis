-- ============================================================
-- E-COMMERCE SALES DATA ANALYSIS USING MYSQL
-- Internship Task 3: SQL for Data Analysis
-- Dataset: Small, generated sample dataset (not a third-party CSV)
-- MySQL version tested in browser playground: 8.4.13
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce_sales_db;
USE ecommerce_sales_db;

-- ------------------------------------------------------------
-- 1. RESET TABLES (safe to rerun in a normal MySQL database)
-- ------------------------------------------------------------
DROP VIEW IF EXISTS customer_order_analysis;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- 2. CREATE TABLES
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    order_status VARCHAR(30),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_method VARCHAR(30),
    amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- ------------------------------------------------------------
-- 3. INSERT SAMPLE DATA
-- ------------------------------------------------------------
INSERT INTO customers (customer_id, customer_name, city, email) VALUES
(1, 'Rahul Sharma', 'Bhubaneswar', 'rahul@gmail.com'),
(2, 'Priya Patel', 'Mumbai', 'priya@gmail.com'),
(3, 'Amit Kumar', 'Delhi', 'amit@gmail.com'),
(4, 'Sneha Das', 'Kolkata', 'sneha@gmail.com'),
(5, 'Rohit Verma', 'Bangalore', 'rohit@gmail.com'),
(6, 'Ananya Singh', 'Hyderabad', 'ananya@gmail.com'),
(7, 'Vikash Gupta', 'Pune', 'vikash@gmail.com'),
(8, 'Neha Reddy', 'Chennai', 'neha@gmail.com'),
(9, 'Arjun Mishra', 'Cuttack', 'arjun@gmail.com'),
(10, 'Pooja Nair', 'Kochi', 'pooja@gmail.com');

INSERT INTO products (product_id, product_name, category, price) VALUES
(1, 'Wireless Headphones', 'Electronics', 1999.00),
(2, 'Wireless Mouse', 'Electronics', 799.00),
(3, 'Mechanical Keyboard', 'Electronics', 1499.00),
(4, 'LED Monitor', 'Electronics', 8999.00),
(5, 'Office Chair', 'Furniture', 5499.00),
(6, 'Water Bottle', 'Accessories', 499.00),
(7, 'Laptop Backpack', 'Accessories', 1299.00),
(8, 'Smart Watch', 'Electronics', 2999.00),
(9, 'USB Cable', 'Accessories', 199.00),
(10, 'Desk Lamp', 'Furniture', 899.00);

INSERT INTO orders (order_id, customer_id, order_date, order_status) VALUES
(101, 1, '2026-01-05', 'Delivered'),
(102, 2, '2026-01-07', 'Delivered'),
(103, 3, '2026-01-10', 'Shipped'),
(104, 4, '2026-01-12', 'Delivered'),
(105, 5, '2026-01-15', 'Delivered'),
(106, 6, '2026-01-18', 'Processing'),
(107, 7, '2026-01-20', 'Delivered'),
(108, 8, '2026-01-22', 'Shipped'),
(109, 9, '2026-01-25', 'Delivered'),
(110, 10, '2026-01-27', 'Delivered'),
(111, 1, '2026-02-02', 'Delivered'),
(112, 2, '2026-02-05', 'Shipped'),
(113, 3, '2026-02-08', 'Delivered'),
(114, 4, '2026-02-12', 'Processing'),
(115, 5, '2026-02-15', 'Delivered');

INSERT INTO order_items (item_id, order_id, product_id, quantity) VALUES
(1, 101, 1, 1),
(2, 101, 9, 2),
(3, 102, 4, 1),
(4, 102, 6, 1),
(5, 103, 2, 2),
(6, 104, 5, 1),
(7, 105, 8, 1),
(8, 105, 9, 1),
(9, 106, 3, 1),
(10, 107, 7, 2),
(11, 108, 10, 2),
(12, 109, 1, 1),
(13, 109, 2, 1),
(14, 110, 6, 3),
(15, 111, 4, 1),
(16, 112, 5, 1),
(17, 112, 6, 2),
(18, 113, 8, 2),
(19, 114, 9, 3),
(20, 115, 3, 1),
(21, 115, 10, 1);

INSERT INTO payments (payment_id, order_id, payment_method, amount) VALUES
(1, 101, 'UPI', 2397.00),
(2, 102, 'Credit Card', 9498.00),
(3, 103, 'UPI', 1598.00),
(4, 104, 'Debit Card', 5499.00),
(5, 105, 'UPI', 3198.00),
(6, 106, 'Net Banking', 1499.00),
(7, 107, 'Credit Card', 2598.00),
(8, 108, 'UPI', 1798.00),
(9, 109, 'Debit Card', 2798.00),
(10, 110, 'UPI', 1497.00),
(11, 111, 'Credit Card', 8999.00),
(12, 112, 'UPI', 6497.00),
(13, 113, 'Net Banking', 5998.00),
(14, 114, 'UPI', 597.00),
(15, 115, 'Debit Card', 2398.00);

-- ------------------------------------------------------------
-- 4. BASIC DATA EXPLORATION
-- ------------------------------------------------------------
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_order_items FROM order_items;
SELECT COUNT(*) AS total_payments FROM payments;

-- ------------------------------------------------------------
-- 5. SQL ANALYSIS QUERIES
-- ------------------------------------------------------------

-- Q1. Display each order with customer details (INNER JOIN).
SELECT
    o.order_id, c.customer_name, c.city, o.order_date, o.order_status
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
ORDER BY o.order_date;

-- Q2. Product sales and revenue.
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * p.price) AS total_revenue
FROM products AS p
INNER JOIN order_items AS oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC;

-- Q3. Revenue by customer city.
SELECT
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * p.price) AS total_revenue
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi ON o.order_id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.product_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- Q4. Order status summary.
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Q5. Payment method summary.
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_payment
FROM payments
GROUP BY payment_method
ORDER BY total_payment DESC;

-- Q6. Filter delivered orders (WHERE).
SELECT *
FROM orders
WHERE order_status = 'Delivered';

-- Q7. Categories with revenue above 5,000 (HAVING).
SELECT
    p.category,
    SUM(oi.quantity * p.price) AS category_revenue
FROM products AS p
INNER JOIN order_items AS oi ON p.product_id = oi.product_id
GROUP BY p.category
HAVING SUM(oi.quantity * p.price) > 5000
ORDER BY category_revenue DESC;

-- Q8. All customers, including customers without orders (LEFT JOIN).
SELECT
    c.customer_name, c.city, o.order_id, o.order_status
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- Q9. All products, including products without sales (RIGHT JOIN).
SELECT
    p.product_name, p.category, oi.order_id, oi.quantity
FROM order_items AS oi
RIGHT JOIN products AS p ON oi.product_id = p.product_id
ORDER BY p.product_id;

-- Q10. Products priced above the average product price (subquery).
SELECT product_name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- Q11. Average revenue per customer who placed an order.
SELECT
    COUNT(DISTINCT o.customer_id) AS total_customers,
    SUM(p.amount) AS total_revenue,
    ROUND(SUM(p.amount) / COUNT(DISTINCT o.customer_id), 2)
        AS average_revenue_per_customer
FROM orders AS o
INNER JOIN payments AS p ON o.order_id = p.order_id;

-- ------------------------------------------------------------
-- 6. CREATE AND USE A VIEW
-- ------------------------------------------------------------
CREATE VIEW customer_order_analysis AS
SELECT
    o.order_id,
    c.customer_name,
    c.city,
    o.order_date,
    o.order_status,
    p.amount,
    p.payment_method
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN payments AS p ON o.order_id = p.order_id;

SELECT * FROM customer_order_analysis;

-- ------------------------------------------------------------
-- 7. INDEXES AND QUERY PLAN
-- ------------------------------------------------------------
CREATE INDEX idx_customer_city ON customers(city);
CREATE INDEX idx_order_date ON orders(order_date);

SHOW INDEX FROM customers;
SHOW INDEX FROM orders;

EXPLAIN
SELECT *
FROM orders
WHERE order_date = '2026-01-05';

-- ------------------------------------------------------------
-- 8. FINAL VERIFICATION
-- ------------------------------------------------------------
SHOW FULL TABLES;

SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_order_items FROM order_items;
SELECT COUNT(*) AS total_payments FROM payments;
