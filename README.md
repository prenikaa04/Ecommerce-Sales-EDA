# 🛒 E-Commerce Sales Analysis Using Python, PostgreSQL & Power BI

## 📌 Project Overview

This project analyzes e-commerce transactions from January 2024 through July 2026 to evaluate sales performance, profitability, category and regional contributions, payment preferences, discount impacts, and returns.

The workflow combines PostgreSQL for relational querying and business analysis with Python (Pandas, NumPy, Matplotlib, and Seaborn) for data preparation, feature creation, and exploratory visual analysis. Across delivered order lines, the analysis reports **153,311,900.00** in revenue, **52,519,937.55** in profit, and an aggregate profit margin of **34.26%**.

## 🎯 Business Problem

Revenue figures alone do not show where margin is won or lost across categories, regions, pricing tiers, payment methods, and return flows.

This project addresses how an e-commerce business can use sales data to improve profitability, manage products effectively, and make stronger sales and operational decisions across seven core areas:

1. Measuring revenue, profit, and aggregate profit margin for delivered orders.
2. Identifying the strongest performing product categories and regions.
3. Understanding monthly revenue and profit trends across January 2024 to July 2026.
4. Identifying frequently used payment methods among delivered orders.
5. Examining how discounts, order quantities, revenue, and profit relate.
6. Summarizing return records and operational impacts.
7. Turning analytical findings into practical business actions.

## 🛠️ Tools & Stack

* **PostgreSQL:** Relational queries, joins, aggregations, data quality checks, and business analysis
* **Python:** Data loading, datetime conversion, table merging, and feature creation
* **Pandas & NumPy:** Data manipulation, aggregation, and preparation
* **Matplotlib & Seaborn:** Exploratory data visualization and trend charts
* **Jupyter Notebook:** Interactive execution and workflow documentation

## 🗂️ Dataset & Data Preparation

The project works with five relational tables combined into a transaction level analytical dataset of **12,558 rows and 27 columns** (including added date attributes and profit margin):

| Table | Records |
|---|---:|
| Customers | 1,000 |
| Orders | 5,000 |
| Products | 82 |
| Order Details | 12,558 |
| Returns | 257 |

Data preparation verified record counts, table relationships, missing values, and duplicates, converted date fields to datetime format, and merged the relational tables with zero missing values found in loaded tables and no full row duplicates in the merged dataset.

## 🔄 Project Workflow

### 1. Data Preparation & Exploratory Analysis — Python

Used Jupyter notebooks (`Ecommerce_EDA.ipynb` and `Ecommerce_Analysis.ipynb`) with Python, Pandas, NumPy, Matplotlib, and Seaborn to validate schema and dates, merge relational tables, engineer analytical columns, and generate visual charts across monthly trends, category and regional performance, payment methods, product profit, quality vs. revenue, and discount vs. profit.

### 2. Relational & Business Analysis — PostgreSQL

Executed SQL scripts (`Ecommerce_db.sql`) to query delivered order revenue and profit, category and regional breakdowns, monthly trajectories, and delivered order counts by payment method.

### 3. Visual Reporting & Final Summary

Compiled chart exports in `visualizations/` alongside the executive deliverable (`E-Commerce Sales Analysis — Final Business Report.pdf`) to support pricing, inventory, regional fulfillment, and return actions.

## 💡 Key Findings & Actionable Recommendations

### 1. Overall Sales & Profitability

* **Finding:** Delivered order lines generated **153,311,900.00** in revenue and **52,519,937.55** in profit, yielding a **34.26%** aggregate profit margin.
* **Action:** Set delivered revenue (**153.31M**), profit (**52.52M**), and margin (**34.26%**) as monthly baseline targets across sales and operations reviews.

### 2. Product Category Performance

* **Finding:** Category results across delivered revenue and profit show distinct scale vs. margin trade offs:

| Category | Revenue | Revenue Share | Profit | Profit Margin |
|---|---:|---:|---:|---:|
| Home | 41,719,144.50 | 27.2% | 13,917,309.50 | 33.36% |
| Electronics | 39,483,785.90 | 25.8% | 13,739,059.90 | 34.80% |
| Fashion | 30,509,991.50 | 19.9% | 10,623,201.50 | 34.82% |
| Beauty | 24,937,008.05 | 16.3% | 7,873,945.05 | 31.58% |
| Books | 16,662,009.60 | 10.9% | 6,366,421.60 | 38.21% |

* **Action:** Protect stock availability and prime placement for **Home** (**41.72M** revenue, **13.92M** profit) and **Electronics** (**39.48M** revenue, **13.74M** profit), restrict deep discounting on **Books** to preserve its **38.21%** margin, and tighten discount guardrails on **Beauty** (**31.58%** margin).

### 3. Regional Performance

* **Finding:** Regional revenue and profit are led by the South and trail in the East:

| Region | Revenue | Share of Total Revenue |
|---|---:|---:|
| South | 48,017,312.80 | 31.3% |
| West | 45,495,911.75 | 29.7% |
| North | 43,227,025.55 | 28.2% |
| East | 16,571,689.45 | 10.8% |

* **Action:** Maintain high fulfillment reliability and stock depth in **South** (**31.3%**), **West** (**29.7%**), and **North** (**28.2%**), while launching targeted regional campaigns and curated assortment pushes in **East** (**10.8%**).

### 4. Monthly Revenue & Profit Trends (Jan 2024 – Jul 2026)

* **Finding:** Monthly revenue and profit fluctuate across the window, with softer performance around **February 2025** and **February 2026** and stronger peaks around **July 2024** and **July 2026**.
* **Action:** Scale inventory buffers and promotional campaigns ahead of peak months like **July**, while tightening stock exposure and running targeted demand offers during softer months such as **February**.

### 5. Payment Method Preferences

* **Finding:** Across **4,386** delivered orders by payment method, **UPI** leads with **1,505** orders, followed by **Credit Card** (**1,122**), **Debit Card** (**685**), **Cash on Delivery (COD)** (**621**), and **Net Banking** (**453**).
* **Action:** Prioritize fast, friction free checkout flows for **UPI** (**1,505** orders) and **Credit Card** (**1,122** orders) while keeping **Debit Card**, **COD**, and **Net Banking** prominent at checkout.

### 6. Discounts, Order Quantity & Returns

* **Finding:** Higher discount rates generally align with lower transaction level profit, with negative profit occurring on some **20%** and **25%** discounted transactions, while larger order quantities align with higher sales values and **257** return records appear in the dataset.
* **Action:** Cap or tie **20%+** discounts to margin thresholds, promote multi unit bundles to lift order quantity without eroding profit, and tighten product descriptions, quality checks, packaging, and return workflows to curb the **257** returns.

## 📁 Project Structure

```text
Ecommerce-Sales-EDA/
├── data/
│   ├── Customers.csv
│   ├── OrderDetails.csv
│   ├── Orders.csv
│   ├── Products.csv
│   ├── Returns.csv
│   └── ecommerce_clean_data.csv
├── final report/
│   └── E-Commerce Sales Analysis — Final Business Report.pdf
├── notebooks/
│   ├── Ecommerce_Analysis.ipynb
│   └── Ecommerce_EDA.ipynb
├── sql/
│   └── Ecommerce_db.sql
└── visualizations/
    ├── Discount Percentage vs Profit.png
    ├── Distribution of Profit.png
    ├── Distribution of sales.png
    ├── Monthly Profit Trend.png
    ├── Monthly Revenue Trend.png
    ├── Orders across Payment Methods.png
    ├── Profit across Products.png
    ├── Quality vs Revenue.png
    ├── Region wise Profit.png
    ├── Regon wise Sales.png
    └── Revenue across Products Category.png
