/*
=========================================================
RETAIL STORE SALES ANALYSIS
Database: SQLite
Tool: DB Browser for SQLite

Tables:
  customers
  orders

Join key:
  Order ID

Run sections individually while learning. In DB Browser,
you can select a query/section and click Execute SQL.
=========================================================
*/

-- SECTION 01: DATA VALIDATION
SELECT COUNT(*) AS total_customer_records FROM customers;
SELECT COUNT(*) AS total_order_records FROM orders;

SELECT COUNT(DISTINCT "Order ID") AS distinct_customer_orders
FROM customers;

SELECT COUNT(DISTINCT "Order ID") AS distinct_orders_in_order_details
FROM orders;

SELECT "Order ID", COUNT(*) AS occurrences
FROM customers
GROUP BY "Order ID"
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS unmatched_order_records
FROM orders AS o
LEFT JOIN customers AS c
    ON o."Order ID" = c."Order ID"
WHERE c."Order ID" IS NULL;


-- SECTION 02: OVERALL BUSINESS PERFORMANCE
SELECT
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity,
    COUNT(DISTINCT "Order ID") AS total_orders
FROM orders;

SELECT
    ROUND(100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0), 2)
        AS overall_profit_margin_pct
FROM orders;


-- SECTION 03: CATEGORY PERFORMANCE
SELECT
    Category,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity,
    ROUND(100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0), 2)
        AS profit_margin_pct
FROM orders
GROUP BY Category
ORDER BY total_sales DESC;


-- SECTION 04: SUB-CATEGORY PERFORMANCE
SELECT
    Category,
    "Sub-Category",
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0), 2)
        AS profit_margin_pct
FROM orders
GROUP BY Category, "Sub-Category"
ORDER BY total_profit DESC;


-- SECTION 05: STATE PERFORMANCE
SELECT
    c.State,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit,
    ROUND(100.0 * SUM(o.Profit) / NULLIF(SUM(o.Amount), 0), 2)
        AS profit_margin_pct
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State
ORDER BY total_sales DESC;


-- SECTION 06: CITY PERFORMANCE
SELECT
    c.State,
    c.City,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State, c.City
ORDER BY total_sales DESC;


-- SECTION 07: PAYMENT MODE PERFORMANCE
SELECT
    PaymentMode,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity
FROM orders
GROUP BY PaymentMode
ORDER BY total_sales DESC;


-- SECTION 08: LOSS-MAKING SUB-CATEGORIES
SELECT
    Category,
    "Sub-Category",
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit
FROM orders
GROUP BY Category, "Sub-Category"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


-- SECTION 09: TOP 10 CUSTOMERS
SELECT
    c.CustomerName,
    COUNT(DISTINCT c."Order ID") AS total_orders,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.CustomerName
ORDER BY total_sales DESC
LIMIT 10;
