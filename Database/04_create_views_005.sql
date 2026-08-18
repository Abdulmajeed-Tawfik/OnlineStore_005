-- =========================================================
-- File: 04_create_views_005.sql
-- Purpose: Create the three required views
-- Student suffix: 005
-- =========================================================

USE online_store_005;

-- ---------------------------------------------------------
-- View 1: Cashier-facing available product information
-- Sensitive purchase prices and supplier details are hidden.
-- ---------------------------------------------------------
-- DROP VIEW IF EXISTS v_cashier_products_005;

-- CREATE VIEW v_cashier_products_005 AS
-- SELECT
--     p.product_id_005,
--     p.sku_005,
--     p.product_name_005,
--     c.category_name_005,
--     p.sale_price_005,
--     p.member_discount_percent_005,
--     ROUND(
--         p.sale_price_005
--         * (1 - p.member_discount_percent_005 / 100),
--         2
--     ) AS member_price_005,
--     i.stock_quantity_005
-- FROM products_005 AS p
-- JOIN categories_005 AS c
--     ON c.category_id_005 = p.category_id_005
-- JOIN inventory_005 AS i
--     ON i.product_id_005 = p.product_id_005
-- WHERE p.product_status_005 = 'Available'
--   AND i.stock_quantity_005 > 0;

-- -- ---------------------------------------------------------
-- -- View 2: Management-facing product sales statistics
-- -- Only completed orders are included.
-- -- ---------------------------------------------------------
-- DROP VIEW IF EXISTS v_product_sales_statistics_005;

-- CREATE VIEW v_product_sales_statistics_005 AS
-- SELECT
--     p.product_id_005,
--     p.sku_005,
--     p.product_name_005,
--     COUNT(DISTINCT o.order_id_005) AS completed_order_count_005,
--     SUM(oi.quantity_005) AS total_quantity_sold_005,
--     ROUND(SUM(oi.subtotal_005), 2) AS total_sales_amount_005
-- FROM products_005 AS p
-- JOIN order_items_005 AS oi
--     ON oi.product_id_005 = p.product_id_005
-- JOIN orders_005 AS o
--     ON o.order_id_005 = oi.order_id_005
-- WHERE o.order_status_005 = 'Completed'
-- GROUP BY
--     p.product_id_005,
--     p.sku_005,
--     p.product_name_005
-- ORDER BY total_sales_amount_005 DESC;

-- -- ---------------------------------------------------------
-- -- View 3: Member-facing discounted products
-- -- Only available, discounted, in-stock products are displayed.
-- -- ---------------------------------------------------------
-- DROP VIEW IF EXISTS v_member_discount_products_005;

-- CREATE VIEW v_member_discount_products_005 AS
-- SELECT
--     p.product_id_005,
--     p.sku_005,
--     p.product_name_005,
--     c.category_name_005,
--     p.sale_price_005 AS regular_price_005,
--     p.member_discount_percent_005,
--     ROUND(
--         p.sale_price_005
--         * (1 - p.member_discount_percent_005 / 100),
--         2
--     ) AS member_price_005,
--     i.stock_quantity_005
-- FROM products_005 AS p
-- JOIN categories_005 AS c
--     ON c.category_id_005 = p.category_id_005
-- JOIN inventory_005 AS i
--     ON i.product_id_005 = p.product_id_005
-- WHERE p.product_status_005 = 'Available'
--   AND p.member_discount_percent_005 > 0
--   AND i.stock_quantity_005 > 0;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';


SELECT * FROM v_cashier_products_005;

SELECT * FROM v_product_sales_statistics_005;

SELECT * FROM v_member_discount_products_005;