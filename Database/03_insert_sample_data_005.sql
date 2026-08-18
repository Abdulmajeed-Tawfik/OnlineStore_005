-- =========================================================
-- File: 03_insert_sample_data_005.sql
-- Purpose: Insert realistic test data
-- Student suffix: 005
-- =========================================================

USE online_store_005;

-- ---------------------------------------------------------
-- Users for the future GUI
-- Demo passwords are hashed with SHA-256.
-- Manager password: Manager@005
-- Cashier password: Cashier@005
-- Inventory password: Inventory@005
-- ---------------------------------------------------------
INSERT INTO users_005 (
    username_005,
    password_hash_005,
    full_name_005,
    role_005
)
VALUES
('manager005', SHA2('Manager@005', 256), 'Maya Thompson', 'Manager'),
('cashier005', SHA2('Cashier@005', 256), 'Daniel Kim', 'Cashier'),
('inventory005', SHA2('Inventory@005', 256), 'Nora Patel', 'InventoryClerk');

-- ---------------------------------------------------------
-- Customers
-- Existing total points correspond to the completed sample orders.
-- ---------------------------------------------------------
INSERT INTO customers_005 (
    full_name_005,
    email_005,
    phone_005,
    address_005,
    is_member_005,
    points_rate_005,
    total_points_005
)
VALUES
('Alice Johnson', 'alice.johnson@example.com', '555-0101', '12 Oak Street', TRUE, 1, 107),
('Michael Lee', 'michael.lee@example.com', '555-0102', '44 River Road', TRUE, 1, 93),
('Sara Ahmed', 'sara.ahmed@example.com', '555-0103', '8 King Avenue', TRUE, 1, 92),
('David Brown', 'david.brown@example.com', '555-0104', '71 Pine Street', TRUE, 1, 0),
('Emma Wilson', 'emma.wilson@example.com', '555-0105', '15 Lake Drive', FALSE, 1, 0),
('Omar Hassan', 'omar.hassan@example.com', '555-0106', '29 Central Road', TRUE, 2, 0),
('Lina Chen', 'lina.chen@example.com', '555-0107', '93 Green Lane', FALSE, 1, 0),
('Noah Davis', 'noah.davis@example.com', '555-0108', '22 West Street', TRUE, 1, 0);

-- ---------------------------------------------------------
-- Suppliers
-- ---------------------------------------------------------
INSERT INTO suppliers_005 (
    supplier_name_005,
    contact_name_005,
    email_005,
    phone_005,
    address_005
)
VALUES
('TechSource Ltd.', 'Olivia Martin', 'sales@techsource.example', '555-0201', '101 Industry Park'),
('Digital Wholesale Co.', 'Ethan Clark', 'contact@digitalwholesale.example', '555-0202', '58 Commerce Street'),
('OfficePro Supplies', 'Sophia Reed', 'orders@officepro.example', '555-0203', '19 Business Avenue'),
('NetLink Distributors', 'Liam Scott', 'supply@netlink.example', '555-0204', '77 Network Road');

-- ---------------------------------------------------------
-- Categories
-- ---------------------------------------------------------
INSERT INTO categories_005 (
    category_name_005,
    description_005
)
VALUES
('Electronics', 'Electronic devices and computer equipment'),
('Accessories', 'Computer and mobile accessories'),
('Home Office', 'Furniture and equipment for home offices'),
('Storage', 'Digital storage devices'),
('Networking', 'Routers and networking equipment');

-- ---------------------------------------------------------
-- Products
-- ---------------------------------------------------------
INSERT INTO products_005 (
    category_id_005,
    sku_005,
    product_name_005,
    description_005,
    purchase_price_005,
    sale_price_005,
    member_discount_percent_005,
    product_status_005
)
VALUES
(2, 'SKU-005-001', 'Wireless Keyboard', 'Compact wireless keyboard', 28.00, 45.00, 10.00, 'Available'),
(2, 'SKU-005-002', 'Wireless Mouse', 'Ergonomic wireless mouse', 14.00, 25.00, 5.00, 'Available'),
(2, 'SKU-005-003', 'USB-C Cable', 'One-meter fast charging cable', 5.00, 12.00, 0.00, 'Available'),
(3, 'SKU-005-004', 'Laptop Stand', 'Adjustable aluminum laptop stand', 20.00, 38.00, 15.00, 'Available'),
(1, 'SKU-005-005', '1080p Webcam', 'Full HD webcam with microphone', 35.00, 55.00, 10.00, 'Available'),
(4, 'SKU-005-006', '1TB External SSD', 'Portable USB-C solid-state drive', 78.00, 110.00, 8.00, 'Available'),
(5, 'SKU-005-007', 'Wi-Fi Router', 'Dual-band wireless router', 48.00, 70.00, 0.00, 'Available'),
(3, 'SKU-005-008', 'Office Chair', 'Adjustable ergonomic office chair', 120.00, 180.00, 12.00, 'Available'),
(3, 'SKU-005-009', 'LED Desk Lamp', 'Dimmable LED desk lamp', 18.00, 32.00, 5.00, 'Available'),
(1, 'SKU-005-010', 'Noise-Cancelling Headphones', 'Over-ear wireless headphones', 62.00, 95.00, 10.00, 'Unavailable'),
(2, 'SKU-005-011', 'USB Hub', 'Four-port USB 3.0 hub', 15.00, 28.00, 0.00, 'Available'),
(1, 'SKU-005-012', '24-inch Monitor', 'Full HD office monitor', 100.00, 150.00, 7.00, 'Available');

-- ---------------------------------------------------------
-- Product-supplier relationships
-- ---------------------------------------------------------
INSERT INTO product_suppliers_005 (
    product_id_005,
    supplier_id_005,
    supplier_product_code_005,
    supply_price_005,
    lead_time_days_005,
    is_preferred_005
)
VALUES
(1, 1, 'TS-KB-101', 28.00, 3, TRUE),
(1, 2, 'DW-KB-778', 29.50, 4, FALSE),
(2, 1, 'TS-MS-201', 14.00, 3, TRUE),
(3, 2, 'DW-CB-330', 5.00, 2, TRUE),
(4, 3, 'OP-LS-415', 20.00, 5, TRUE),
(5, 1, 'TS-WC-510', 35.00, 4, TRUE),
(6, 2, 'DW-SSD-610', 78.00, 5, TRUE),
(7, 4, 'NL-RT-710', 48.00, 3, TRUE),
(8, 3, 'OP-CH-810', 120.00, 7, TRUE),
(9, 3, 'OP-LP-910', 18.00, 4, TRUE),
(10, 1, 'TS-HP-1010', 62.00, 4, TRUE),
(11, 2, 'DW-HB-1110', 15.00, 2, TRUE),
(12, 1, 'TS-MN-1210', 100.00, 6, TRUE);

-- ---------------------------------------------------------
-- Inventory
-- ---------------------------------------------------------
INSERT INTO inventory_005 (
    product_id_005,
    stock_quantity_005,
    reorder_threshold_005,
    last_restocked_at_005
)
VALUES
(1, 30, 5, '2026-06-15 09:00:00'),
(2, 25, 5, '2026-06-15 09:00:00'),
(3, 50, 10, '2026-06-16 09:00:00'),
(4, 12, 3, '2026-06-17 09:00:00'),
(5, 8, 3, '2026-06-18 09:00:00'),
(6, 6, 2, '2026-06-19 09:00:00'),
(7, 10, 3, '2026-06-20 09:00:00'),
(8, 4, 2, '2026-06-21 09:00:00'),
(9, 15, 4, '2026-06-22 09:00:00'),
(10, 0, 2, '2026-05-20 09:00:00'),
(11, 20, 5, '2026-06-23 09:00:00'),
(12, 5, 2, '2026-06-24 09:00:00');

-- ---------------------------------------------------------
-- Orders
-- ---------------------------------------------------------
INSERT INTO orders_005 (
    order_number_005,
    customer_id_005,
    cashier_user_id_005,
    order_date_005,
    order_channel_005,
    order_status_005,
    total_amount_005,
    shipping_address_005,
    notes_005
)
VALUES
('ORD-005-1001', 1, 2, '2026-06-25 10:15:00', 'InStore', 'Completed', 107.00, NULL, 'Completed at cashier desk'),
('ORD-005-1002', 2, NULL, '2026-06-26 14:20:00', 'Online', 'Completed', 93.00, '44 River Road', 'Delivered successfully'),
('ORD-005-1003', 3, NULL, '2026-06-27 09:30:00', 'Online', 'Paid', 134.00, '8 King Avenue', 'Waiting for shipment'),
('ORD-005-1004', 4, 2, '2026-06-28 11:45:00', 'Phone', 'Pending', 180.00, '71 Pine Street', 'Customer will confirm delivery'),
('ORD-005-1005', 5, NULL, '2026-06-29 16:00:00', 'Online', 'Cancelled', 70.00, '15 Lake Drive', 'Customer cancelled'),
('ORD-005-1006', 3, 2, '2026-06-30 12:10:00', 'InStore', 'Completed', 92.00, NULL, 'Cash sale'),
('ORD-005-1007', 6, NULL, '2026-07-01 15:35:00', 'Online', 'Pending', 175.00, '29 Central Road', 'Awaiting payment'),
('ORD-005-1008', 8, 2, '2026-07-02 13:25:00', 'Phone', 'Paid', 136.00, '22 West Street', 'Ready for completion');

-- ---------------------------------------------------------
-- Order items
-- ---------------------------------------------------------
INSERT INTO order_items_005 (
    order_id_005,
    product_id_005,
    quantity_005,
    unit_price_005,
    discount_percent_005
)
VALUES
(1, 1, 1, 45.00, 0.00),
(1, 2, 2, 25.00, 0.00),
(1, 3, 1, 12.00, 0.00),

(2, 5, 1, 55.00, 0.00),
(2, 4, 1, 38.00, 0.00),

(3, 6, 1, 110.00, 0.00),
(3, 3, 2, 12.00, 0.00),

(4, 8, 1, 180.00, 0.00),

(5, 7, 1, 70.00, 0.00),

(6, 9, 2, 32.00, 0.00),
(6, 11, 1, 28.00, 0.00),

(7, 12, 1, 150.00, 0.00),
(7, 2, 1, 25.00, 0.00),

(8, 1, 1, 45.00, 0.00),
(8, 5, 1, 55.00, 0.00),
(8, 3, 3, 12.00, 0.00);

-- ---------------------------------------------------------
-- Payments
-- ---------------------------------------------------------
INSERT INTO payments_005 (
    order_id_005,
    received_by_user_id_005,
    payment_date_005,
    amount_005,
    payment_method_005,
    payment_status_005,
    transaction_reference_005
)
VALUES
(1, 2, '2026-06-25 10:20:00', 107.00, 'Card', 'Successful', 'TXN-005-1001'),
(2, NULL, '2026-06-26 14:25:00', 93.00, 'Mobile', 'Successful', 'TXN-005-1002'),
(3, NULL, '2026-06-27 09:40:00', 134.00, 'BankTransfer', 'Successful', 'TXN-005-1003'),
(5, NULL, '2026-06-29 16:05:00', 70.00, 'Card', 'Failed', 'TXN-005-1005'),
(6, 2, '2026-06-30 12:15:00', 92.00, 'Cash', 'Successful', NULL),
(8, 2, '2026-07-02 13:35:00', 136.00, 'Card', 'Successful', 'TXN-005-1008');

-- ---------------------------------------------------------
-- Existing points records for already completed sample orders
-- ---------------------------------------------------------
INSERT INTO points_records_005 (
    customer_id_005,
    order_id_005,
    points_earned_005,
    points_rate_005,
    note_005,
    created_at_005
)
VALUES
(1, 1, 107, 1, 'Points from completed order ORD-005-1001', '2026-06-25 10:30:00'),
(2, 2, 93, 1, 'Points from completed order ORD-005-1002', '2026-06-26 14:30:00'),
(3, 6, 92, 1, 'Points from completed order ORD-005-1006', '2026-06-30 12:20:00');

-- ---------------------------------------------------------
-- Initial warning from a manual inventory audit
-- ---------------------------------------------------------
INSERT INTO low_stock_warnings_005 (
    product_id_005,
    order_id_005,
    current_stock_005,
    reorder_threshold_005,
    warning_message_005,
    warning_status_005
)
VALUES
(10, NULL, 0, 2, 'Noise-Cancelling Headphones are out of stock.', 'Open');




SELECT * FROM categories_005;