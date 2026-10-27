# E-Commerce Sales Analysis

## 📌 Project Overview

This project focuses on analyzing an e-commerce dataset to understand sales performance, profitability, customer behavior, product performance, regional performance, payment methods, and the impact of discounts on profit.

The project follows an end-to-end data analytics workflow, starting with raw and unclean data, followed by data cleaning and validation in PostgreSQL, connecting the database with Jupyter Notebook, combining the tables into a single dataset, and finally performing Exploratory Data Analysis (EDA) using Python.

The objective is to identify meaningful patterns and provide business recommendations based on the analysis.

---

## 🛠️ Tools & Technologies

- PostgreSQL
- SQL
- Python
- Pandas
- Matplotlib
- Seaborn
- Jupyter Notebook
- SQLAlchemy
- Psycopg2

---

## 📂 Dataset

The project contains five main tables:

- **Customers** – Contains customer information such as customer ID, name, gender, age, city, region, and signup date.
- **Orders** – Contains order-level information such as order ID, customer ID, order date, payment method, and order status.
- **Order Details** – Contains transaction-level information such as product, quantity, unit price, sales amount, discount, and profit.
- **Products** – Contains product-related information and product categories.
- **Returns** – Contains information related to returned orders.

---

## 🔄 Project Workflow

### 1. Data Loading

The raw and unclean data was first loaded into PostgreSQL and organized into separate tables.

The tables were structured using appropriate relationships between customers, orders, products, order details, and returns.

### 2. Data Cleaning

The data was examined and cleaned using PostgreSQL.

The cleaning process included:

- Checking for missing or NULL values
- Identifying duplicate records
- Checking data types
- Identifying inconsistent values
- Validating dates and numerical fields
- Checking primary and foreign key relationships
- Ensuring the data was suitable for analysis

### 3. Data Validation

After cleaning the data in PostgreSQL, the tables were checked to ensure that the information was consistent and ready for analysis.

### 4. Connecting PostgreSQL with Jupyter Notebook

The PostgreSQL database was connected to Jupyter Notebook using Python.

The cleaned tables were imported into Pandas DataFrames for further analysis and validation.

### 5. Creating a Combined Dataset

The individual tables were joined using their relevant keys to create a single dataset.

This combined dataset allowed customer, order, product, transaction, and return information to be analyzed together.

### 6. Exploratory Data Analysis

EDA was performed using Pandas, Matplotlib, and Seaborn.

The analysis focused on:

- Sales distribution
- Profit distribution
- Monthly revenue
- Monthly profit
- Revenue by product category
- Profit by product category
- Region-wise sales
- Region-wise profit
- Payment method usage
- Discount percentage vs. profit
- Quantity vs. revenue
- Return rate

---

## 📊 Key Findings

### Sales and Profit Distribution

Most transactions fall within the lower-to-medium sales and profit ranges. Both sales and profit distributions are right-skewed, with fewer transactions occurring at higher values.

### Monthly Performance

Monthly revenue and profit fluctuate throughout the analyzed period, with noticeable peaks and declines across different months.

### Product Performance

The **Home** category generates the highest revenue and profit, while **Books** contributes the lowest among the analyzed product categories.

### Regional Performance

The **South** region contributes the highest share of total sales and profit, while the **East** region contributes the lowest share.

### Payment Methods

**UPI** is the most commonly used payment method among delivered orders, followed by Credit Card and Debit Card.

### Discount and Profit

The analysis indicates that higher discount percentages are generally associated with lower profit. Higher discount levels also include some transactions with negative profit.

### Quantity and Revenue

Transactions involving higher quantities generally generate higher revenue, indicating a positive relationship between quantity purchased and revenue.

---

## 💡 Business Recommendations

Based on the analysis, the following recommendations can help improve business performance:

- **Focus on high-performing categories:** Continue investing in categories such as Home and Electronics that generate higher revenue and profit.
- **Improve low-performing categories:** Analyze customer preferences and product demand in categories such as Books to identify opportunities for improvement.
- **Develop regional strategies:** Maintain strong performance in the South region while creating targeted strategies for regions with lower sales and profit contributions.
- **Use discounts carefully:** Avoid excessive discounting and use targeted promotions to increase sales without significantly reducing profit margins.
- **Encourage larger purchases:** Use product bundles, cross-selling, and quantity-based offers to encourage customers to purchase more.
- **Plan according to monthly trends:** Use historical revenue and profit patterns to plan inventory, promotions, and marketing activities.
- **Support popular payment methods:** Continue providing convenient payment options such as UPI based on customer usage patterns.
- **Monitor profitability:** Evaluate profit along with sales when making decisions about products, regions, and promotional campaigns.

---

## 📁 Project Structure

```text
Ecommerce-Sales-Analysis/
│
├── data/
│   ├── customers.csv
│   ├── orders.csv
│   ├── order_details.csv
│   ├── products.csv
│   └── returns.csv
│
├── sql/
│   └── ecommerce_db.sql
│
├── notebooks/
│   ├── ecommerce_eda.ipynb
│   └── ecommerce_analysis.ipynb
│
├── visualizations/
│   ├── Discount Percentage vs Profit.png
│   ├── Distribution of Profit.png
│   ├── Distribution of sales.png
│   ├── Monthly Profit Trend.png
│   ├── Monthly Revenue Trend.png
│   ├── Orders across Payment Methods.png
│   ├── Profit across Products.png
│   ├── Quality vs Revenue.png
│   ├── Region wise Profit.png
│   ├── Regon wise Sales.png
│   └── Revenue across Products Category.png
│
├── final report/
│   ├── E-Commerce Sales Analysis — Final Business Report.pdf
|
└── README.md
