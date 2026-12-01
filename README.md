# Retail_sales_sql_analysis
End-to-end retail sales data cleaning and exploratory data analysis (EDA) using MySQL.

# Retail Sales Analysis (SQL)

## Project Overview
This project demonstrates end-to-end data cleaning, database setup, and exploratory data analysis (EDA) on a retail sales dataset using **MySQL**. The goal is to answer key business questions around revenue performance, customer demographics, purchasing trends, and peak sales shifts.

---

## Database & Table Schema
The analysis is built on a `retail` database containing the `retail_sales` table:

| Column | Data Type | Description |
| :--- | :--- | :--- |
| `transactions_id` | `INT` (PK) | Unique identifier for each transaction |
| `sale_date` | `DATE` | Date of the transaction |
| `sale_time` | `TIME` | Time of the transaction |
| `customer_id` | `INT` | Unique identifier for each customer |
| `gender` | `VARCHAR(50)` | Customer gender (`Male`, `Female`) |
| `age` | `INT` | Customer age |
| `category` | `VARCHAR(50)` | Product category (e.g., Clothing, Beauty) |
| `price_per_unit` | `FLOAT` | Price of a single unit |
| `quantity` | `INT` | Number of units purchased |
| `cogs` | `FLOAT` | Cost of Goods Sold |
| `total_sales` | `FLOAT` | Total transaction revenue |

---

## Data Cleaning Performed
Before running the analysis, the dataset was cleaned to ensure accuracy:
- **Null Handling:** Checked all columns for `NULL` values and removed incomplete records.
- **Standardization:** Standardized the `gender` column by updating abbreviated values (`'M'` -> `'Male'`, `'F'` -> `'Female'`).

---

## Business Questions Answered
1. **Specific Date Sales:** Retrieve all sales made on November 5, 2022.
2. **Category & Quantity Filter:** Find Clothing transactions with a quantity greater than 2 in November 2022.
3. **Category Performance:** Calculate total net sales and order count for each product category.
4. **Customer Demographics:** Find the average age of customers purchasing from the `Beauty` category.
5. **High-Value Transactions:** Identify all transactions where `total_sales` exceeds 1,000.
6. **Gender Breakdown:** Count total transactions broken down by `gender` and `category`.
7. **Best-Selling Months:** Identify the top-performing month for each year using CTEs and window functions (`RANK()`).
8. **Top Customers:** Find the top 5 customers based on highest total sales.
9. **Customer Reach:** Count the number of unique customers per product category.
10. **Shift Analysis:** Categorize orders into `Morning` (< 12:00), `Afternoon` (12:00–18:00), and `Evening` (> 18:00) shifts to identify peak order times.

---

## SQL Concepts Used
- **DDL & DML:** `CREATE DATABASE`, `CREATE TABLE`, `DELETE`, `UPDATE`
- **Aggregations & Grouping:** `SUM()`, `COUNT()`, `AVG()`, `ROUND()`, `GROUP BY`, `ORDER BY`
- **Filtering:** `WHERE`, `DISTINCT`, `LIMIT`
- **Advanced SQL:** Common Table Expressions (`WITH`), Window Functions (`RANK() OVER (PARTITION BY ...)`), Conditional Logic (`CASE WHEN`), and Date Parsing (`STR_TO_DATE`, `EXTRACT`)

---

## How to Run
1. Clone this repository:
   ```bash
   git clone [https://github.com/NavamohanM/retail-sales-sql-analysis.git](https://github.com/NavamohanM/retail-sales-sql-analysis.git)
