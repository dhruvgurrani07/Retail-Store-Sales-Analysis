
/*
=========================================================
PROJECT: Retail Store Sales Analysis
TOOL: SQLite / DB Browser for SQLite

PURPOSE:
Validate imported tables before analysis.

TABLES:
  Customer Details
  Order Details

EXPECTED RECORDS:
  Customer Details: 500 rows
  Order Details:   1500 rows

JOIN KEY:
  Order ID
=========================================================
*/

-- 1. CHECK TOTAL RECORDS IN EACH TABLE

SELECT COUNT(*) AS total_customer_records
FROM "Customer Details";

SELECT COUNT(*) AS total_order_records
FROM "Order Details";


-- 2. CHECK DISTINCT ORDERS IN EACH TABLE

SELECT COUNT(DISTINCT "Order ID") AS distinct_customer_orders
FROM "Customer Details";

SELECT COUNT(DISTINCT "Order ID") AS distinct_orders_in_order_details
FROM "Order Details";


-- 3. CHECK DUPLICATE ORDER IDs IN CUSTOMER TABLE

SELECT
    "Order ID",
    COUNT(*) AS occurrences
FROM "Customer Details"
GROUP BY "Order ID"
HAVING COUNT(*) > 1;


-- 4. CHECK UNMATCHED ORDER RECORDS

SELECT COUNT(*) AS unmatched_order_records
FROM "Order Details" AS o
LEFT JOIN "Customer Details" AS c
    ON o."Order ID" = c."Order ID"
WHERE c."Order ID" IS NULL;


-- 5. CHECK CUSTOMERS WITHOUT ORDER DETAILS

SELECT COUNT(*) AS customers_without_order_details
FROM "Customer Details" AS c
LEFT JOIN "Order Details" AS o
    ON c."Order ID" = o."Order ID"
WHERE o."Order ID" IS NULL;


-- 6. CHECK MISSING VALUES IN ORDER DETAILS

SELECT
    SUM(CASE
        WHEN "Order ID" IS NULL OR TRIM("Order ID") = ''
        THEN 1 ELSE 0
    END) AS missing_order_ids,

    SUM(CASE
        WHEN Amount IS NULL
        THEN 1 ELSE 0
    END) AS missing_amounts,

    SUM(CASE
        WHEN Profit IS NULL
        THEN 1 ELSE 0
    END) AS missing_profits,

    SUM(CASE
        WHEN Quantity IS NULL
        THEN 1 ELSE 0
    END) AS missing_quantities

FROM "Order Details";


-- 7. CHECK MISSING VALUES IN CUSTOMER DETAILS

SELECT
    SUM(CASE
        WHEN "Order ID" IS NULL OR TRIM("Order ID") = ''
        THEN 1 ELSE 0
    END) AS missing_order_ids,

    SUM(CASE
        WHEN "Order Date" IS NULL OR TRIM("Order Date") = ''
        THEN 1 ELSE 0
    END) AS missing_order_dates,

    SUM(CASE
        WHEN State IS NULL OR TRIM(State) = ''
        THEN 1 ELSE 0
    END) AS missing_states,

    SUM(CASE
        WHEN City IS NULL OR TRIM(City) = ''
        THEN 1 ELSE 0
    END) AS missing_cities

FROM "Customer Details";
