-- ============================================
-- PROJECT: RETAIL SALES ANALYTICS
-- TOOL: MySQL Workbench
-- DATASET: Superstore Sales Dataset
-- TOTAL RECORDS: 9694
-- OBJECTIVE:
-- Analyze sales, profit, customers, products,
-- regions and discount impact.
-- ============================================

CREATE DATABASE IF NOT EXISTS Retail_Sales_DB;
USE Retail_Sales_DB;
-- SAMPLE DATA PREVIEW
SELECT *
FROM `sample - superstore`
LIMIT 10;
SELECT COUNT(*) AS Total_Records
FROM `sample - superstore`;
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM `sample - superstore`
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    Category,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM `sample - superstore`
GROUP BY Category
ORDER BY Total_Profit DESC;
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM `sample - superstore`
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM `sample - superstore`
GROUP BY Segment
ORDER BY Total_Sales DESC;
SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM `sample - superstore`
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    Region,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM `sample - superstore`
GROUP BY Region
ORDER BY Total_Profit DESC;
SELECT
    DATE_FORMAT(STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM `sample - superstore`
GROUP BY Month
ORDER BY Month;
SELECT
    Discount,
    ROUND(AVG(Profit), 2) AS Average_Profit,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM `sample - superstore`
GROUP BY Discount
ORDER BY Discount;
SELECT
    `Product Name`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM `sample - superstore`
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;
SELECT
    `Sub-Category`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM `sample - superstore`
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;
SELECT
    `Customer Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM `sample - superstore`
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;
-- 12. TABLE STRUCTURE
DESCRIBE `sample - superstore`;
USE Retail_Sales_DB;

SELECT COUNT(*) AS Total_Records
FROM orders_full;
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(`Row ID`) AS Non_Null_Row_ID,
    COUNT(DISTINCT `Row ID`) AS Unique_Row_ID
FROM orders_full;
SELECT
    MIN(`Row ID`) AS First_ID,
    MAX(`Row ID`) AS Last_ID
FROM orders_full;
SELECT COUNT(*) AS Total_Rows
FROM orders_full;
SELECT
    COUNT(DISTINCT `Row ID`) AS Unique_IDs,
    COUNT(*) - COUNT(DISTINCT `Row ID`) AS Duplicate_Rows
FROM orders_full;
SELECT `Row ID`
FROM orders_full
ORDER BY `Row ID`;
SELECT COUNT(*) AS Total_Rows
FROM orders_full;
SELECT
    COUNT(*) AS Total,
    MIN(`Row ID`) AS First_ID,
    MAX(`Row ID`) AS Last_ID
FROM orders_full;
SELECT COUNT(*) AS Missing_IDs
FROM (
    SELECT 1 AS ID
    UNION ALL
    SELECT 2
) AS temp;
SELECT n.id AS Missing_Row_ID
FROM (
    SELECT 1 AS id
    UNION ALL
    SELECT 2
) AS temp
CROSS JOIN (
    SELECT 1 AS id
) AS x;
WITH RECURSIVE numbers AS (
    SELECT 1 AS id
    UNION ALL
    SELECT id + 1
    FROM numbers
    WHERE id < 9994
)
SELECT numbers.id AS Missing_Row_ID
FROM numbers
LEFT JOIN orders_full
    ON numbers.id = orders_full.`Row ID`
WHERE orders_full.`Row ID` IS NULL;
SET SESSION cte_max_recursion_depth = 10000;
WITH RECURSIVE numbers AS (
    SELECT 1 AS id
    UNION ALL
    SELECT id + 1
    FROM numbers
    WHERE id < 9994
)
SELECT numbers.id AS Missing_Row_ID
FROM numbers
LEFT JOIN orders_full
    ON numbers.id = orders_full.`Row ID`
WHERE orders_full.`Row ID` IS NULL;
DESCRIBE sample_superstore_test;
SELECT `Row ID`, `Product Name`, `Sales`, `Quantity`, `Profit`
FROM sample_superstore_test
LIMIT 5;
SELECT COUNT(*) AS Total_Records
FROM sample_superstore_test;
ALTER TABLE sample_superstore_test
MODIFY COLUMN Sales VARCHAR(50);
SHOW WARNINGS;
SELECT COUNT(*) AS Total_Records
FROM sample_superstore_test;
DESCRIBE sample_superstore_test;
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Sales) AS Sales_Values,
    COUNT(`Row ID`) AS Row_ID_Values
FROM sample_superstore_test;
SELECT *
FROM sample_superstore_test
WHERE `Row ID` = 33;
SELECT *
FROM orders_full
WHERE `Row ID` = 33;
SELECT
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales
FROM orders_full;
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT `Order ID`) AS Unique_Orders
FROM orders_full;
SELECT *
FROM orders_full
WHERE `Row ID` IN (33, 77, 106);
SELECT COUNT(*) AS Total_Rows
FROM orders_full;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = ON;
SHOW VARIABLES LIKE 'local_infile';
SHOW SESSION VARIABLES LIKE 'local_infile';
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT COUNT(*) AS Total_Rows
FROM orders_full;
SHOW COLUMNS FROM orders_full;
CREATE TABLE orders_test LIKE orders_full;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sample - Superstore.csv'
INTO TABLE orders_test
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
TRUNCATE TABLE orders_test;
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sample - Superstore.csv'
INTO TABLE orders_test
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT COUNT(*) AS Total_Rows
FROM orders_test;
SELECT
    COUNT(*) AS Total_Rows,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_test;
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    Category,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_test
GROUP BY Category
ORDER BY Total_Profit DESC;
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY Category
ORDER BY Total_Sales DESC;

USE Retail_Sales_DB;

-- 1. Total Records, Sales and Profit
SELECT
    COUNT(*) AS Total_Records,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_test;

-- 2. Region-wise Sales
SELECT Region, ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 3. Category-wise Profit
SELECT Category, ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_test
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 4. Category-wise Sales
SELECT Category, ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 5. Customer Segment Sales
SELECT Segment, ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 6. Top 10 Best-Selling Products
SELECT `Product Name`,
       ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- 7. Region-wise Profit
SELECT Region, ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_test
GROUP BY Region
ORDER BY Total_Profit DESC;

-- 8. Monthly Sales Trend
SELECT
    DATE_FORMAT(
        STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m'
    ) AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY Month
ORDER BY Month;

-- 9. Discount vs Average Profit
SELECT
    Discount,
    ROUND(AVG(Profit), 2) AS Average_Profit,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY Discount
ORDER BY Discount;

-- 10. Top 10 Loss-Making Products
SELECT `Product Name`,
       ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_test
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;

-- 11. Sub-Category-wise Profit
SELECT
    `Sub-Category`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders_test
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;

-- 12. Top 10 Customers
SELECT
    `Customer Name`,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders_test
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- 13. Table Structure
DESCRIBE orders_test;
