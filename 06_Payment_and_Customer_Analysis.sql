/*
SECTION 06: PAYMENT MODE AND CUSTOMER ANALYSIS
Business questions:
  - Which payment mode contributes the most sales?
  - Which customers have the highest order value?
*/

-- 1. Payment mode performance
SELECT
    PaymentMode,
    COUNT(*) AS order_line_records,
    SUM(Amount) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Quantity) AS total_quantity
FROM orders
GROUP BY PaymentMode
ORDER BY total_sales DESC;

-- 2. Customer-level sales and profit
SELECT
    c.CustomerName,
    COUNT(DISTINCT c."Order ID") AS total_orders,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.CustomerName
ORDER BY total_sales DESC;

-- 3. Top 10 customers by sales
SELECT
    c.CustomerName,
    SUM(o.Amount) AS total_sales,
    SUM(o.Profit) AS total_profit
FROM customers AS c
INNER JOIN orders AS o
    ON c."Order ID" = o."Order ID"
GROUP BY c.CustomerName
ORDER BY total_sales DESC
LIMIT 10;
