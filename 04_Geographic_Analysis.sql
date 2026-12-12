/*
SECTION 04: STATE AND CITY PERFORMANCE
The customers table contains the geographic information.
The orders table contains sales and profit measures.
Join them using Order ID.
*/

-- 1. State-wise sales and profit
SELECT
    c.State,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit,
    SUM(o.Quantity) AS total_quantity
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State
ORDER BY total_sales DESC;

-- 2. State-wise profit margin
SELECT
    c.State,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit,
    ROUND(
        100.0 * SUM(o.Profit) / NULLIF(SUM(o.Amount), 0),
        2
    ) AS profit_margin_pct
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State
ORDER BY profit_margin_pct DESC;

-- 3. City-wise sales and profit
SELECT
    c.State,
    c.City,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit,
    ROUND(
        100.0 * SUM(o.Profit) / NULLIF(SUM(o.Amount), 0),
        2
    ) AS profit_margin_pct
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State, c.City
ORDER BY total_sales DESC;

-- 4. States with an overall loss
SELECT
    c.State,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State
HAVING SUM(o.Profit) < 0
ORDER BY total_profit ASC;
