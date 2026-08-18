-- =========================================================
-- File: 06_create_indexes_005.sql
-- Purpose: Create explicit performance indexes
-- Student suffix: 005
-- =========================================================

-- USE online_store_005;

-- CREATE INDEX idx_products_status_name_005
--     ON products_005 (
--         product_status_005,
--         product_name_005
--     );

-- CREATE INDEX idx_orders_status_date_005
--     ON orders_005 (
--         order_status_005,
--         order_date_005
--     );

-- CREATE INDEX idx_orders_customer_date_005
--     ON orders_005 (
--         customer_id_005,
--         order_date_005
--     );

-- CREATE INDEX idx_inventory_stock_threshold_005
--     ON inventory_005 (
--         stock_quantity_005,
--         reorder_threshold_005
--     );

-- CREATE INDEX idx_payments_status_date_005
--     ON payments_005 (
--         payment_status_005,
--         payment_date_005
--     );

-- CREATE INDEX idx_warnings_status_date_005
--     ON low_stock_warnings_005 (
--         warning_status_005,
--         created_at_005
--     );



SELECT
    table_name,
    index_name,
    column_name
FROM information_schema.statistics
WHERE table_schema = 'online_store_005'
  AND index_name LIKE '%_005'
ORDER BY table_name, index_name, seq_in_index;