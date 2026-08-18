-- =========================================================
-- File: create_gui_connection_user_005.sql
-- Purpose: Create a MySQL user for the Python GUI connection
-- Database: online_store_005
-- Student suffix: 005
-- =========================================================

-- Create the GUI user if it does not already exist.
CREATE USER IF NOT EXISTS 'store_gui_005'@'localhost'
IDENTIFIED BY 'Gui@005123';

-- If the user already exists, make sure the password is correct.
ALTER USER 'store_gui_005'@'localhost'
IDENTIFIED BY 'Gui@005123';

-- Give this user permission to use only the online_store_005 database.
GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE, SHOW VIEW, TRIGGER
ON online_store_005.*
TO 'store_gui_005'@'localhost';

-- Apply the permission changes.
FLUSH PRIVILEGES;

-- Test that the user exists.
SELECT
    user AS mysql_user_005,
    host AS mysql_host_005
FROM mysql.user
WHERE user = 'store_gui_005';
