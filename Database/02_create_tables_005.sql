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
-- CREATE TABLE users_005 (
--     user_id_005 INT AUTO_INCREMENT,
--     username_005 VARCHAR(50) NOT NULL,
--     password_hash_005 CHAR(64) NOT NULL,
--     full_name_005 VARCHAR(100) NOT NULL,
--     role_005 ENUM(
--         'Manager',
--         'Cashier',
--         'InventoryClerk',
--         'Customer',
--         'Supplier'
--     ) NOT NULL,
--     is_active_005 BOOLEAN NOT NULL DEFAULT TRUE,
--     created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

--     CONSTRAINT pk_users_005
--         PRIMARY KEY (user_id_005),

--     CONSTRAINT uq_users_username_005
--         UNIQUE (username_005)
-- ) ENGINE = InnoDB;

-- ---------------------------------------------------------
-- 2. Customers and membership points
-- ---------------------------------------------------------
-- CREATE TABLE customers_005 (
--     customer_id_005 INT AUTO_INCREMENT,
--     full_name_005 VARCHAR(100) NOT NULL,
--     email_005 VARCHAR(120) NOT NULL,
--     phone_005 VARCHAR(30),
--     address_005 VARCHAR(255),
--     is_member_005 BOOLEAN NOT NULL DEFAULT FALSE,
--     points_rate_005 INT NOT NULL DEFAULT 1,
--     total_points_005 INT NOT NULL DEFAULT 0,
--     customer_status_005 ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
--     created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
--     updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
--         ON UPDATE CURRENT_TIMESTAMP,

--     CONSTRAINT pk_customers_005
--         PRIMARY KEY (customer_id_005),

--     CONSTRAINT uq_customers_email_005
--         UNIQUE (email_005),

--     CONSTRAINT chk_customers_points_rate_005
--         CHECK (points_rate_005 >= 0),

--     CONSTRAINT chk_customers_total_points_005
--         CHECK (total_points_005 >= 0)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 3. Suppliers
-- -- ---------------------------------------------------------
-- CREATE TABLE suppliers_005 (
--     supplier_id_005 INT AUTO_INCREMENT,
--     supplier_name_005 VARCHAR(120) NOT NULL,
--     contact_name_005 VARCHAR(100),
--     email_005 VARCHAR(120),
--     phone_005 VARCHAR(30),
--     address_005 VARCHAR(255),
--     supplier_status_005 ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
--     created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

--     CONSTRAINT pk_suppliers_005
--         PRIMARY KEY (supplier_id_005),

--     CONSTRAINT uq_suppliers_name_005
--         UNIQUE (supplier_name_005),

--     CONSTRAINT uq_suppliers_email_005
--         UNIQUE (email_005)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 4. Product categories
-- -- ---------------------------------------------------------
-- CREATE TABLE categories_005 (
--     category_id_005 INT AUTO_INCREMENT,
--     category_name_005 VARCHAR(80) NOT NULL,
--     description_005 VARCHAR(255),
--     category_status_005 ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',

--     CONSTRAINT pk_categories_005
--         PRIMARY KEY (category_id_005),

--     CONSTRAINT uq_categories_name_005
--         UNIQUE (category_name_005)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 5. Products
-- -- ---------------------------------------------------------
-- CREATE TABLE products_005 (
--     product_id_005 INT AUTO_INCREMENT,
--     category_id_005 INT NOT NULL,
--     sku_005 VARCHAR(30) NOT NULL,
--     product_name_005 VARCHAR(120) NOT NULL,
--     description_005 VARCHAR(500),
--     purchase_price_005 DECIMAL(10,2) NOT NULL,
--     sale_price_005 DECIMAL(10,2) NOT NULL,
--     member_discount_percent_005 DECIMAL(5,2) NOT NULL DEFAULT 0.00,
--     product_status_005 ENUM(
--         'Available',
--         'Unavailable',
--         'Discontinued'
--     ) NOT NULL DEFAULT 'Available',
--     created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
--     updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
--         ON UPDATE CURRENT_TIMESTAMP,

--     CONSTRAINT pk_products_005
--         PRIMARY KEY (product_id_005),

--     CONSTRAINT uq_products_sku_005
--         UNIQUE (sku_005),

--     CONSTRAINT fk_products_category_005
--         FOREIGN KEY (category_id_005)
--         REFERENCES categories_005 (category_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT chk_products_purchase_price_005
--         CHECK (purchase_price_005 >= 0),

--     CONSTRAINT chk_products_sale_price_005
--         CHECK (sale_price_005 >= 0),

--     CONSTRAINT chk_products_discount_005
--         CHECK (
--             member_discount_percent_005 >= 0
--             AND member_discount_percent_005 <= 100
--         )
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 6. Many-to-many bridge: products and suppliers
-- -- ---------------------------------------------------------
-- CREATE TABLE product_suppliers_005 (
--     product_id_005 INT NOT NULL,
--     supplier_id_005 INT NOT NULL,
--     supplier_product_code_005 VARCHAR(50),
--     supply_price_005 DECIMAL(10,2) NOT NULL,
--     lead_time_days_005 INT NOT NULL DEFAULT 3,
--     is_preferred_005 BOOLEAN NOT NULL DEFAULT FALSE,
--     last_updated_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
--         ON UPDATE CURRENT_TIMESTAMP,

--     CONSTRAINT pk_product_suppliers_005
--         PRIMARY KEY (product_id_005, supplier_id_005),

--     CONSTRAINT fk_product_suppliers_product_005
--         FOREIGN KEY (product_id_005)
--         REFERENCES products_005 (product_id_005)
--         ON UPDATE CASCADE
--         ON DELETE CASCADE,

--     CONSTRAINT fk_product_suppliers_supplier_005
--         FOREIGN KEY (supplier_id_005)
--         REFERENCES suppliers_005 (supplier_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT chk_product_suppliers_price_005
--         CHECK (supply_price_005 >= 0),

--     CONSTRAINT chk_product_suppliers_lead_time_005
--         CHECK (lead_time_days_005 >= 0)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 7. One-to-one product inventory
-- -- ---------------------------------------------------------
-- CREATE TABLE inventory_005 (
--     inventory_id_005 INT AUTO_INCREMENT,
--     product_id_005 INT NOT NULL,
--     stock_quantity_005 INT NOT NULL DEFAULT 0,
--     reorder_threshold_005 INT NOT NULL DEFAULT 5,
--     last_restocked_at_005 DATETIME,
--     updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
--         ON UPDATE CURRENT_TIMESTAMP,

--     CONSTRAINT pk_inventory_005-- 
--         PRIMARY KEY (inventory_id_005),

--     CONSTRAINT uq_inventory_product_005
--         UNIQUE (product_id_005),

--     CONSTRAINT fk_inventory_product_005
--         FOREIGN KEY (product_id_005)
--         REFERENCES products_005 (product_id_005)
--         ON UPDATE CASCADE
--         ON DELETE CASCADE,

--     CONSTRAINT chk_inventory_stock_005
--         CHECK (stock_quantity_005 >= 0),

--     CONSTRAINT chk_inventory_threshold_005
--         CHECK (reorder_threshold_005 >= 0)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 8. Orders: one customer can place many orders
-- -- ---------------------------------------------------------
-- CREATE TABLE orders_005 (
--     order_id_005 INT AUTO_INCREMENT,
--     order_number_005 VARCHAR(30) NOT NULL,
--     customer_id_005 INT NOT NULL,
--     cashier_user_id_005 INT,
--     order_date_005 DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
--     order_channel_005 ENUM('Online', 'InStore', 'Phone')
--         NOT NULL DEFAULT 'Online',
--     order_status_005 ENUM(
--         'Pending',
--         'Paid',
--         'Completed',
--         'Cancelled'
--     ) NOT NULL DEFAULT 'Pending',
--     total_amount_005 DECIMAL(12,2) NOT NULL DEFAULT 0.00,
--     shipping_address_005 VARCHAR(255),
--     notes_005 VARCHAR(500),
--     created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
--     updated_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
--         ON UPDATE CURRENT_TIMESTAMP,

--     CONSTRAINT pk_orders_005
--         PRIMARY KEY (order_id_005),

--     CONSTRAINT uq_orders_number_005
--         UNIQUE (order_number_005),

--     CONSTRAINT fk_orders_customer_005
--         FOREIGN KEY (customer_id_005)
--         REFERENCES customers_005 (customer_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT fk_orders_cashier_005
--         FOREIGN KEY (cashier_user_id_005)
--         REFERENCES users_005 (user_id_005)
--         ON UPDATE CASCADE
--         ON DELETE SET NULL,

--     CONSTRAINT chk_orders_total_005
--         CHECK (total_amount_005 >= 0)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 9. Order items: products inside each order
-- -- ---------------------------------------------------------
-- CREATE TABLE order_items_005 (
--     order_item_id_005 INT AUTO_INCREMENT,
--     order_id_005 INT NOT NULL,
--     product_id_005 INT NOT NULL,
--     quantity_005 INT NOT NULL,
--     unit_price_005 DECIMAL(10,2) NOT NULL,
--     discount_percent_005 DECIMAL(5,2) NOT NULL DEFAULT 0.00,
--     subtotal_005 DECIMAL(12,2)
--         GENERATED ALWAYS AS (
--             ROUND(
--                 quantity_005
--                 * unit_price_005
--                 * (1 - discount_percent_005 / 100),
--                 2
--             )
--         ) STORED,

--     CONSTRAINT pk_order_items_005
--         PRIMARY KEY (order_item_id_005),

--     CONSTRAINT uq_order_items_order_product_005
--         UNIQUE (order_id_005, product_id_005),

--     CONSTRAINT fk_order_items_order_005
--         FOREIGN KEY (order_id_005)
--         REFERENCES orders_005 (order_id_005)
--         ON UPDATE CASCADE
--         ON DELETE CASCADE,

--     CONSTRAINT fk_order_items_product_005
--         FOREIGN KEY (product_id_005)
--         REFERENCES products_005 (product_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT chk_order_items_quantity_005
--         CHECK (quantity_005 > 0),

--     CONSTRAINT chk_order_items_unit_price_005
--         CHECK (unit_price_005 >= 0),

--     CONSTRAINT chk_order_items_discount_005
--         CHECK (
--             discount_percent_005 >= 0
--             AND discount_percent_005 <= 100
--         )
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 10. Payments: one order may have several payment attempts
-- -- ---------------------------------------------------------
-- CREATE TABLE payments_005 (
--     payment_id_005 INT AUTO_INCREMENT,
--     order_id_005 INT NOT NULL,
--     received_by_user_id_005 INT,
--     payment_date_005 DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
--     amount_005 DECIMAL(12,2) NOT NULL,
--     payment_method_005 ENUM(
--         'Cash',
--         'Card',
--         'Mobile',
--         'BankTransfer'
--     ) NOT NULL,
--     payment_status_005 ENUM(
--         'Pending',
--         'Successful',
--         'Failed',
--         'Refunded'
--     ) NOT NULL DEFAULT 'Pending',
--     transaction_reference_005 VARCHAR(100),

--     CONSTRAINT pk_payments_005
--         PRIMARY KEY (payment_id_005),

--     CONSTRAINT uq_payments_reference_005
--         UNIQUE (transaction_reference_005),

--     CONSTRAINT fk_payments_order_005
--         FOREIGN KEY (order_id_005)
--         REFERENCES orders_005 (order_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT fk_payments_user_005
--         FOREIGN KEY (received_by_user_id_005)
--         REFERENCES users_005 (user_id_005)
--         ON UPDATE CASCADE
--         ON DELETE SET NULL,

--     CONSTRAINT chk_payments_amount_005
--         CHECK (amount_005 > 0)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 11. Membership points history
-- -- Each completed order may create only one points record.
-- -- ---------------------------------------------------------
-- CREATE TABLE points_records_005 (
--     points_record_id_005 INT AUTO_INCREMENT,
--     customer_id_005 INT NOT NULL,
--     order_id_005 INT NOT NULL,
--     points_earned_005 INT NOT NULL,
--     points_rate_005 INT NOT NULL DEFAULT 1,
--     note_005 VARCHAR(255),
--     created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

--     CONSTRAINT pk_points_records_005
--         PRIMARY KEY (points_record_id_005),

--     CONSTRAINT uq_points_records_order_005
--         UNIQUE (order_id_005),

--     CONSTRAINT fk_points_records_customer_005
--         FOREIGN KEY (customer_id_005)
--         REFERENCES customers_005 (customer_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT fk_points_records_order_005
--         FOREIGN KEY (order_id_005)
--         REFERENCES orders_005 (order_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT chk_points_records_earned_005
--         CHECK (points_earned_005 >= 0),

--     CONSTRAINT chk_points_records_rate_005
--         CHECK (points_rate_005 >= 0)
-- ) ENGINE = InnoDB;

-- -- ---------------------------------------------------------
-- -- 12. Low-stock warning history
-- -- ---------------------------------------------------------
-- CREATE TABLE low_stock_warnings_005 (
--     warning_id_005 INT AUTO_INCREMENT,
--     product_id_005 INT NOT NULL,
--     order_id_005 INT,
--     current_stock_005 INT NOT NULL,
--     reorder_threshold_005 INT NOT NULL,
--     warning_message_005 VARCHAR(255) NOT NULL,
--     warning_status_005 ENUM('Open', 'Resolved')
--         NOT NULL DEFAULT 'Open',
--     created_at_005 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
--     resolved_at_005 DATETIME,

--     CONSTRAINT pk_low_stock_warnings_005
--         PRIMARY KEY (warning_id_005),

--     CONSTRAINT uq_low_stock_product_order_005
--         UNIQUE (product_id_005, order_id_005),

--     CONSTRAINT fk_low_stock_product_005
--         FOREIGN KEY (product_id_005)
--         REFERENCES products_005 (product_id_005)
--         ON UPDATE CASCADE
--         ON DELETE RESTRICT,

--     CONSTRAINT fk_low_stock_order_005
--         FOREIGN KEY (order_id_005)
--         REFERENCES orders_005 (order_id_005)
--         ON UPDATE CASCADE
--         ON DELETE SET NULL,

--     CONSTRAINT chk_low_stock_current_005
--         CHECK (current_stock_005 >= 0),

--     CONSTRAINT chk_low_stock_threshold_005
--         CHECK (reorder_threshold_005 >= 0)
-- ) ENGINE = InnoDB;



USE online_store_005;

SHOW FULL TABLES
WHERE Table_type = 'BASE TABLE';