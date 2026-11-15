-- =====================================================
-- PalmBridge Retail Co. - Create database and table
-- Run this first, then import data/processed/palmbridge_cleaned.csv
-- into palmbridge_cleaned (Workbench: Table Data Import Wizard ->
-- "Use existing table" -> tick "Truncate table before import").
-- Then run palmbridge_analysis.sql
-- =====================================================

CREATE DATABASE IF NOT EXISTS palmbridge;
USE palmbridge;

CREATE TABLE palmbridge_cleaned (
    order_id          VARCHAR(20),
    order_date        DATE,
    ship_date         DATE,
    customer_segment  VARCHAR(20),
    region            VARCHAR(20),
    state             VARCHAR(30),
    category          VARCHAR(30),
    sub_category      VARCHAR(30),
    quantity          INT,
    sales             DECIMAL(12,2),
    discount          DECIMAL(4,2),
    discounted_sales  DECIMAL(12,2),
    shipping_cost     DECIMAL(10,2),
    profit            DECIMAL(12,2),
    `year`            INT,
    `month`           INT,
    month_name        VARCHAR(15),
    `quarter`         INT,
    weekday           VARCHAR(15),
    shipping_days     INT,
    profit_status     VARCHAR(15),
    discount_category VARCHAR(20)
);

-- Check after importing (expected: 495)
SELECT COUNT(*) AS row_count FROM palmbridge_cleaned;
