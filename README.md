# Retail Store Sales Analysis

An end-to-end retail sales analysis project using **Microsoft Excel, SQL (SQLite), and Power BI** to evaluate business performance, profitability, customer behaviour, and regional sales trends.

## Project Overview

This project focuses on analysing retail transaction data to understand sales performance and identify meaningful business insights.

Using Excel and SQL, the project explores product categories, sub-categories, customer purchasing patterns, payment methods, and geographical performance.

The objective is to transform raw sales data into meaningful insights that can support better business decisions.

## Project Objectives

- Analyse overall sales, profit, and quantity performance.
- Identify top-performing product categories and sub-categories.
- Evaluate state-wise and city-wise sales performance.
- Analyse profit margins and identify loss-making transactions.
- Understand sales contribution by payment mode.
- Identify top-performing customers.
- Calculate key business KPIs, including Average Order Value (AOV) and profit margin.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, preparation, PivotTables, KPI calculations, and analysis |
| SQL (SQLite) | Data validation, table joins, aggregations, and business analysis |
| DB Browser for SQLite | Database management and SQL query execution |
| Power BI | Interactive dashboards and data visualization |

## Dataset Description

The project uses two datasets:

**1. Customer Details**
- Order ID
- Order Date
- CustomerName
- State
- City

**2. Order Details**
- Order ID
- Amount
- Profit
- Quantity
- Category
- Sub-Category
- PaymentMode

### Dataset Summary

| Metric | Records |
|---|---:|
| Customer Records | 500 |
| Order Detail Records | 1,500 |
| Unique Orders | 500 |
| Combined Sales Records | 1,500 |

**Data Period:** January 2018 – December 2018

## Excel Analysis

Excel was used for data preparation, exploration, and business analysis.

Key activities:

- Organizing customer and order datasets.
- Combining customer and order information using Order ID.
- Creating calculated business KPIs.
- Building PivotTables for category and state-wise analysis.
- Analysing sales, profit, and quantity distribution.
- Calculating overall and state-wise profit margins.

### Excel Worksheets

| Worksheet | Description |
|---|---|
| tbl_Orders | Order-level transaction data |
| tbl_Customers | Customer and geographical information |
| Sales_Data | Combined customer and order dataset |
| Project_Analysis | Overall business KPIs |
| Category_Analysis | Category-wise sales, profit, and quantity |
| State-wise Analysis | Geographical sales and profitability |

## SQL Analysis

SQL was used to validate datasets, perform table joins, calculate business metrics, and answer business-related questions using SQLite.

The SQL folder contains a master analysis script and six individual analytical scripts.

### Master SQL Analysis

The `Master_Sales_Analysis.sql` file combines nine analytical sections:

| Section | Analysis |
|---|---|
| 01 | Data Validation |
| 02 | Overall Business Performance |
| 03 | Category Performance |
| 04 | Sub-Category Performance |
| 05 | State Performance |
| 06 | City Performance |
| 07 | Payment Mode Performance |
| 08 | Loss-Making Sub-Categories |
| 09 | Top 10 Customers |

### Individual SQL Analysis Files

| File | Description |
|---|---|
| 01_Data_Validation.sql | Record counts, duplicate checks, unmatched records, and missing values |
| 02_Overall_Business_Analysis.sql | Overall KPIs, profit margin, AOV, and average profit per order |
| 03_Category_and_Subcategory_Analysis.sql | Category and sub-category performance and loss-making categories |
| 04_Geographic_Analysis.sql | State-wise and city-wise sales, profit, and profitability |
| 05_Profitability_Analysis.sql | Overall margin, category profitability, negative-profit order lines, and loss-making orders |
| 06_Payment_and_Customer_Analysis.sql | Payment mode performance, customer-level analysis, and top 10 customers |

### SQL Concepts & Techniques Used

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (SUM, COUNT, AVG)
- DISTINCT
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- CASE WHEN
- NULLIF and ROUND
- Data validation and duplicate checks

**Database:** SQLite

**Tables:** `customers` and `orders`

**Join Key:** `Order ID`

## 📈 Key Business Metrics

The following KPIs were calculated using the Excel analysis:

| KPI | Result |
|---|---:|
| Total Sales | ₹4,37,771 |
| Total Profit | ₹36,963 |
| Total Quantity Sold | 5,615 |
| Unique Orders | 500 |
| Overall Profit Margin | 8.44% |

## 🔍 Key Business Findings

Based on the Excel analysis:

- **Highest Sales Category:** Electronics generated ₹1,66,267 in sales.
- **Highest Profit Category:** Clothing generated ₹13,325 in profit.
- **Top Sales-Generating State:** Maharashtra contributed ₹1,02,498 in sales.
- **Leading Payment Mode:** Cash on Delivery (COD) generated ₹1,55,181 in sales.
- **Overall Profitability:** The business achieved an overall profit margin of 8.44%.

These findings highlight the difference between revenue generation and profit contribution across product categories.

## Project Structure

```text
Retail-Store-Sales-Analysis/
│
├── Datasets/
│
├── Excel/
│   └── Sales_Analysis_Project.xlsx
│
├── SQL/
│   ├── 00_Master_Sales_Analysis.sql
│   ├── 01_Data_Validation.sql
│   ├── 02_Overall_Business_Analysis.sql
│   ├── 03_Category_and_Subcategory_Analysis.sql
│   ├── 04_Geographic_Analysis.sql
│   ├── 05_Profitability_Analysis.sql
│   └── 06_Payment_and_Customer_Analysis.sql
│
├── PowerBI/
│
└── README.md
```

## Learning Outcomes

Through this project, I am developing practical experience in:

- Data cleaning and preparation using Excel.
- Writing SQL queries for business analysis.
- Performing multi-table joins and aggregations.
- Calculating business KPIs and profitability metrics.
- Analysing customer and geographical sales patterns.
- Translating raw data into meaningful business insights.
- Strengthening analytical thinking and problem-solving skills.

## Author

**Dhruv Gurrani**

Aspiring Data Analyst

**Technical Skills:** Microsoft Excel | SQL | Power BI | Python

GitHub: [dhruvgurrani07](https://github.com/dhruvgurrani07)

---

*This project is part of my journey towards developing practical data analytics skills through hands-on business analysis.*
