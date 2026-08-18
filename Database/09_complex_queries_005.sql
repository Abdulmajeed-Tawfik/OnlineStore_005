-- =========================================================
-- File: 09_complex_queries_005.sql
-- Purpose: At least 5 required multi-table queries
-- Student suffix: 005
-- =========================================================

USE online_store_005;

-- ---------------------------------------------------------
-- Query 1: Customer order history
-- Uses JOIN between customers and orders.
-- ---------------------------------------------------------
SELECT
    c.customer_id_005,
    c.full_name_005,
    o.order_number_005,
    o.order_date_005,
    o.order_status_005,
    o.total_amount_005
FROM customers_005 AS c
JOIN orders_005 AS o
    ON o.customer_id_005 = c.customer_id_005
ORDER BY
    c.full_name_005,
    o.order_date_005 DESC;

-- ---------------------------------------------------------
-- Query 2: Detailed order contents
-- Uses four tables.
-- ---------------------------------------------------------
SELECT
    o.order_number_005,
    c.full_name_005 AS customer_name_005,
    p.product_name_005,
    oi.quantity_005,
    oi.unit_price_005,
    oi.discount_percent_005,
    oi.subtotal_005
FROM orders_005 AS o
JOIN customers_005 AS c
    ON c.customer_id_005 = o.customer_id_005
JOIN order_items_005 AS oi
    ON oi.order_id_005 = o.order_id_005
JOIN products_005 AS p
    ON p.product_id_005 = oi.product_id_005
ORDER BY
    o.order_number_005,
    p.product_name_005;

-- ---------------------------------------------------------
-- Query 3: Product sales statistics from completed orders
-- Uses JOIN, SUM, COUNT, GROUP BY, and HAVING.
-- ---------------------------------------------------------
SELECT
    p.product_id_005,
    p.product_name_005,
    SUM(oi.quantity_005) AS total_quantity_sold_005,
    COUNT(DISTINCT o.order_id_005) AS completed_orders_005,
    ROUND(SUM(oi.subtotal_005), 2) AS total_sales_005
FROM products_005 AS p
JOIN order_items_005 AS oi
    ON oi.product_id_005 = p.product_id_005
JOIN orders_005 AS o
    ON o.order_id_005 = oi.order_id_005
WHERE o.order_status_005 = 'Completed'
GROUP BY
    p.product_id_005,
    p.product_name_005
HAVING SUM(oi.quantity_005) >= 1
ORDER BY total_sales_005 DESC;

-- ---------------------------------------------------------
-- Query 4: Total completed-order spending by customer
-- LEFT JOIN keeps customers who have not completed an order.
-- ---------------------------------------------------------
SELECT
    c.customer_id_005,
    c.full_name_005,
    COUNT(o.order_id_005) AS completed_order_count_005,
    COALESCE(SUM(o.total_amount_005), 0.00)
        AS total_completed_spending_005
FROM customers_005 AS c
LEFT JOIN orders_005 AS o
    ON o.customer_id_005 = c.customer_id_005
   AND o.order_status_005 = 'Completed'
GROUP BY
    c.customer_id_005,
    c.full_name_005
ORDER BY total_completed_spending_005 DESC;

-- ---------------------------------------------------------
-- Query 5: Products that have never appeared in any order
-- Uses a correlated NOT EXISTS subquery.
-- ---------------------------------------------------------
SELECT
    p.product_id_005,
    p.sku_005,
    p.product_name_005
FROM products_005 AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items_005 AS oi
    WHERE oi.product_id_005 = p.product_id_005
)
ORDER BY p.product_name_005;

-- ---------------------------------------------------------
-- Query 6: Payment summary by payment method
-- ---------------------------------------------------------
SELECT
    payment_method_005,
    COUNT(*) AS payment_count_005,
    ROUND(SUM(amount_005), 2) AS total_received_005
FROM payments_005
WHERE payment_status_005 = 'Successful'
GROUP BY payment_method_005
ORDER BY total_received_005 DESC;

-- ---------------------------------------------------------
-- Query 7: Preferred suppliers and the products they supply
-- ---------------------------------------------------------
SELECT
    s.supplier_name_005,
    p.product_name_005,
    ps.supply_price_005,
    ps.lead_time_days_005
FROM product_suppliers_005 AS ps
JOIN suppliers_005 AS s
    ON s.supplier_id_005 = ps.supplier_id_005
JOIN products_005 AS p
    ON p.product_id_005 = ps.product_id_005
WHERE ps.is_preferred_005 = TRUE
ORDER BY
    s.supplier_name_005,
    p.product_name_005;
