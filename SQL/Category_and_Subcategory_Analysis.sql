
/*
=========================================================
SECTION 03: CATEGORY AND SUB-CATEGORY PERFORMANCE

Business Questions:
  - Which category generates the highest sales?
  - Which category generates the highest profit?
  - Which sub-categories are underperforming?

Table: Order Details
=========================================================
*/

-- 1. CATEGORY-WISE SALES, PROFIT, QUANTITY AND MARGIN

SELECT
    Category,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity,
    ROUND(
        100.0 * SUM(Profit) / NULLIF(SUM(Amount), 0),
        2
    ) AS profit_margin_pct
FROM "Order Details"
GROUP BY Category
ORDER BY total_sales DESC;


-- 2. SUB-CATEGORY PERFORMANCE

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
FROM "Order Details"
GROUP BY Category, "Sub-Category"
ORDER BY total_profit DESC;


-- 3. LOSS-MAKING SUB-CATEGORIES

SELECT
    Category,
    "Sub-Category",
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit
FROM "Order Details"
GROUP BY Category, "Sub-Category"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;
