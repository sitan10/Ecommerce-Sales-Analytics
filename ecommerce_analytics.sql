-- USE ecommerce_analytics;

-- SELECT * FROM orders_raw LIMIT 10;

-- SELECT * FROM payments_raw LIMIT 10;
-- USE ecommerce_analytics;

-- CREATE TABLE orders_clean AS
-- SELECT DISTINCT
--     id AS order_id,
--     customer_id,
--     order_date,
--     total_amount,
--     quantity,
--     discount_amount
-- FROM orders_raw
-- WHERE id IS NOT NULL
--   AND customer_id IS NOT NULL
--   AND order_date IS NOT NULL;

-- CREATE TABLE payments_clean AS
-- SELECT DISTINCT
--     id AS payment_id,
--     order_id,
--     payment_method,
--     payment_date,
--     transaction_fee
-- FROM payments_raw
-- WHERE id IS NOT NULL
--   AND order_id IS NOT NULL;
-- USE ecommerce_analytics;

-- -- 1. Total orders
-- SELECT COUNT(*) AS total_orders
-- FROM orders_clean;

-- -- 2. Total revenue
-- SELECT ROUND(SUM(total_amount), 2) AS total_revenue
-- FROM orders_clean;

-- -- 3. Average order value
-- SELECT ROUND(AVG(total_amount), 2) AS average_order_value
-- FROM orders_clean;

-- -- 4. Total customers
-- SELECT COUNT(DISTINCT customer_id) AS total_customers
-- FROM orders_clean;

-- -- 5. Total products purchased (quantity)
-- SELECT SUM(quantity) AS total_quantity_sold
-- FROM orders_clean;

-- -- 6. Total discounts
-- SELECT ROUND(SUM(discount_amount), 2) AS total_discounts
-- FROM orders_clean;
-- SELECT
--     YEAR(order_date) AS order_year,
--     MONTH(order_date) AS order_month,
--     COUNT(*) AS total_orders,
--     ROUND(SUM(total_amount), 2) AS monthly_revenue
-- FROM orders_clean
-- GROUP BY YEAR(order_date), MONTH(order_date)
-- ORDER BY order_year, order_month;
-- SELECT
--     payment_method,
--     COUNT(*) AS total_transactions,
--     ROUND(SUM(transaction_fee), 2) AS total_transaction_fees,
--     ROUND(AVG(transaction_fee), 2) AS avg_transaction_fee
-- FROM payments_clean
-- GROUP BY payment_method
-- ORDER BY total_transactions DESC;
-- SELECT
--     c.city,
--     COUNT(o.order_id) AS total_orders,
--     ROUND(SUM(o.total_amount), 2) AS total_revenue,
--     ROUND(AVG(o.total_amount), 2) AS avg_order_value
-- FROM customers c
-- JOIN orders_clean o
--     ON c.customer_id = o.customer_id
-- GROUP BY c.city
-- ORDER BY total_revenue DESC;
-- SELECT
--     (SELECT COUNT(*) FROM orders_clean) AS total_orders,
--     (SELECT ROUND(SUM(total_amount), 2) FROM orders_clean) AS total_revenue,
--     (SELECT ROUND(AVG(total_amount), 2) FROM orders_clean) AS avg_order_value,
--     (SELECT COUNT(DISTINCT customer_id) FROM orders_clean) AS total_customers,
--     (SELECT SUM(quantity) FROM orders_clean) AS total_quantity_sold,
--     (SELECT ROUND(SUM(discount_amount), 2) FROM orders_clean) AS total_discount;
-- SELECT
--     YEAR(order_date) AS order_year,
--     MONTH(order_date) AS order_month,
--     COUNT(*) AS total_orders,
--     ROUND(SUM(total_amount), 2) AS monthly_revenue
-- FROM orders_clean
-- GROUP BY YEAR(order_date), MONTH(order_date)
-- ORDER BY order_year, order_month;
-- SELECT
--     customer_id,
--     COUNT(*) AS total_orders,
--     ROUND(SUM(total_amount), 2) AS total_revenue,
--     ROUND(AVG(total_amount), 2) AS avg_order_value
-- FROM orders_clean
-- GROUP BY customer_id
-- ORDER BY total_revenue DESC
-- LIMIT 10;
-- SELECT
--     order_id,
--     customer_id,
--     order_date,
--     total_amount,
--     quantity,
--     discount_amount
-- FROM orders_clean
-- ORDER BY total_amount DESC
-- LIMIT 20;
-- SELECT
--     CASE
--         WHEN discount_amount = 0 THEN 'No Discount'
--         WHEN discount_amount <= 50 THEN 'Low Discount'
--         WHEN discount_amount <= 150 THEN 'Medium Discount'
--         ELSE 'High Discount'
--     END AS discount_category,
--     COUNT(*) AS total_orders,
--     ROUND(SUM(discount_amount), 2) AS total_discount,
--     ROUND(AVG(total_amount), 2) AS avg_order_value
-- FROM orders_clean
-- GROUP BY discount_category
-- ORDER BY total_discount DESC;
-- SELECT
--     CASE
--         WHEN order_count = 1 THEN 'One-Time Customer'
--         WHEN order_count BETWEEN 2 AND 5 THEN 'Repeat Customer'
--         ELSE 'Loyal Customer'
--     END AS customer_segment,
--     COUNT(*) AS total_customers,
--     SUM(order_count) AS total_orders,
--     ROUND(AVG(customer_revenue), 2) AS avg_customer_revenue
-- FROM (
--     SELECT
--         customer_id,
--         COUNT(*) AS order_count,
--         SUM(total_amount) AS customer_revenue
--     FROM orders_clean
--     GROUP BY customer_id
-- ) AS customer_summary
-- GROUP BY customer_segment
-- ORDER BY total_customers DESC;
-- SELECT
--     c.city,
--     COUNT(o.order_id) AS total_orders,
--     COUNT(DISTINCT o.customer_id) AS total_customers,
--     ROUND(SUM(o.total_amount), 2) AS total_revenue,
--     ROUND(AVG(o.total_amount), 2) AS avg_order_value
-- FROM customers c
-- JOIN orders_clean o
--     ON c.customer_id = o.customer_id
-- GROUP BY c.city
-- ORDER BY total_revenue DESC;
-- SELECT
--     payment_method,
--     COUNT(*) AS total_transactions,
--     ROUND(SUM(transaction_fee), 2) AS total_transaction_fees,
--     ROUND(AVG(transaction_fee), 2) AS avg_transaction_fee
-- FROM payments_clean
-- GROUP BY payment_method
-- ORDER BY total_transactions DESC;
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total_amount), 2) AS total_revenue
FROM customers c
JOIN orders_clean o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 10;