-- =========================================================
-- File: 08_single_table_queries_005.sql
-- Purpose: At least 10 required single-table queries
-- Student suffix: 005
-- =========================================================

USE online_store_005;

-- Query 1: Display all products
SELECT *
FROM products_005;

-- Query 2: Display only available products
SELECT
    product_id_005,
    sku_005,
    product_name_005,
    sale_price_005
FROM products_005
WHERE product_status_005 = 'Available'
ORDER BY product_name_005;

-- Query 3: Find products priced between 20 and 100
SELECT
    product_id_005,
    product_name_005,
    sale_price_005
FROM products_005
WHERE sale_price_005 BETWEEN 20 AND 100
ORDER BY sale_price_005;

-- Query 4: Display products with a member discount
SELECT
    product_id_005,
    product_name_005,
    sale_price_005,
    member_discount_percent_005
FROM products_005
WHERE member_discount_percent_005 > 0
ORDER BY member_discount_percent_005 DESC;

-- Query 5: Display members ordered by total points
SELECT
    customer_id_005,
    full_name_005,
    total_points_005,
    points_rate_005
FROM customers_005
WHERE is_member_005 = TRUE
ORDER BY total_points_005 DESC;

-- Query 6: Display completed orders
SELECT
    order_id_005,
    order_number_005,
    customer_id_005,
    order_date_005,
    total_amount_005
FROM orders_005
WHERE order_status_005 = 'Completed'
ORDER BY order_date_005 DESC;

-- Query 7: Display orders within a date range
SELECT
    order_number_005,
    order_date_005,
    order_status_005,
    total_amount_005
FROM orders_005
WHERE order_date_005 >= '2026-06-25'
  AND order_date_005 < '2026-07-03'
ORDER BY order_date_005;

-- Query 8: Display successful payments
SELECT
    payment_id_005,
    order_id_005,
    payment_method_005,
    amount_005,
    payment_date_005
FROM payments_005
WHERE payment_status_005 = 'Successful'
ORDER BY payment_date_005 DESC;

-- Query 9: Display inventory at or below the reorder threshold
SELECT
    inventory_id_005,
    product_id_005,
    stock_quantity_005,
    reorder_threshold_005
FROM inventory_005
WHERE stock_quantity_005 <= reorder_threshold_005
ORDER BY stock_quantity_005;

-- Query 10: Display all open low-stock warnings
SELECT
    warning_id_005,
    product_id_005,
    current_stock_005,
    reorder_threshold_005,
    warning_message_005,
    created_at_005
FROM low_stock_warnings_005
WHERE warning_status_005 = 'Open'
ORDER BY created_at_005 DESC;

-- Query 11: Display active suppliers
SELECT
    supplier_id_005,
    supplier_name_005,
    contact_name_005,
    phone_005
FROM suppliers_005
WHERE supplier_status_005 = 'Active'
ORDER BY supplier_name_005;
