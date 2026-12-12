
/*
=========================================================
SECTION 02: OVERALL BUSINESS PERFORMANCE

Business Questions:
  - What are total sales, profit and quantity?
  - How many unique orders are present?
  - What is the overall profit margin?
  - What is the average order value?
  - What is the average profit per order?

Table: Order Details
=========================================================
*/

-- 1. OVERALL BUSINESS KPIs

SELECT
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity,
    COUNT(DISTINCT "Order ID") AS total_orders
FROM "Order Details";


-- 2. OVERALL PROFIT MARGIN

SELECT
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS overall_profit_margin_pct
FROM "Order Details";


-- 3. AVERAGE ORDER VALUE (AOV)

-- First aggregate line items to order level,
-- then calculate the average.

WITH order_totals AS (
    SELECT
        "Order ID",
        SUM(Amount) AS order_sales
    FROM "Order Details"
    GROUP BY "Order ID"
)
SELECT
    ROUND(AVG(order_sales), 2) AS average_order_value
FROM order_totals;


-- 4. AVERAGE PROFIT PER ORDER

WITH order_profit AS (
    SELECT
        "Order ID",
        SUM(Profit) AS order_profit
    FROM "Order Details"
    GROUP BY "Order ID"
)
SELECT
    ROUND(AVG(order_profit), 2) AS average_profit_per_order
FROM order_profit;
