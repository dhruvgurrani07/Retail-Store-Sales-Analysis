/*
SECTION 05: PROFITABILITY ANALYSIS
Focus:
  - Profit margin by category and state
  - Loss-making order lines
  - Orders with an overall loss

Profit margin formula:
  Total Profit / Total Sales * 100

Always calculate margin from aggregated profit and sales,
rather than averaging individual row-level margins.
*/

-- 1. Overall profit margin
SELECT
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS overall_profit_margin_pct
FROM orders;

-- 2. Category-wise profitability
SELECT
    Category,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS profit_margin_pct
FROM orders
GROUP BY Category
ORDER BY profit_margin_pct DESC;

-- 3. Negative-profit order lines
SELECT
    "Order ID",
    Category,
    "Sub-Category",
    Amount,
    Profit
FROM orders
WHERE Profit < 0
ORDER BY Profit ASC;

-- 4. Orders with negative total profit
SELECT
    "Order ID",
    SUM(Amount) AS order_sales,
    SUM(Profit) AS order_profit
FROM orders
GROUP BY "Order ID"
HAVING SUM(Profit) < 0
ORDER BY order_profit ASC;
