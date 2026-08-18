CREATE DATABASE  IF NOT EXISTS `online_store_005` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `online_store_005`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: online_store_005
-- ------------------------------------------------------
-- Server version	9.6.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- Table structure for table `categories_005`
--

DROP TABLE IF EXISTS `categories_005`;

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories_005` (
  `category_id_005` int NOT NULL AUTO_INCREMENT,
  `category_name_005` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description_005` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_status_005` enum('Active','Inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`category_id_005`),
  UNIQUE KEY `uq_categories_name_005` (`category_name_005`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customers_005`
--

DROP TABLE IF EXISTS `customers_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers_005` (
  `customer_id_005` int NOT NULL AUTO_INCREMENT,
  `full_name_005` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_005` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_005` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_005` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_member_005` tinyint(1) NOT NULL DEFAULT '0',
  `points_rate_005` int NOT NULL DEFAULT '1',
  `total_points_005` int NOT NULL DEFAULT '0',
  `customer_status_005` enum('Active','Inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id_005`),
  UNIQUE KEY `uq_customers_email_005` (`email_005`),
  CONSTRAINT `chk_customers_points_rate_005` CHECK ((`points_rate_005` >= 0)),
  CONSTRAINT `chk_customers_total_points_005` CHECK ((`total_points_005` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `inventory_005`
--

DROP TABLE IF EXISTS `inventory_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_005` (
  `inventory_id_005` int NOT NULL AUTO_INCREMENT,
  `product_id_005` int NOT NULL,
  `stock_quantity_005` int NOT NULL DEFAULT '0',
  `reorder_threshold_005` int NOT NULL DEFAULT '5',
  `last_restocked_at_005` datetime DEFAULT NULL,
  `updated_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id_005`),
  UNIQUE KEY `uq_inventory_product_005` (`product_id_005`),
  KEY `idx_inventory_stock_threshold_005` (`stock_quantity_005`,`reorder_threshold_005`),
  CONSTRAINT `fk_inventory_product_005` FOREIGN KEY (`product_id_005`) REFERENCES `products_005` (`product_id_005`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_inventory_stock_005` CHECK ((`stock_quantity_005` >= 0)),
  CONSTRAINT `chk_inventory_threshold_005` CHECK ((`reorder_threshold_005` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `low_stock_warnings_005`
--

DROP TABLE IF EXISTS `low_stock_warnings_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `low_stock_warnings_005` (
  `warning_id_005` int NOT NULL AUTO_INCREMENT,
  `product_id_005` int NOT NULL,
  `order_id_005` int DEFAULT NULL,
  `current_stock_005` int NOT NULL,
  `reorder_threshold_005` int NOT NULL,
  `warning_message_005` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `warning_status_005` enum('Open','Resolved') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Open',
  `created_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `resolved_at_005` datetime DEFAULT NULL,
  PRIMARY KEY (`warning_id_005`),
  UNIQUE KEY `uq_low_stock_product_order_005` (`product_id_005`,`order_id_005`),
  KEY `fk_low_stock_order_005` (`order_id_005`),
  KEY `idx_warnings_status_date_005` (`warning_status_005`,`created_at_005`),
  CONSTRAINT `fk_low_stock_order_005` FOREIGN KEY (`order_id_005`) REFERENCES `orders_005` (`order_id_005`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_low_stock_product_005` FOREIGN KEY (`product_id_005`) REFERENCES `products_005` (`product_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_low_stock_current_005` CHECK ((`current_stock_005` >= 0)),
  CONSTRAINT `chk_low_stock_threshold_005` CHECK ((`reorder_threshold_005` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `order_items_005`
--

DROP TABLE IF EXISTS `order_items_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items_005` (
  `order_item_id_005` int NOT NULL AUTO_INCREMENT,
  `order_id_005` int NOT NULL,
  `product_id_005` int NOT NULL,
  `quantity_005` int NOT NULL,
  `unit_price_005` decimal(10,2) NOT NULL,
  `discount_percent_005` decimal(5,2) NOT NULL DEFAULT '0.00',
  `subtotal_005` decimal(12,2) GENERATED ALWAYS AS (round(((`quantity_005` * `unit_price_005`) * (1 - (`discount_percent_005` / 100))),2)) STORED,
  PRIMARY KEY (`order_item_id_005`),
  UNIQUE KEY `uq_order_items_order_product_005` (`order_id_005`,`product_id_005`),
  KEY `fk_order_items_product_005` (`product_id_005`),
  CONSTRAINT `fk_order_items_order_005` FOREIGN KEY (`order_id_005`) REFERENCES `orders_005` (`order_id_005`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_product_005` FOREIGN KEY (`product_id_005`) REFERENCES `products_005` (`product_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_order_items_discount_005` CHECK (((`discount_percent_005` >= 0) and (`discount_percent_005` <= 100))),
  CONSTRAINT `chk_order_items_quantity_005` CHECK ((`quantity_005` > 0)),
  CONSTRAINT `chk_order_items_unit_price_005` CHECK ((`unit_price_005` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `orders_005`
--

DROP TABLE IF EXISTS `orders_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_005` (
  `order_id_005` int NOT NULL AUTO_INCREMENT,
  `order_number_005` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id_005` int NOT NULL,
  `cashier_user_id_005` int DEFAULT NULL,
  `order_date_005` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `order_channel_005` enum('Online','InStore','Phone') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Online',
  `order_status_005` enum('Pending','Paid','Completed','Cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `total_amount_005` decimal(12,2) NOT NULL DEFAULT '0.00',
  `shipping_address_005` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes_005` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id_005`),
  UNIQUE KEY `uq_orders_number_005` (`order_number_005`),
  KEY `fk_orders_cashier_005` (`cashier_user_id_005`),
  KEY `idx_orders_status_date_005` (`order_status_005`,`order_date_005`),
  KEY `idx_orders_customer_date_005` (`customer_id_005`,`order_date_005`),
  CONSTRAINT `fk_orders_cashier_005` FOREIGN KEY (`cashier_user_id_005`) REFERENCES `users_005` (`user_id_005`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_customer_005` FOREIGN KEY (`customer_id_005`) REFERENCES `customers_005` (`customer_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_orders_total_005` CHECK ((`total_amount_005` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_complete_order_inventory_005` AFTER UPDATE ON `orders_005` FOR EACH ROW BEGIN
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_complete_order_points_005` AFTER UPDATE ON `orders_005` FOR EACH ROW BEGIN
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `payments_005`
--

DROP TABLE IF EXISTS `payments_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_005` (
  `payment_id_005` int NOT NULL AUTO_INCREMENT,
  `order_id_005` int NOT NULL,
  `received_by_user_id_005` int DEFAULT NULL,
  `payment_date_005` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `amount_005` decimal(12,2) NOT NULL,
  `payment_method_005` enum('Cash','Card','Mobile','BankTransfer') COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_status_005` enum('Pending','Successful','Failed','Refunded') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `transaction_reference_005` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`payment_id_005`),
  UNIQUE KEY `uq_payments_reference_005` (`transaction_reference_005`),
  KEY `fk_payments_order_005` (`order_id_005`),
  KEY `fk_payments_user_005` (`received_by_user_id_005`),
  KEY `idx_payments_status_date_005` (`payment_status_005`,`payment_date_005`),
  CONSTRAINT `fk_payments_order_005` FOREIGN KEY (`order_id_005`) REFERENCES `orders_005` (`order_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_payments_user_005` FOREIGN KEY (`received_by_user_id_005`) REFERENCES `users_005` (`user_id_005`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_payments_amount_005` CHECK ((`amount_005` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `points_records_005`
--

DROP TABLE IF EXISTS `points_records_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `points_records_005` (
  `points_record_id_005` int NOT NULL AUTO_INCREMENT,
  `customer_id_005` int NOT NULL,
  `order_id_005` int NOT NULL,
  `points_earned_005` int NOT NULL,
  `points_rate_005` int NOT NULL DEFAULT '1',
  `note_005` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`points_record_id_005`),
  UNIQUE KEY `uq_points_records_order_005` (`order_id_005`),
  KEY `fk_points_records_customer_005` (`customer_id_005`),
  CONSTRAINT `fk_points_records_customer_005` FOREIGN KEY (`customer_id_005`) REFERENCES `customers_005` (`customer_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_points_records_order_005` FOREIGN KEY (`order_id_005`) REFERENCES `orders_005` (`order_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_points_records_earned_005` CHECK ((`points_earned_005` >= 0)),
  CONSTRAINT `chk_points_records_rate_005` CHECK ((`points_rate_005` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `product_suppliers_005`
--

DROP TABLE IF EXISTS `product_suppliers_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_suppliers_005` (
  `product_id_005` int NOT NULL,
  `supplier_id_005` int NOT NULL,
  `supplier_product_code_005` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supply_price_005` decimal(10,2) NOT NULL,
  `lead_time_days_005` int NOT NULL DEFAULT '3',
  `is_preferred_005` tinyint(1) NOT NULL DEFAULT '0',
  `last_updated_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id_005`,`supplier_id_005`),
  KEY `fk_product_suppliers_supplier_005` (`supplier_id_005`),
  CONSTRAINT `fk_product_suppliers_product_005` FOREIGN KEY (`product_id_005`) REFERENCES `products_005` (`product_id_005`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_product_suppliers_supplier_005` FOREIGN KEY (`supplier_id_005`) REFERENCES `suppliers_005` (`supplier_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_product_suppliers_lead_time_005` CHECK ((`lead_time_days_005` >= 0)),
  CONSTRAINT `chk_product_suppliers_price_005` CHECK ((`supply_price_005` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `products_005`
--

DROP TABLE IF EXISTS `products_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_005` (
  `product_id_005` int NOT NULL AUTO_INCREMENT,
  `category_id_005` int NOT NULL,
  `sku_005` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_name_005` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description_005` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_price_005` decimal(10,2) NOT NULL,
  `sale_price_005` decimal(10,2) NOT NULL,
  `member_discount_percent_005` decimal(5,2) NOT NULL DEFAULT '0.00',
  `product_status_005` enum('Available','Unavailable','Discontinued') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Available',
  `created_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id_005`),
  UNIQUE KEY `uq_products_sku_005` (`sku_005`),
  KEY `fk_products_category_005` (`category_id_005`),
  KEY `idx_products_status_name_005` (`product_status_005`,`product_name_005`),
  CONSTRAINT `fk_products_category_005` FOREIGN KEY (`category_id_005`) REFERENCES `categories_005` (`category_id_005`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_products_discount_005` CHECK (((`member_discount_percent_005` >= 0) and (`member_discount_percent_005` <= 100))),
  CONSTRAINT `chk_products_purchase_price_005` CHECK ((`purchase_price_005` >= 0)),
  CONSTRAINT `chk_products_sale_price_005` CHECK ((`sale_price_005` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `suppliers_005`
--

DROP TABLE IF EXISTS `suppliers_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers_005` (
  `supplier_id_005` int NOT NULL AUTO_INCREMENT,
  `supplier_name_005` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_name_005` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_005` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_005` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_005` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier_status_005` enum('Active','Inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id_005`),
  UNIQUE KEY `uq_suppliers_name_005` (`supplier_name_005`),
  UNIQUE KEY `uq_suppliers_email_005` (`email_005`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users_005`
--

DROP TABLE IF EXISTS `users_005`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_005` (
  `user_id_005` int NOT NULL AUTO_INCREMENT,
  `username_005` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash_005` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name_005` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_005` enum('Manager','Cashier','InventoryClerk','Customer','Supplier') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active_005` tinyint(1) NOT NULL DEFAULT '1',
  `created_at_005` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id_005`),
  UNIQUE KEY `uq_users_username_005` (`username_005`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `v_cashier_products_005`
--

DROP TABLE IF EXISTS `v_cashier_products_005`;
/*!50001 DROP VIEW IF EXISTS `v_cashier_products_005`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_cashier_products_005` AS SELECT 
 1 AS `product_id_005`,
 1 AS `sku_005`,
 1 AS `product_name_005`,
 1 AS `category_name_005`,
 1 AS `sale_price_005`,
 1 AS `member_discount_percent_005`,
 1 AS `member_price_005`,
 1 AS `stock_quantity_005`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_member_discount_products_005`
--

DROP TABLE IF EXISTS `v_member_discount_products_005`;
/*!50001 DROP VIEW IF EXISTS `v_member_discount_products_005`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_member_discount_products_005` AS SELECT 
 1 AS `product_id_005`,
 1 AS `sku_005`,
 1 AS `product_name_005`,
 1 AS `category_name_005`,
 1 AS `regular_price_005`,
 1 AS `member_discount_percent_005`,
 1 AS `member_price_005`,
 1 AS `stock_quantity_005`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_product_sales_statistics_005`
--

DROP TABLE IF EXISTS `v_product_sales_statistics_005`;
/*!50001 DROP VIEW IF EXISTS `v_product_sales_statistics_005`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_product_sales_statistics_005` AS SELECT 
 1 AS `product_id_005`,
 1 AS `sku_005`,
 1 AS `product_name_005`,
 1 AS `completed_order_count_005`,
 1 AS `total_quantity_sold_005`,
 1 AS `total_sales_amount_005`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_cashier_products_005`
--

/*!50001 DROP VIEW IF EXISTS `v_cashier_products_005`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_cashier_products_005` AS select `p`.`product_id_005` AS `product_id_005`,`p`.`sku_005` AS `sku_005`,`p`.`product_name_005` AS `product_name_005`,`c`.`category_name_005` AS `category_name_005`,`p`.`sale_price_005` AS `sale_price_005`,`p`.`member_discount_percent_005` AS `member_discount_percent_005`,round((`p`.`sale_price_005` * (1 - (`p`.`member_discount_percent_005` / 100))),2) AS `member_price_005`,`i`.`stock_quantity_005` AS `stock_quantity_005` from ((`products_005` `p` join `categories_005` `c` on((`c`.`category_id_005` = `p`.`category_id_005`))) join `inventory_005` `i` on((`i`.`product_id_005` = `p`.`product_id_005`))) where ((`p`.`product_status_005` = 'Available') and (`i`.`stock_quantity_005` > 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_member_discount_products_005`
--

/*!50001 DROP VIEW IF EXISTS `v_member_discount_products_005`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_member_discount_products_005` AS select `p`.`product_id_005` AS `product_id_005`,`p`.`sku_005` AS `sku_005`,`p`.`product_name_005` AS `product_name_005`,`c`.`category_name_005` AS `category_name_005`,`p`.`sale_price_005` AS `regular_price_005`,`p`.`member_discount_percent_005` AS `member_discount_percent_005`,round((`p`.`sale_price_005` * (1 - (`p`.`member_discount_percent_005` / 100))),2) AS `member_price_005`,`i`.`stock_quantity_005` AS `stock_quantity_005` from ((`products_005` `p` join `categories_005` `c` on((`c`.`category_id_005` = `p`.`category_id_005`))) join `inventory_005` `i` on((`i`.`product_id_005` = `p`.`product_id_005`))) where ((`p`.`product_status_005` = 'Available') and (`p`.`member_discount_percent_005` > 0) and (`i`.`stock_quantity_005` > 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_product_sales_statistics_005`
--

/*!50001 DROP VIEW IF EXISTS `v_product_sales_statistics_005`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_product_sales_statistics_005` AS select `p`.`product_id_005` AS `product_id_005`,`p`.`sku_005` AS `sku_005`,`p`.`product_name_005` AS `product_name_005`,count(distinct `o`.`order_id_005`) AS `completed_order_count_005`,sum(`oi`.`quantity_005`) AS `total_quantity_sold_005`,round(sum(`oi`.`subtotal_005`),2) AS `total_sales_amount_005` from ((`products_005` `p` join `order_items_005` `oi` on((`oi`.`product_id_005` = `p`.`product_id_005`))) join `orders_005` `o` on((`o`.`order_id_005` = `oi`.`order_id_005`))) where (`o`.`order_status_005` = 'Completed') group by `p`.`product_id_005`,`p`.`sku_005`,`p`.`product_name_005` order by `total_sales_amount_005` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-09  2:00:01
