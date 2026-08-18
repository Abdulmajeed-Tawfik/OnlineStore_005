-- =========================================================
-- Combined installation script for MySQL Workbench
-- Executes database, tables, sample data, views, triggers, indexes
-- Student suffix: 005
-- =========================================================

-- =========================================================
-- File: 01_create_database_005.sql
-- Purpose: Create the project database
-- Student suffix: 005
-- =========================================================

DROP DATABASE IF EXISTS online_store_005;

CREATE DATABASE online_store_005
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE online_store_005;

SELECT DATABASE() AS active_database_005;


-- =========================================================
-- File: 02_create_tables_005.sql
-- Purpose: Create all tables, keys, and constraints
-- Student suffix: 005
-- MySQL version: 8.0+
-- =========================================================

USE online_store_005;

-- ---------------------------------------------------------
-- 1. System users for the future GUI
-- ---------------------------------------------------------
CREATE TABLE users_005 (
    user_id_005 INT AUTO_INCREMENT,
    username_005 VARCHAR(50) NOT NULL,
    password_hash_005 CHAR(64) NOT NULL,
    full_name_005 VARCHAR(100) NOT NULL,
    role_005 ENUM(
        'Manager',
        'Cashier',
        'InventoryClerk',
        'Customer',
        'Supplier'
    ) NOT NULL,
    is_active_005 BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_users_005
        PRIMARY KEY (user_id_005),

    CONSTRAINT uq_users_username_005
        UNIQUE (username_005)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 2. Customers and membership points
-- ---------------------------------------------------------
CREATE TABLE customers_005 (
    customer_id_005 INT AUTO_INCREMENT,
    full_name_005 VARCHAR(100) NOT NULL,
    email_005 VARCHAR(120) NOT NULL,
    phone_005 VARCHAR(30),
    address_005 VARCHAR(255),
    is_member_005 BOOLEAN NOT NULL DEFAULT FALSE,
    points_rate_005 INT NOT NULL DEFAULT 1,
    total_points_005 INT NOT NULL DEFAULT 0,
    customer_status_005 ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
    created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_customers_005
        PRIMARY KEY (customer_id_005),

    CONSTRAINT uq_customers_email_005
        UNIQUE (email_005),

    CONSTRAINT chk_customers_points_rate_005
        CHECK (points_rate_005 >= 0),

    CONSTRAINT chk_customers_total_points_005
        CHECK (total_points_005 >= 0)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 3. Suppliers
-- ---------------------------------------------------------
CREATE TABLE suppliers_005 (
    supplier_id_005 INT AUTO_INCREMENT,
    supplier_name_005 VARCHAR(120) NOT NULL,
    contact_name_005 VARCHAR(100),
    email_005 VARCHAR(120),
    phone_005 VARCHAR(30),
    address_005 VARCHAR(255),
    supplier_status_005 ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
    created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_suppliers_005
        PRIMARY KEY (supplier_id_005),

    CONSTRAINT uq_suppliers_name_005
        UNIQUE (supplier_name_005),

    CONSTRAINT uq_suppliers_email_005
        UNIQUE (email_005)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 4. Product categories
-- ---------------------------------------------------------
CREATE TABLE categories_005 (
    category_id_005 INT AUTO_INCREMENT,
    category_name_005 VARCHAR(80) NOT NULL,
    description_005 VARCHAR(255),
    category_status_005 ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',

    CONSTRAINT pk_categories_005
        PRIMARY KEY (category_id_005),

    CONSTRAINT uq_categories_name_005
        UNIQUE (category_name_005)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 5. Products
-- ---------------------------------------------------------
CREATE TABLE products_005 (
    product_id_005 INT AUTO_INCREMENT,
    category_id_005 INT NOT NULL,
    sku_005 VARCHAR(30) NOT NULL,
    product_name_005 VARCHAR(120) NOT NULL,
    description_005 VARCHAR(500),
    purchase_price_005 DECIMAL(10,2) NOT NULL,
    sale_price_005 DECIMAL(10,2) NOT NULL,
    member_discount_percent_005 DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    product_status_005 ENUM(
        'Available',
        'Unavailable',
        'Discontinued'
    ) NOT NULL DEFAULT 'Available',
    created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_products_005
        PRIMARY KEY (product_id_005),

    CONSTRAINT uq_products_sku_005
        UNIQUE (sku_005),

    CONSTRAINT fk_products_category_005
        FOREIGN KEY (category_id_005)
        REFERENCES categories_005 (category_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_products_purchase_price_005
        CHECK (purchase_price_005 >= 0),

    CONSTRAINT chk_products_sale_price_005
        CHECK (sale_price_005 >= 0),

    CONSTRAINT chk_products_discount_005
        CHECK (
            member_discount_percent_005 >= 0
            AND member_discount_percent_005 <= 100
        )
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 6. Many-to-many bridge: products and suppliers
-- ---------------------------------------------------------
CREATE TABLE product_suppliers_005 (
    product_id_005 INT NOT NULL,
    supplier_id_005 INT NOT NULL,
    supplier_product_code_005 VARCHAR(50),
    supply_price_005 DECIMAL(10,2) NOT NULL,
    lead_time_days_005 INT NOT NULL DEFAULT 3,
    is_preferred_005 BOOLEAN NOT NULL DEFAULT FALSE,
    last_updated_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_product_suppliers_005
        PRIMARY KEY (product_id_005, supplier_id_005),

    CONSTRAINT fk_product_suppliers_product_005
        FOREIGN KEY (product_id_005)
        REFERENCES products_005 (product_id_005)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_product_suppliers_supplier_005
        FOREIGN KEY (supplier_id_005)
        REFERENCES suppliers_005 (supplier_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_product_suppliers_price_005
        CHECK (supply_price_005 >= 0),

    CONSTRAINT chk_product_suppliers_lead_time_005
        CHECK (lead_time_days_005 >= 0)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 7. One-to-one product inventory
-- ---------------------------------------------------------
CREATE TABLE inventory_005 (
    inventory_id_005 INT AUTO_INCREMENT,
    product_id_005 INT NOT NULL,
    stock_quantity_005 INT NOT NULL DEFAULT 0,
    reorder_threshold_005 INT NOT NULL DEFAULT 5,
    last_restocked_at_005 DATETIME,
    updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_inventory_005
        PRIMARY KEY (inventory_id_005),

    CONSTRAINT uq_inventory_product_005
        UNIQUE (product_id_005),

    CONSTRAINT fk_inventory_product_005
        FOREIGN KEY (product_id_005)
        REFERENCES products_005 (product_id_005)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT chk_inventory_stock_005
        CHECK (stock_quantity_005 >= 0),

    CONSTRAINT chk_inventory_threshold_005
        CHECK (reorder_threshold_005 >= 0)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 8. Orders: one customer can place many orders
-- ---------------------------------------------------------
CREATE TABLE orders_005 (
    order_id_005 INT AUTO_INCREMENT,
    order_number_005 VARCHAR(30) NOT NULL,
    customer_id_005 INT NOT NULL,
    cashier_user_id_005 INT,
    order_date_005 DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_channel_005 ENUM('Online', 'InStore', 'Phone')
        NOT NULL DEFAULT 'Online',
    order_status_005 ENUM(
        'Pending',
        'Paid',
        'Completed',
        'Cancelled'
    ) NOT NULL DEFAULT 'Pending',
    total_amount_005 DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    shipping_address_005 VARCHAR(255),
    notes_005 VARCHAR(500),
    created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT pk_orders_005
        PRIMARY KEY (order_id_005),

    CONSTRAINT uq_orders_number_005
        UNIQUE (order_number_005),

    CONSTRAINT fk_orders_customer_005
        FOREIGN KEY (customer_id_005)
        REFERENCES customers_005 (customer_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_orders_cashier_005
        FOREIGN KEY (cashier_user_id_005)
        REFERENCES users_005 (user_id_005)
        ON UPDATE CASCADE
        ON DELETE SET NULL,

    CONSTRAINT chk_orders_total_005
        CHECK (total_amount_005 >= 0)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 9. Order items: products inside each order
-- ---------------------------------------------------------
CREATE TABLE order_items_005 (
    order_item_id_005 INT AUTO_INCREMENT,
    order_id_005 INT NOT NULL,
    product_id_005 INT NOT NULL,
    quantity_005 INT NOT NULL,
    unit_price_005 DECIMAL(10,2) NOT NULL,
    discount_percent_005 DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    subtotal_005 DECIMAL(12,2)
        GENERATED ALWAYS AS (
            ROUND(
                quantity_005
                * unit_price_005
                * (1 - discount_percent_005 / 100),
                2
            )
        ) STORED,

    CONSTRAINT pk_order_items_005
        PRIMARY KEY (order_item_id_005),

    CONSTRAINT uq_order_items_order_product_005
        UNIQUE (order_id_005, product_id_005),

    CONSTRAINT fk_order_items_order_005
        FOREIGN KEY (order_id_005)
        REFERENCES orders_005 (order_id_005)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_order_items_product_005
        FOREIGN KEY (product_id_005)
        REFERENCES products_005 (product_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_order_items_quantity_005
        CHECK (quantity_005 > 0),

    CONSTRAINT chk_order_items_unit_price_005
        CHECK (unit_price_005 >= 0),

    CONSTRAINT chk_order_items_discount_005
        CHECK (
            discount_percent_005 >= 0
            AND discount_percent_005 <= 100
        )
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 10. Payments: one order may have several payment attempts
-- ---------------------------------------------------------
CREATE TABLE payments_005 (
    payment_id_005 INT AUTO_INCREMENT,
    order_id_005 INT NOT NULL,
    received_by_user_id_005 INT,
    payment_date_005 DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    amount_005 DECIMAL(12,2) NOT NULL,
    payment_method_005 ENUM(
        'Cash',
        'Card',
        'Mobile',
        'BankTransfer'
    ) NOT NULL,
    payment_status_005 ENUM(
        'Pending',
        'Successful',
        'Failed',
        'Refunded'
    ) NOT NULL DEFAULT 'Pending',
    transaction_reference_005 VARCHAR(100),

    CONSTRAINT pk_payments_005
        PRIMARY KEY (payment_id_005),

    CONSTRAINT uq_payments_reference_005
        UNIQUE (transaction_reference_005),

    CONSTRAINT fk_payments_order_005
        FOREIGN KEY (order_id_005)
        REFERENCES orders_005 (order_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_payments_user_005
        FOREIGN KEY (received_by_user_id_005)
        REFERENCES users_005 (user_id_005)
        ON UPDATE CASCADE
        ON DELETE SET NULL,

    CONSTRAINT chk_payments_amount_005
        CHECK (amount_005 > 0)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 11. Membership points history
-- Each completed order may create only one points record.
-- ---------------------------------------------------------
CREATE TABLE points_records_005 (
    points_record_id_005 INT AUTO_INCREMENT,
    customer_id_005 INT NOT NULL,
    order_id_005 INT NOT NULL,
    points_earned_005 INT NOT NULL,
    points_rate_005 INT NOT NULL DEFAULT 1,
    note_005 VARCHAR(255),
    created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_points_records_005
        PRIMARY KEY (points_record_id_005),

    CONSTRAINT uq_points_records_order_005
        UNIQUE (order_id_005),

    CONSTRAINT fk_points_records_customer_005
        FOREIGN KEY (customer_id_005)
        REFERENCES customers_005 (customer_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_points_records_order_005
        FOREIGN KEY (order_id_005)
        REFERENCES orders_005 (order_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_points_records_earned_005
        CHECK (points_earned_005 >= 0),

    CONSTRAINT chk_points_records_rate_005
        CHECK (points_rate_005 >= 0)
) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 12. Low-stock warning history
-- ---------------------------------------------------------
CREATE TABLE low_stock_warnings_005 (
    warning_id_005 INT AUTO_INCREMENT,
    product_id_005 INT NOT NULL,
    order_id_005 INT,
    current_stock_005 INT NOT NULL,
    reorder_threshold_005 INT NOT NULL,
    warning_message_005 VARCHAR(255) NOT NULL,
    warning_status_005 ENUM('Open', 'Resolved')
        NOT NULL DEFAULT 'Open',
    created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at_005 DATETIME,

    CONSTRAINT pk_low_stock_warnings_005
        PRIMARY KEY (warning_id_005),

    CONSTRAINT uq_low_stock_product_order_005
        UNIQUE (product_id_005, order_id_005),

    CONSTRAINT fk_low_stock_product_005
        FOREIGN KEY (product_id_005)
        REFERENCES products_005 (product_id_005)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_low_stock_order_005
        FOREIGN KEY (order_id_005)
        REFERENCES orders_005 (order_id_005)
        ON UPDATE CASCADE
        ON DELETE SET NULL,

    CONSTRAINT chk_low_stock_current_005
        CHECK (current_stock_005 >= 0),

    CONSTRAINT chk_low_stock_threshold_005
        CHECK (reorder_threshold_005 >= 0)
) ENGINE = InnoDB;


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
DROP VIEW IF EXISTS v_cashier_products_005;

CREATE VIEW v_cashier_products_005 AS
SELECT
    p.product_id_005,
    p.sku_005,
    p.product_name_005,
    c.category_name_005,
    p.sale_price_005,
    p.member_discount_percent_005,
    ROUND(
        p.sale_price_005
        * (1 - p.member_discount_percent_005 / 100),
        2
    ) AS member_price_005,
    i.stock_quantity_005
FROM products_005 AS p
JOIN categories_005 AS c
    ON c.category_id_005 = p.category_id_005
JOIN inventory_005 AS i
    ON i.product_id_005 = p.product_id_005
WHERE p.product_status_005 = 'Available'
  AND i.stock_quantity_005 > 0;

-- ---------------------------------------------------------
-- View 2: Management-facing product sales statistics
-- Only completed orders are included.
-- ---------------------------------------------------------
DROP VIEW IF EXISTS v_product_sales_statistics_005;

CREATE VIEW v_product_sales_statistics_005 AS
SELECT
    p.product_id_005,
    p.sku_005,
    p.product_name_005,
    COUNT(DISTINCT o.order_id_005) AS completed_order_count_005,
    SUM(oi.quantity_005) AS total_quantity_sold_005,
    ROUND(SUM(oi.subtotal_005), 2) AS total_sales_amount_005
FROM products_005 AS p
JOIN order_items_005 AS oi
    ON oi.product_id_005 = p.product_id_005
JOIN orders_005 AS o
    ON o.order_id_005 = oi.order_id_005
WHERE o.order_status_005 = 'Completed'
GROUP BY
    p.product_id_005,
    p.sku_005,
    p.product_name_005
ORDER BY total_sales_amount_005 DESC;

-- ---------------------------------------------------------
-- View 3: Member-facing discounted products
-- Only available, discounted, in-stock products are displayed.
-- ---------------------------------------------------------
DROP VIEW IF EXISTS v_member_discount_products_005;

CREATE VIEW v_member_discount_products_005 AS
SELECT
    p.product_id_005,
    p.sku_005,
    p.product_name_005,
    c.category_name_005,
    p.sale_price_005 AS regular_price_005,
    p.member_discount_percent_005,
    ROUND(
        p.sale_price_005
        * (1 - p.member_discount_percent_005 / 100),
        2
    ) AS member_price_005,
    i.stock_quantity_005
FROM products_005 AS p
JOIN categories_005 AS c
    ON c.category_id_005 = p.category_id_005
JOIN inventory_005 AS i
    ON i.product_id_005 = p.product_id_005
WHERE p.product_status_005 = 'Available'
  AND p.member_discount_percent_005 > 0
  AND i.stock_quantity_005 > 0;


-- =========================================================
-- File: 05_create_triggers_005.sql
-- Purpose: Create automatic inventory/warning and points logic
-- Student suffix: 005
-- =========================================================

USE online_store_005;

DROP TRIGGER IF EXISTS trg_complete_order_inventory_005;
DROP TRIGGER IF EXISTS trg_complete_order_points_005;

DELIMITER $$

-- ---------------------------------------------------------
-- Trigger 1:
-- When an order changes to Completed:
-- 1. Verify that the order has items.
-- 2. Verify that sufficient stock exists.
-- 3. Deduct purchased quantities.
-- 4. Create low-stock warning records.
-- ---------------------------------------------------------
CREATE TRIGGER trg_complete_order_inventory_005
AFTER UPDATE ON orders_005
FOR EACH ROW
BEGIN
    IF NEW.order_status_005 = 'Completed'
       AND OLD.order_status_005 <> 'Completed' THEN

        IF NOT EXISTS (
            SELECT 1
            FROM order_items_005
            WHERE order_id_005 = NEW.order_id_005
        ) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT =
                    'Cannot complete an order that has no order items.';
        END IF;

        IF EXISTS (
            SELECT 1
            FROM order_items_005 AS oi
            JOIN inventory_005 AS i
                ON i.product_id_005 = oi.product_id_005
            WHERE oi.order_id_005 = NEW.order_id_005
              AND i.stock_quantity_005 < oi.quantity_005
        ) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT =
                    'Insufficient stock for one or more order items.';
        END IF;

        UPDATE inventory_005 AS i
        JOIN order_items_005 AS oi
            ON oi.product_id_005 = i.product_id_005
        SET i.stock_quantity_005 =
            i.stock_quantity_005 - oi.quantity_005
        WHERE oi.order_id_005 = NEW.order_id_005;

        INSERT INTO low_stock_warnings_005 (
            product_id_005,
            order_id_005,
            current_stock_005,
            reorder_threshold_005,
            warning_message_005,
            warning_status_005
        )
        SELECT
            i.product_id_005,
            NEW.order_id_005,
            i.stock_quantity_005,
            i.reorder_threshold_005,
            CONCAT(
                'Low stock: product ',
                p.product_name_005,
                ' has only ',
                i.stock_quantity_005,
                ' unit(s) remaining.'
            ),
            'Open'
        FROM inventory_005 AS i
        JOIN products_005 AS p
            ON p.product_id_005 = i.product_id_005
        JOIN order_items_005 AS oi
            ON oi.product_id_005 = i.product_id_005
        WHERE oi.order_id_005 = NEW.order_id_005
          AND i.stock_quantity_005 <= i.reorder_threshold_005
          AND NOT EXISTS (
              SELECT 1
              FROM low_stock_warnings_005 AS w
              WHERE w.product_id_005 = i.product_id_005
                AND w.order_id_005 = NEW.order_id_005
          );
    END IF;
END$$

-- ---------------------------------------------------------
-- Trigger 2:
-- When an order changes to Completed:
-- 1. Calculate points using FLOOR(total amount) * points rate.
-- 2. Insert one points record per order.
-- 3. Add points to the member's balance only once.
-- ---------------------------------------------------------
CREATE TRIGGER trg_complete_order_points_005
AFTER UPDATE ON orders_005
FOR EACH ROW
BEGIN
    DECLARE v_is_member_005 BOOLEAN DEFAULT FALSE;
    DECLARE v_points_rate_005 INT DEFAULT 1;
    DECLARE v_points_earned_005 INT DEFAULT 0;

    IF NEW.order_status_005 = 'Completed'
       AND OLD.order_status_005 <> 'Completed' THEN

        SELECT
            is_member_005,
            points_rate_005
        INTO
            v_is_member_005,
            v_points_rate_005
        FROM customers_005
        WHERE customer_id_005 = NEW.customer_id_005;

        IF v_is_member_005 = TRUE THEN
            SET v_points_earned_005 =
                FLOOR(NEW.total_amount_005) * v_points_rate_005;

            INSERT IGNORE INTO points_records_005 (
                customer_id_005,
                order_id_005,
                points_earned_005,
                points_rate_005,
                note_005
            )
            VALUES (
                NEW.customer_id_005,
                NEW.order_id_005,
                v_points_earned_005,
                v_points_rate_005,
                CONCAT(
                    'Points from completed order ',
                    NEW.order_number_005
                )
            );

            IF ROW_COUNT() = 1 THEN
                UPDATE customers_005
                SET total_points_005 =
                    total_points_005 + v_points_earned_005
                WHERE customer_id_005 = NEW.customer_id_005;
            END IF;
        END IF;
    END IF;
END$$

DELIMITER ;


-- =========================================================
-- File: 06_create_indexes_005.sql
-- Purpose: Create explicit performance indexes
-- Student suffix: 005
-- =========================================================

USE online_store_005;

CREATE INDEX idx_products_status_name_005
    ON products_005 (
        product_status_005,
        product_name_005
    );

CREATE INDEX idx_orders_status_date_005
    ON orders_005 (
        order_status_005,
        order_date_005
    );

CREATE INDEX idx_orders_customer_date_005
    ON orders_005 (
        customer_id_005,
        order_date_005
    );

CREATE INDEX idx_inventory_stock_threshold_005
    ON inventory_005 (
        stock_quantity_005,
        reorder_threshold_005
    );

CREATE INDEX idx_payments_status_date_005
    ON payments_005 (
        payment_status_005,
        payment_date_005
    );

CREATE INDEX idx_warnings_status_date_005
    ON low_stock_warnings_005 (
        warning_status_005,
        created_at_005
    );
