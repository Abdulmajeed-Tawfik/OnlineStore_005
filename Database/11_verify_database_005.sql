-- =========================================================
-- File: 11_verify_database_005.sql
-- Purpose: Verify tables, views, triggers, indexes, constraints
-- Student suffix: 005
-- =========================================================

USE online_store_005;

-- 1. Show all base tables and views.
SHOW FULL TABLES
WHERE Table_type IN ('BASE TABLE', 'VIEW');

-- 2. Count base tables and views.
SELECT
    table_type,
    COUNT(*) AS object_count_005
FROM information_schema.tables
WHERE table_schema = 'online_store_005'
GROUP BY table_type;

-- 3. Show every trigger.
SHOW TRIGGERS FROM online_store_005;

-- 4. Show all explicitly created indexes.
SELECT
    table_name,
    index_name,
    GROUP_CONCAT(
        column_name
        ORDER BY seq_in_index
        SEPARATOR ', '
    ) AS indexed_columns_005,
    non_unique
FROM information_schema.statistics
WHERE table_schema = 'online_store_005'
  AND index_name LIKE '%_005'
GROUP BY
    table_name,
    index_name,
    non_unique
ORDER BY
    table_name,
    index_name;

-- 5. Show all primary, unique, foreign-key, and check constraints.
SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'online_store_005'
ORDER BY
    table_name,
    constraint_type,
    constraint_name;

-- 6. Show foreign-key relationships.
SELECT
    table_name,
    column_name,
    constraint_name,
    referenced_table_name,
    referenced_column_name
FROM information_schema.key_column_usage
WHERE table_schema = 'online_store_005'
  AND referenced_table_name IS NOT NULL
ORDER BY
    table_name,
    constraint_name;

-- 7. Verify the three views.
SELECT * FROM v_cashier_products_005;
SELECT * FROM v_product_sales_statistics_005;
SELECT * FROM v_member_discount_products_005;

-- 8. Display record counts for the main tables.
SELECT 'users_005' AS table_name_005, COUNT(*) AS row_count_005
FROM users_005
UNION ALL
SELECT 'customers_005', COUNT(*) FROM customers_005
UNION ALL
SELECT 'suppliers_005', COUNT(*) FROM suppliers_005
UNION ALL
SELECT 'categories_005', COUNT(*) FROM categories_005
UNION ALL
SELECT 'products_005', COUNT(*) FROM products_005
UNION ALL
SELECT 'inventory_005', COUNT(*) FROM inventory_005
UNION ALL
SELECT 'orders_005', COUNT(*) FROM orders_005
UNION ALL
SELECT 'order_items_005', COUNT(*) FROM order_items_005
UNION ALL
SELECT 'payments_005', COUNT(*) FROM payments_005
UNION ALL
SELECT 'points_records_005', COUNT(*) FROM points_records_005
UNION ALL
SELECT 'low_stock_warnings_005', COUNT(*) FROM low_stock_warnings_005;
