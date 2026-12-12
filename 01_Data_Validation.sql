/*
PROJECT: Retail Store Sales Analysis
TOOL: SQLite / DB Browser for SQLite
PURPOSE: Validate imported tables before analysis.

EXPECTED TABLES:
  customers: 500 rows
  orders:    1500 rows

NOTE:
Column names containing spaces must be enclosed in double quotes.
*/

-- 1. Check total records in each table
SELECT COUNT(*) AS total_customer_records
FROM customers;

SELECT COUNT(*) AS total_order_records
FROM orders;

-- 2. Check distinct orders in each table
SELECT COUNT(DISTINCT "Order ID") AS distinct_customer_orders
FROM customers;

SELECT COUNT(DISTINCT "Order ID") AS distinct_orders_in_order_details
FROM orders;

-- 3. Check whether customer table has duplicate Order IDs
SELECT
    "Order ID",
    COUNT(*) AS occurrences
FROM customers
GROUP BY "Order ID"
HAVING COUNT(*) > 1;

-- 4. Check whether any order records lack a matching customer record
SELECT COUNT(*) AS unmatched_order_records
FROM orders AS o
LEFT JOIN customers AS c
    ON o."Order ID" = c."Order ID"
WHERE c."Order ID" IS NULL;

-- 5. Check whether any customer orders lack matching order details
SELECT COUNT(*) AS customers_without_order_details
FROM customers AS c
LEFT JOIN orders AS o
    ON c."Order ID" = o."Order ID"
WHERE o."Order ID" IS NULL;

-- 6. Check missing values in important fields
SELECT
    SUM(CASE WHEN "Order ID" IS NULL OR TRIM("Order ID") = '' THEN 1 ELSE 0 END) AS missing_order_ids,
    SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END) AS missing_amounts,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS missing_profits,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantities
FROM orders;

SELECT
    SUM(CASE WHEN "Order ID" IS NULL OR TRIM("Order ID") = '' THEN 1 ELSE 0 END) AS missing_order_ids,
    SUM(CASE WHEN "Order Date" IS NULL OR TRIM("Order Date") = '' THEN 1 ELSE 0 END) AS missing_order_dates,
    SUM(CASE WHEN State IS NULL OR TRIM(State) = '' THEN 1 ELSE 0 END) AS missing_states,
    SUM(CASE WHEN City IS NULL OR TRIM(City) = '' THEN 1 ELSE 0 END) AS missing_cities
FROM customers;
