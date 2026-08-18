-- =========================================================
-- File: 10_test_triggers_005.sql
-- Purpose: Safely test both triggers using a transaction
-- Student suffix: 005
-- The final ROLLBACK restores the original sample data.
-- =========================================================

USE online_store_005;

START TRANSACTION;

-- Create a temporary paid order that will reduce Office Chair
-- stock from 4 to 1. Its reorder threshold is 2, so the inventory
-- trigger should also create a low-stock warning.
INSERT INTO orders_005 (
    order_number_005,
    customer_id_005,
    cashier_user_id_005,
    order_channel_005,
    order_status_005,
    total_amount_005,
    shipping_address_005,
    notes_005
)
VALUES (
    'ORD-005-TRIGGER-TEST',
    4,
    2,
    'InStore',
    'Paid',
    540.00,
    NULL,
    'Temporary order for trigger testing'
);

SET @trigger_test_order_id_005 = LAST_INSERT_ID();

INSERT INTO order_items_005 (
    order_id_005,
    product_id_005,
    quantity_005,
    unit_price_005,
    discount_percent_005
)
VALUES (
    @trigger_test_order_id_005,
    8,
    3,
    180.00,
    0.00
);

INSERT INTO payments_005 (
    order_id_005,
    received_by_user_id_005,
    amount_005,
    payment_method_005,
    payment_status_005,
    transaction_reference_005
)
VALUES (
    @trigger_test_order_id_005,
    2,
    540.00,
    'Card',
    'Successful',
    'TXN-005-TRIGGER-TEST'
);

-- BEFORE COMPLETION: capture these results for your report.
SELECT
    'BEFORE' AS test_stage_005,
    p.product_name_005,
    i.stock_quantity_005,
    i.reorder_threshold_005
FROM inventory_005 AS i
JOIN products_005 AS p
    ON p.product_id_005 = i.product_id_005
WHERE i.product_id_005 = 8;

SELECT
    'BEFORE' AS test_stage_005,
    customer_id_005,
    full_name_005,
    total_points_005
FROM customers_005
WHERE customer_id_005 = 4;

-- This statement fires both triggers.
UPDATE orders_005
SET order_status_005 = 'Completed'
WHERE order_id_005 = @trigger_test_order_id_005;

-- AFTER COMPLETION: stock should be 1.
SELECT
    'AFTER' AS test_stage_005,
    p.product_name_005,
    i.stock_quantity_005,
    i.reorder_threshold_005
FROM inventory_005 AS i
JOIN products_005 AS p
    ON p.product_id_005 = i.product_id_005
WHERE i.product_id_005 = 8;

-- A new low-stock warning should exist.
SELECT
    warning_id_005,
    product_id_005,
    order_id_005,
    current_stock_005,
    reorder_threshold_005,
    warning_message_005,
    warning_status_005
FROM low_stock_warnings_005
WHERE order_id_005 = @trigger_test_order_id_005;

-- Customer 4 is a member with rate 1, so 540 points should be added.
SELECT
    points_record_id_005,
    customer_id_005,
    order_id_005,
    points_earned_005,
    points_rate_005,
    note_005
FROM points_records_005
WHERE order_id_005 = @trigger_test_order_id_005;

SELECT
    'AFTER' AS test_stage_005,
    customer_id_005,
    full_name_005,
    total_points_005
FROM customers_005
WHERE customer_id_005 = 4;

-- Return the database to its original state.
ROLLBACK;

-- Confirm that the temporary order disappeared after rollback.
SELECT *
FROM orders_005
WHERE order_number_005 = 'ORD-005-TRIGGER-TEST';
