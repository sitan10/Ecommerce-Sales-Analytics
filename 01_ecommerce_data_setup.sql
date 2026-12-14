-- CREATE DATABASE ecommerce_analytics;

-- USE ecommerce_analytics;
-- USE ecommerce_analytics;

-- CREATE TABLE categories (
--     category_id INT PRIMARY KEY,
--     category_name VARCHAR(100)
-- );

-- CREATE TABLE customers (
--     customer_id INT PRIMARY KEY,
--     customer_name VARCHAR(150),
--     email VARCHAR(150),
--     city VARCHAR(100),
--     signup_date DATE
-- );

-- CREATE TABLE products (
--     product_id INT PRIMARY KEY,
--     product_name VARCHAR(150),
--     category_id INT,
--     price DECIMAL(10,2)
-- );

-- CREATE TABLE orders (
--     order_id INT PRIMARY KEY,
--     customer_id INT,
--     order_date DATE,
--     order_status VARCHAR(50)
-- );

-- CREATE TABLE payments (
--     payment_id INT PRIMARY KEY,
--     order_id INT,
--     payment_method VARCHAR(50),
--     payment_amount DECIMAL(10,2),
--     payment_date DATE
-- );
-- USE ecommerce_analytics;

-- SELECT COUNT(*) AS total_customers
-- FROM customers;
-- ALTER TABLE categories
-- ADD COLUMN category_description TEXT,
-- ADD COLUMN average_price DECIMAL(10,2);
-- SELECT * FROM categories;
-- ALTER TABLE products
-- ADD COLUMN stock_quantity INT,
-- ADD COLUMN rating DECIMAL(3,2);
-- ALTER TABLE products
-- MODIFY COLUMN rating DECIMAL(3,2) NULL DEFAULT NULL;
-- USE ecommerce_analytics;

-- SELECT COUNT(*) AS total_products
-- FROM products;

-- SELECT *
-- FROM products
-- LIMIT 10;
-- SELECT COUNT(*) AS total_products
-- FROM products;
-- SELECT
--     MIN(product_id) AS first_id,
--     MAX(product_id) AS last_id,
--     COUNT(DISTINCT product_id) AS unique_ids,
--     COUNT(*) AS total_rows
-- FROM products;
-- SELECT product_id
-- FROM products
-- ORDER BY product_id;
-- SELECT
--     c.category_name,
--     COUNT(p.product_id) AS total_products
-- FROM products p
-- JOIN categories c
--     ON p.category_id = c.category_id
-- GROUP BY c.category_name
-- ORDER BY total_products DESC;
-- USE ecommerce_analytics;

-- SELECT COUNT(*) AS total_customers FROM customers;
-- SELECT COUNT(*) AS total_orders FROM orders;
-- SELECT COUNT(*) AS total_payments FROM payments;
-- USE ecommerce_analytics;

-- SELECT COUNT(*) AS total_customers FROM customers;

-- SELECT COUNT(*) AS total_orders FROM orders;

-- SELECT COUNT(*) AS total_payments FROM payments;
-- DESCRIBE orders;
-- DESCRIBE payments;
-- USE ecommerce_analytics;

-- SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
-- UNION ALL
-- SELECT 'products', COUNT(*) FROM products
-- UNION ALL
-- SELECT 'categories', COUNT(*) FROM categories
-- UNION ALL
-- SELECT 'orders', COUNT(*) FROM orders
-- UNION ALL
-- SELECT 'payments', COUNT(*) FROM payments;
-- SELECT COUNT(*) AS total_orders
-- FROM orders_raw;
-- USE ecommerce_analytics;

-- SHOW TABLES;
-- USE ecommerce_analytics;

-- SHOW TABLES;
-- SELECT 'orders_raw' AS dataset, COUNT(*) AS total_records FROM orders_raw
-- UNION ALL
-- SELECT 'payments_raw', COUNT(*) FROM payments_raw;
-- USE ecommerce_analytics;

-- SELECT 'categories' AS table_name, COUNT(*) AS total_records FROM categories
-- UNION ALL
-- SELECT 'customers', COUNT(*) FROM customers
-- UNION ALL
-- SELECT 'products', COUNT(*) FROM products
-- UNION ALL
-- SELECT 'orders', COUNT(*) FROM orders
-- UNION ALL
-- SELECT 'payments', COUNT(*) FROM payments
-- UNION ALL
-- SELECT 'orders_raw', COUNT(*) FROM orders_raw
-- UNION ALL
-- SELECT 'payments_raw', COUNT(*) FROM payments_raw;
-- DESCRIBE orders_raw;
-- DESCRIBE orders;
-- DESCRIBE payments_raw;
-- DESCRIBE payments;
-- DESCRIBE orders_raw;
DESCRIBE customers;
DESCRIBE categories;
DESCRIBE products;