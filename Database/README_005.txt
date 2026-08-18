ONLINE STORE DATABASE PROJECT - STUDENT SUFFIX 005
==================================================

Database: MySQL 8.0+
Database name: online_store_005

RECOMMENDED EXECUTION ORDER IN MYSQL WORKBENCH
----------------------------------------------
1. 01_create_database_005.sql
2. 02_create_tables_005.sql
3. 03_insert_sample_data_005.sql
4. 04_create_views_005.sql
5. 05_create_triggers_005.sql
6. 06_create_indexes_005.sql
7. 08_single_table_queries_005.sql
8. 09_complex_queries_005.sql
9. 10_test_triggers_005.sql
10. 11_verify_database_005.sql

The file 07_crud_operations_005.sql contains safe demonstration transactions
that end with ROLLBACK, so the sample database remains unchanged.

The file 00_install_all_005.sql combines the main creation scripts into one
Workbench-friendly installation file. You can use either the separate files
or this combined file, but keep the separate files for the report and submission.

IMPORTANT:
online_store_structure_only_005.sql is only a placeholder now. Replace it after
the database is complete by exporting "Dump Structure Only" in MySQL Workbench.

MYSQL WORKBENCH EXPORT PATH
---------------------------
Server -> Data Export -> select online_store_005
-> Export to Self-Contained File
-> choose "Dump Structure Only"
-> Start Export

The structure-only export must contain tables, keys, constraints, views,
triggers, and indexes, but no INSERT statements or actual records.
