# Retail Sales Analysis Using PostgreSQL

## Overview
An end-to-end SQL data cleaning and business analytics project built in **PostgreSQL** using raw retail transaction data (`2022–2023`). The project covers schema creation, data quality checks, standardization, and 10 business-focused SQL queries—including CTEs and window functions (`RANK() OVER (...)`)—to uncover revenue, customer, and time-of-day shopping trends.

## Tech Stack
- **Database:** PostgreSQL
- **SQL Concepts:** DDL/DML (`CREATE TABLE`, `DELETE`, `UPDATE`), Aggregations (`SUM`, `COUNT`, `AVG`, `ROUND`), Filtering & Date/Time Functions (`EXTRACT`), Conditional Logic (`CASE WHEN`), CTEs, and Window Functions (`RANK()`).

## Data Cleaning & Preparation
- Created the `retail_sales` table with primary key and data-type constraints.
- Audited and removed incomplete records with null values across key sales fields (reducing `2,000` raw rows to `1,997` clean records).
- Standardized gender labels (`M` → `Male`, `F` → `Female`) and verified data consistency prior to analysis.

## Key Business Questions & Insights
1. **Specific Date Lookup:** Retrieved all transactions recorded on **November 5, 2022**.
2. **Seasonal Category Filtering:** Filtered **Clothing** orders with quantity `> 2` during **November 2022**.
3. **Category Performance:** Compared total revenue and order volume across **Electronics** ($313,810 across 684 orders), **Clothing** ($311,070 across 701 orders), and **Beauty** ($286,840 across 612 orders), totaling **$911,720** in cleaned revenue.
4. **Customer Demographics (Beauty):** Calculated the average customer age for Beauty purchases (**40.39** years).
5. **High-Value Transactions:** Identified **306** transactions where `total_sale > 1,000`, ordered from highest to lowest.
6. **Category & Gender Breakdown:** Analyzed transaction counts across product categories and genders.
7. **Top Revenue Month by Year:** Used a CTE with `RANK() OVER (PARTITION BY year ORDER BY total_sale DESC)` to pinpoint peak revenue months—**December** led in both **2022** ($72,880) and **2023** ($69,145).
8. **Top 5 Customers:** Ranked the top 5 customers by cumulative spend (led by `customer_id` 3 at $38,440).
9. **Unique Customer Reach:** Counted distinct customers per category (**Clothing:** 149, **Electronics:** 144, **Beauty:** 141).
10. **Order Timing by Shift:** Segmented orders into **Morning** (`< 12:00`, 558 orders), **Afternoon** (`12:00–17:59`, 377 orders), and **Evening** (`>= 18:00`, 1,062 orders), showing evening peak activity.

## Project Structure
- `sqlproject1.sql` — Complete SQL script for table creation, cleaning, and analytical queries.
- `RAW- Retail Sales Analysis.csv` — Source retail sales dataset.
