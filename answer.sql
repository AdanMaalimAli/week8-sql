# MySQL Database Backup Assignment

-- ==========================================
-- QUESTION 1: Creating a Complete Database Backup
-- ==========================================

-- Command to back up the sales database:
-- Run this command in your system terminal, NOT inside MySQL Workbench's SQL editor.

-- mysqldump -u root -p sales > sales_backup.sql

-- Explanation:
-- mysqldump is a MySQL utility used to export database structures and data.
-- -u root specifies the MySQL username.
-- -p prompts the user to enter their password.
-- sales specifies the database to back up.
-- > sales_backup.sql saves the backup into an SQL file.

-- Importance:
-- Regular backups protect against accidental deletion, hardware failure,
-- data corruption, and unexpected system failures.


-- ==========================================
-- QUESTION 2: Backing Up All Databases
-- ==========================================

-- Command to back up every database on the MySQL server:
-- Run this command in your system terminal.

-- mysqldump -u root -p --all-databases > all_databases_backup.sql

-- Explanation:
-- mysqldump exports database structures and data.
-- -u root specifies the MySQL username.
-- -p prompts for the database password.
-- --all-databases exports all databases on the server.
-- > all_databases_backup.sql saves the backup in a file.

-- Importance:
-- Backing up all databases before migration ensures that all database
-- structures and records are preserved. It helps prevent data loss
-- and makes it easier to restore databases on the new server.


-- ==========================================
-- QUESTION 3: Creating a Data-Only Backup
-- ==========================================

-- Command to back up only the data in the sales database:

-- mysqldump -u root -p --no-create-info sales > sales_data_backup.sql

-- Explanation:
-- --no-create-info excludes CREATE TABLE statements.
-- It exports the records (INSERT statements) without table definitions.
-- sales specifies the database.
-- > sales_data_backup.sql saves the data-only backup.

-- Note:
-- The destination database must already contain compatible tables
-- before importing this data-only backup.