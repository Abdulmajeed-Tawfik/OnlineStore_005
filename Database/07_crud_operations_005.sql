-- =========================================================
-- File: 07_crud_operations_005.sql
-- Purpose: Demonstrate Create, Read, Update, and Delete
-- Student suffix: 005
-- These demonstrations use transactions and ROLLBACK.
-- =========================================================

USE online_store_005;

-- ---------------------------------------------------------
-- A. PRODUCT CRUD
-- ---------------------------------------------------------
START TRANSACTION;

-- CREATE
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
VALUES (
    2,
    'CRUD-005-PRODUCT',
    'CRUD Demonstration Product',
    'Temporary product used to demonstrate CRUD',
    10.00,
    18.00,
    5.00,
    'Available'
);

SET @crud_product_id_005 = LAST_INSERT_ID();

INSERT INTO inventory_005 (
    product_id_005,
    stock_quantity_005,
    reorder_threshold_005
)
VALUES (
    @crud_product_id_005,
    20,
    5
);

-- READ
SELECT *
FROM products_005
WHERE product_id_005 = @crud_product_id_005;

-- UPDATE
UPDATE products_005
SET
    sale_price_005 = 20.00,
    description_005 = 'Updated CRUD demonstration product'
WHERE product_id_005 = @crud_product_id_005;

SELECT *
FROM products_005
WHERE product_id_005 = @crud_product_id_005;

-- DELETE
DELETE FROM products_005
WHERE product_id_005 = @crud_product_id_005;

SELECT *
FROM products_005
WHERE product_id_005 = @crud_product_id_005;

ROLLBACK;

-- ---------------------------------------------------------
-- B. CUSTOMER CRUD
-- ---------------------------------------------------------
START TRANSACTION;

-- CREATE
INSERT INTO customers_005 (
    full_name_005,
    email_005,
    phone_005,
    address_005,
    is_member_005
)
VALUES (
    'CRUD Test Customer',
    'crud.customer.005@example.com',
    '555-0999',
    'Temporary Address',
    TRUE
);

SET @crud_customer_id_005 = LAST_INSERT_ID();

-- READ
SELECT *
FROM customers_005
WHERE customer_id_005 = @crud_customer_id_005;

-- UPDATE
UPDATE customers_005
SET
    phone_005 = '555-0888',
    address_005 = 'Updated Temporary Address'
WHERE customer_id_005 = @crud_customer_id_005;

SELECT *
FROM customers_005
WHERE customer_id_005 = @crud_customer_id_005;

-- DELETE
DELETE FROM customers_005
WHERE customer_id_005 = @crud_customer_id_005;

ROLLBACK;

-- ---------------------------------------------------------
-- C. ORDER CRUD
-- ---------------------------------------------------------
START TRANSACTION;

-- CREATE
INSERT INTO orders_005 (
    order_number_005,
    customer_id_005,
    cashier_user_id_005,
    order_channel_005,
    order_status_005,
    total_amount_005,
    notes_005
)
VALUES (
    'CRUD-005-ORDER',
    4,
    2,
    'InStore',
    'Pending',
    45.00,
    'Temporary order for CRUD demonstration'
);

SET @crud_order_id_005 = LAST_INSERT_ID();

INSERT INTO order_items_005 (
    order_id_005,
    product_id_005,
    quantity_005,
    unit_price_005,
    discount_percent_005
)
VALUES (
    @crud_order_id_005,
    1,
    1,
    45.00,
    0.00
);

-- READ
SELECT *
FROM orders_005
WHERE order_id_005 = @crud_order_id_005;

-- UPDATE
UPDATE orders_005
SET
    order_status_005 = 'Paid',
    notes_005 = 'CRUD order status updated to Paid'
WHERE order_id_005 = @crud_order_id_005;

SELECT *
FROM orders_005
WHERE order_id_005 = @crud_order_id_005;

-- DELETE
DELETE FROM orders_005
WHERE order_id_005 = @crud_order_id_005;

ROLLBACK;
