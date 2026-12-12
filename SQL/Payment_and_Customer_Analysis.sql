
/*
=========================================================
SECTION 06: PAYMENT MODE AND CUSTOMER ANALYSIS

Business Questions:
  - Which payment mode contributes the most sales?
  - Which customers have the highest order value?

Tables:
  Customer Details
  Order Details

Join Key: Order ID
=========================================================
*/

-- 1. PAYMENT MODE PERFORMANCE

SELECT
    PaymentMode,
    COUNT(*) AS order_line_records,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity
FROM "Order Details"
GROUP BY PaymentMode
ORDER BY total_sales DESC;


-- 2. CUSTOMER-LEVEL SALES AND PROFIT

SELECT
    c.CustomerName,
    COUNT(DISTINCT c."Order ID") AS total_orders,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM "Customer Details" AS c
INNER JOIN "Order Details" AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.CustomerName
ORDER BY total_sales DESC;


-- 3. TOP 10 CUSTOMERS BY SALES

SELECT
    c.CustomerName,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM "Customer Details" AS c
INNER JOIN "Order Details" AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.CustomerName
ORDER BY total_sales DESC
LIMIT 10;
