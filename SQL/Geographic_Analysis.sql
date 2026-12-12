
/*
=========================================================
SECTION 04: STATE AND CITY PERFORMANCE

The Customer Details table contains geographic information.
The Order Details table contains sales and profit measures.

Join Key: Order ID
=========================================================
*/

-- 1. STATE-WISE SALES AND PROFIT

SELECT
    c.State,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit,
    SUM(o.Quantity) AS total_quantity
FROM "Customer Details" AS c
INNER JOIN "Order Details" AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State
ORDER BY total_sales DESC;


-- 2. STATE-WISE PROFIT MARGIN

SELECT
    c.State,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit,
    ROUND(
        100.0 * SUM(o.Profit) /
        NULLIF(SUM(o.Amount), 0),
        2
    ) AS profit_margin_pct
FROM "Customer Details" AS c
INNER JOIN "Order Details" AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State
ORDER BY profit_margin_pct DESC;


-- 3. CITY-WISE SALES AND PROFIT

SELECT
    c.State,
    c.City,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit,
    ROUND(
        100.0 * SUM(o.Profit) /
        NULLIF(SUM(o.Amount), 0),
        2
    ) AS profit_margin_pct
FROM "Customer Details" AS c
INNER JOIN "Order Details" AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State, c.City
ORDER BY total_sales DESC;


-- 4. STATES WITH AN OVERALL LOSS

SELECT
    c.State,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM "Customer Details" AS c
INNER JOIN "Order Details" AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.State
HAVING SUM(o.Profit) < 0
ORDER BY total_profit ASC;
