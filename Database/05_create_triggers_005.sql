-- =========================================================
-- File: 05_create_triggers_005.sql
-- Purpose: Create automatic inventory/warning and points logic
-- Student suffix: 005
-- =========================================================

USE online_store_005;

-- DROP TRIGGER IF EXISTS trg_complete_order_inventory_005;
-- DROP TRIGGER IF EXISTS trg_complete_order_points_005;

-- DELIMITER $$

-- -- ---------------------------------------------------------
-- -- Trigger 1:
-- -- When an order changes to Completed:
-- -- 1. Verify that the order has items.
-- -- 2. Verify that sufficient stock exists.
-- -- 3. Deduct purchased quantities.
-- -- 4. Create low-stock warning records.
-- -- ---------------------------------------------------------
-- CREATE TRIGGER trg_complete_order_inventory_005
-- AFTER UPDATE ON orders_005
-- FOR EACH ROW
-- BEGIN
--     IF NEW.order_status_005 = 'Completed'
--        AND OLD.order_status_005 <> 'Completed' THEN

--         IF NOT EXISTS (
--             SELECT 1
--             FROM order_items_005
--             WHERE order_id_005 = NEW.order_id_005
--         ) THEN
--             SIGNAL SQLSTATE '45000'
--                 SET MESSAGE_TEXT =
--                     'Cannot complete an order that has no order items.';
--         END IF;

--         IF EXISTS (
--             SELECT 1
--             FROM order_items_005 AS oi
--             JOIN inventory_005 AS i
--                 ON i.product_id_005 = oi.product_id_005
--             WHERE oi.order_id_005 = NEW.order_id_005
--               AND i.stock_quantity_005 < oi.quantity_005
--         ) THEN
--             SIGNAL SQLSTATE '45000'
--                 SET MESSAGE_TEXT =
--                     'Insufficient stock for one or more order items.';
--         END IF;

--         UPDATE inventory_005 AS i
--         JOIN order_items_005 AS oi
--             ON oi.product_id_005 = i.product_id_005
--         SET i.stock_quantity_005 =
--             i.stock_quantity_005 - oi.quantity_005
--         WHERE oi.order_id_005 = NEW.order_id_005;

--         INSERT INTO low_stock_warnings_005 (
--             product_id_005,
--             order_id_005,
--             current_stock_005,
--             reorder_threshold_005,
--             warning_message_005,
--             warning_status_005
--         )
--         SELECT
--             i.product_id_005,
--             NEW.order_id_005,
--             i.stock_quantity_005,
--             i.reorder_threshold_005,
--             CONCAT(
--                 'Low stock: product ',
--                 p.product_name_005,
--                 ' has only ',
--                 i.stock_quantity_005,
--                 ' unit(s) remaining.'
--             ),
--             'Open'
--         FROM inventory_005 AS i
--         JOIN products_005 AS p
--             ON p.product_id_005 = i.product_id_005
--         JOIN order_items_005 AS oi
--             ON oi.product_id_005 = i.product_id_005
--         WHERE oi.order_id_005 = NEW.order_id_005
--           AND i.stock_quantity_005 <= i.reorder_threshold_005
--           AND NOT EXISTS (
--               SELECT 1
--               FROM low_stock_warnings_005 AS w
--               WHERE w.product_id_005 = i.product_id_005
--                 AND w.order_id_005 = NEW.order_id_005
--           );
--     END IF;
-- END$$

-- -- ---------------------------------------------------------
-- -- Trigger 2:
-- -- When an order changes to Completed:
-- -- 1. Calculate points using FLOOR(total amount) * points rate.
-- -- 2. Insert one points record per order.
-- -- 3. Add points to the member's balance only once.
-- -- ---------------------------------------------------------
-- CREATE TRIGGER trg_complete_order_points_005
-- AFTER UPDATE ON orders_005
-- FOR EACH ROW
-- BEGIN
--     DECLARE v_is_member_005 BOOLEAN DEFAULT FALSE;
--     DECLARE v_points_rate_005 INT DEFAULT 1;
--     DECLARE v_points_earned_005 INT DEFAULT 0;

--     IF NEW.order_status_005 = 'Completed'
--        AND OLD.order_status_005 <> 'Completed' THEN

--         SELECT
--             is_member_005,
--             points_rate_005
--         INTO
--             v_is_member_005,
--             v_points_rate_005
--         FROM customers_005
--         WHERE customer_id_005 = NEW.customer_id_005;

--         IF v_is_member_005 = TRUE THEN
--             SET v_points_earned_005 =
--                 FLOOR(NEW.total_amount_005) * v_points_rate_005;

--             INSERT IGNORE INTO points_records_005 (
--                 customer_id_005,
--                 order_id_005,
--                 points_earned_005,
--                 points_rate_005,
--                 note_005
--             )
--             VALUES (
--                 NEW.customer_id_005,
--                 NEW.order_id_005,
--                 v_points_earned_005,
--                 v_points_rate_005,
--                 CONCAT(
--                     'Points from completed order ',
--                     NEW.order_number_005
--                 )
--             );

--             IF ROW_COUNT() = 1 THEN
--                 UPDATE customers_005
--                 SET total_points_005 =
--                     total_points_005 + v_points_earned_005
--                 WHERE customer_id_005 = NEW.customer_id_005;
--             END IF;
--         END IF;
--     END IF;
-- END$$

-- DELIMITER ;

SHOW TRIGGERS FROM online_store_005;D
