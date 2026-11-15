-- =====================================================
-- PalmBridge Retail Co. - SQL Analysis
-- Table: palmbridge_cleaned (495 rows, 22 columns)
-- Source: data/processed/palmbridge_cleaned.csv
-- =====================================================

CREATE DATABASE IF NOT EXISTS palmbridge;
USE palmbridge;

-- Setup checks
SHOW TABLES;
DESCRIBE palmbridge_cleaned;
SELECT COUNT(*) AS row_count FROM palmbridge_cleaned;   -- expected: 495


-- =====================================================
-- Overall and category
-- =====================================================

-- 1. What are the total sales, total profit and profit margin?
SELECT ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) * 100.0 / SUM(sales), 2) AS margin_pct
FROM palmbridge_cleaned;
-- Result: sales 1,610,886.59 | profit -120.65 | margin -0.01%

-- 2. What are the total sales and total profit for each category?
SELECT category,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit
FROM palmbridge_cleaned
GROUP BY category
ORDER BY total_profit DESC;

-- 3. What is the average discount for each category?
SELECT category,
       ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM palmbridge_cleaned
GROUP BY category
ORDER BY avg_discount_pct DESC;


-- =====================================================
-- Regions and segments
-- =====================================================

-- 4. What are the sales, profit and profit margin for each region?
SELECT region,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit,
       ROUND(SUM(profit) * 100.0 / SUM(sales), 2) AS margin_pct
FROM palmbridge_cleaned
GROUP BY region
ORDER BY total_sales DESC;

-- 5. How does each customer segment perform in orders, sales, profit,
--    average order value and average discount?
SELECT customer_segment,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit,
       ROUND(AVG(sales), 0) AS avg_order_value,
       ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM palmbridge_cleaned
GROUP BY customer_segment
ORDER BY total_profit DESC;


-- =====================================================
-- Sub-categories
-- =====================================================

-- 6. Which sub-categories are loss-making?
SELECT sub_category,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit
FROM palmbridge_cleaned
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;
-- Result: 6 sub-categories (Tables, Printers, Desks, Paper, Monitors, Phones)

-- 7. What are the top 10 sub-categories by sales?
SELECT sub_category,
       ROUND(SUM(sales), 2) AS total_sales
FROM palmbridge_cleaned
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 10;


-- =====================================================
-- Discounts
-- =====================================================

-- 8. How do orders, sales, profit, margin and loss-making orders
--    compare across the four discount bands?
SELECT discount_category,
       COUNT(*) AS orders,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit,
       ROUND(SUM(profit) * 100.0 / SUM(sales), 1) AS margin_pct,
       SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_orders
FROM palmbridge_cleaned
GROUP BY discount_category
ORDER BY MIN(discount);

-- 9. Which sub-categories have orders with a 30% or higher discount,
--    and what are their sales and profit?
SELECT sub_category,
       COUNT(*) AS orders,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit
FROM palmbridge_cleaned
WHERE discount >= 0.30
GROUP BY sub_category
ORDER BY total_profit;
-- Result: Tables, Printers, Desks only | 79 orders | profit -83,289

-- 10. What is the total profit from all orders with a discount below 30%?
SELECT ROUND(SUM(profit), 0) AS profit_from_orders_below_30pct
FROM palmbridge_cleaned
WHERE discount < 0.30;
-- Result: +83,168 (cancels out the -83,289 from Q9)


-- =====================================================
-- Loss-making orders and time
-- =====================================================

-- 11. How many orders in each category lose money, and what percentage is that?
SELECT category,
       COUNT(*) AS orders,
       SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_orders,
       ROUND(SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS loss_pct
FROM palmbridge_cleaned
GROUP BY category
ORDER BY loss_pct DESC;

-- 12. What are the yearly sales and profit?
SELECT year,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit
FROM palmbridge_cleaned
GROUP BY year
ORDER BY year;

-- 13. What are the quarterly sales, profit and margin?
SELECT quarter,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit,
       ROUND(SUM(profit) * 100.0 / SUM(sales), 1) AS margin_pct
FROM palmbridge_cleaned
GROUP BY quarter
ORDER BY quarter;


-- =====================================================
-- Region, shipping and worst orders
-- =====================================================

-- 14. What is the profit margin for each region and category combination?
SELECT region,
       category,
       ROUND(SUM(profit) * 100.0 / SUM(sales), 1) AS margin_pct
FROM palmbridge_cleaned
GROUP BY region, category
ORDER BY region, category;

-- 15. What are the average and total shipping costs for each category?
SELECT category,
       ROUND(AVG(shipping_cost), 2) AS avg_shipping,
       ROUND(SUM(shipping_cost), 0) AS total_shipping
FROM palmbridge_cleaned
GROUP BY category;

-- 16. Which 5 orders have the lowest profit?
SELECT order_id,
       sub_category,
       region,
       sales,
       discount,
       profit
FROM palmbridge_cleaned
ORDER BY profit
LIMIT 5;
