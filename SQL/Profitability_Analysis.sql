
/*
=========================================================
SECTION 05: PROFITABILITY ANALYSIS

Focus:
  - Overall profit margin
  - Profit margin by category
  - Loss-making order lines
  - Orders with an overall loss

Table: Order Details

Profit Margin Formula:
  Total Profit / Total Sales * 100

Always calculate margin from aggregated profit and sales,
rather than averaging individual row-level margins.
=========================================================
*/

-- 1. OVERALL PROFIT MARGIN

SELECT
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS overall_profit_margin_pct
FROM "Order Details";


-- 2. CATEGORY-WISE PROFITABILITY

SELECT
    Category,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS profit_margin_pct
FROM "Order Details"
GROUP BY Category
ORDER BY profit_margin_pct DESC;


-- 3. NEGATIVE-PROFIT ORDER LINES

SELECT
    "Order ID",
    Category,
    "Sub-Category",
    Amount,
    Profit
FROM "Order Details"
WHERE Profit < 0
ORDER BY Profit ASC;


-- 4. ORDERS WITH NEGATIVE TOTAL PROFIT

SELECT
    "Order ID",
    SUM(Amount) AS order_sales,
    SUM(Profit) AS order_profit
FROM "Order Details"
GROUP BY "Order ID"
HAVING SUM(Profit) < 0
ORDER BY order_profit ASC;
