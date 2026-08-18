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
