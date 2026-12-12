/*
SECTION 03: CATEGORY AND SUB-CATEGORY PERFORMANCE
Business questions:
  - Which category generates the highest sales?
  - Which category generates the highest profit?
  - Which sub-categories are underperforming?
*/

-- 1. Category-wise sales, profit, quantity and margin
SELECT
    Category,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity,
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS profit_margin_pct
FROM orders
GROUP BY Category
ORDER BY total_sales DESC;

-- 2. Sub-category performance
SELECT
    Category,
    "Sub-Category",
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity,
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS profit_margin_pct
FROM orders
GROUP BY Category, "Sub-Category"
ORDER BY total_profit DESC;

-- 3. Loss-making sub-categories
SELECT
    Category,
    "Sub-Category",
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit
FROM orders
GROUP BY Category, "Sub-Category"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;
