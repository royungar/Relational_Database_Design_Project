-- ============================================================
-- mysql_import.sql
-- Optional script for Tasks 9 & 10: MySQL CSV Import via SQL
--
-- Description:
-- This script simulates the manual import of two CSV files
-- into MySQL using SQL statements (instead of phpMyAdmin GUI).
--
-- It performs the following:
-- - Creates two databases: STAFF_LOCATIONS and coffee_shop_products
-- - Defines two tables based on the structure of the exported views
-- - Loads the corresponding CSV files into the tables using 
--   LOAD DATA LOCAL INFILE (ensure LOCAL is enabled in your MySQL client)
--
-- Prerequisites:
-- - CSV files must be located on the MySQL client machine
-- - MySQL user must have FILE privilege
-- - LOCAL must be allowed by client and server
--
-- Files:
-- - staff_locations_view.csv
-- - product_info_m-view.csv
-- ============================================================

-- ======================
-- Task 9: Staff Locations
-- ======================

CREATE DATABASE IF NOT EXISTS STAFF_LOCATIONS;
USE STAFF_LOCATIONS;

DROP TABLE IF EXISTS staff_locations_view;

CREATE TABLE staff_locations_view (
    staff_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    location VARCHAR(10)
);

-- Import staff_locations_view.csv into the new table
LOAD DATA LOCAL INFILE 'staff_locations_view.csv'
INTO TABLE staff_locations_view
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- ============================
-- Task 10: Product Info Export
-- ============================

CREATE DATABASE IF NOT EXISTS coffee_shop_products;
USE coffee_shop_products;

DROP TABLE IF EXISTS product_info_m_view;

CREATE TABLE product_info_m_view (
    product_name VARCHAR(100),
    description VARCHAR(250),
    product_category VARCHAR(50)
);

-- Import product_info_m-view.csv into the new table
LOAD DATA LOCAL INFILE 'product_info_m-view.csv'
INTO TABLE product_info_m_view
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;