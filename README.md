# 🗄️ SQL Data Cleaning & Business Analysis

## 📌 Project Overview

This project demonstrates the use of **SQL for data cleaning, transformation, and business analysis** using a Brazilian e-commerce dataset.

The project follows a practical data analysis workflow:

**Raw Data → Data Cleaning → Data Validation → Business Analysis → Business Insights**

The dataset contains information related to customers, orders, products, sellers, payments, reviews, and delivery.

---

## 🎯 Project Objectives

The main objectives of this project were to:

* Clean and standardize raw e-commerce data using SQL.
* Handle missing and inconsistent values.
* Transform data into a more analysis-ready format.
* Analyze sales and revenue performance.
* Understand customer purchasing behavior.
* Analyze product and category performance.
* Evaluate payment methods.
* Measure delivery and logistics performance.
* Analyze customer reviews and ratings.
* Answer business-oriented questions using SQL.

---

## 🛠️ Tools & Technologies

* **SQL Server**
* SQL
* Data Cleaning
* Data Transformation
* Data Analysis
* Business Analysis

---

## 🧹 1. Data Cleaning

The first stage of the project focused on preparing the raw data for analysis.

### Data cleaning tasks included:

* Removing unwanted/header records.
* Trimming leading and trailing spaces using `TRIM()`.
* Handling blank values by converting them to `NULL`.
* Standardizing text using `UPPER()`.
* Cleaning IDs and categorical fields.
* Standardizing city and state values.
* Cleaning product category names.
* Converting monetary values to appropriate decimal formats.
* Cleaning date-related fields.
* Standardizing order status and payment-related fields.

The cleaning process was performed across multiple tables, including:

* Customers
* Orders
* Order Items
* Products
* Sellers
* Payments
* Reviews
* Geolocation
* Product Category Translation

The complete cleaning queries are available in:

**`01_Data_Cleaning.sql`**

---

## 📊 2. Business Analysis

After cleaning the data, SQL queries were used to answer practical business questions.

### 💰 Sales & Revenue Analysis

* Total revenue
* Total freight cost
* Average item price
* Monthly revenue trends
* Total orders
* Cancellation rate
* Revenue lost from cancelled orders

### 👥 Customer Analysis

* Top states by number of orders
* Top cities by customer count
* Average spending per customer
* Repeat vs. single-order customers
* Customer retention analysis

### 📦 Product & Category Analysis

* Top-performing product categories
* Revenue by product category
* Number of orders by category
* Highest-rated product categories
* Review volume and average ratings

### 💳 Payment Analysis

* Payment method usage
* Transaction count by payment type
* Total payment value
* Percentage share of payment value

### 🚚 Delivery & Logistics Analysis

* Average actual delivery time
* Average estimated delivery time
* Late delivery count
* Late delivery percentage
* Delivery performance against estimated dates

### ⭐ Review Analysis

* 1-star vs. 5-star review percentage
* Number of reviews by rating
* Average rating by product category

The complete business analysis queries are available in:

**`02_Business_Analysis.sql`**

---

## 🧠 SQL Concepts Used

This project demonstrates practical use of several SQL concepts, including:

* `SELECT`
* `WHERE`
* `CASE`
* `JOIN`
* `LEFT JOIN`
* `GROUP BY`
* `HAVING`
* `ORDER BY`
* `TOP`
* Aggregate Functions

  * `SUM()`
  * `COUNT()`
  * `AVG()`
* `ROUND()`
* `TRIM()`
* `UPPER()`
* `COALESCE()`
* `CAST()`
* `FORMAT()`
* `DATEDIFF()`
* Common Table Expressions (`CTE`)
* Window Functions
* Conditional Aggregation

---

## 🔄 Project Workflow

### Step 1 — Data Cleaning

Raw data was examined and cleaned using SQL.

### Step 2 — Data Standardization

Text, IDs, dates, monetary values, and categorical fields were standardized.

### Step 3 — Handling Missing Values

Blank values were identified and converted to `NULL` where appropriate.

### Step 4 — Business Analysis

SQL queries were created to answer business questions related to:

**Sales → Customers → Products → Payments → Delivery → Reviews**

### Step 5 — Insights

The analysis provides a business-oriented view of e-commerce performance and customer behavior.

---

## 📁 Project Structure

```text
Sql_Project/
│
├── 01_Data_Cleaning.sql
├── 02_Business_Analysis.sql
└── README.md
```

### `01_Data_Cleaning.sql`

Contains SQL queries used to clean and standardize the dataset.

### `02_Business_Analysis.sql`

Contains SQL queries used to perform business analysis and answer analytical questions.

---

## 📌 Key Business Questions

Some of the questions addressed in this project include:

1. What is the total revenue generated from delivered orders?
2. What is the monthly revenue trend?
3. What percentage of orders were cancelled?
4. How much revenue was lost due to cancelled orders?
5. Which states have the highest number of orders?
6. What percentage of customers are repeat customers?
7. Which cities have the highest number of customers?
8. Which product categories generate the most revenue?
9. Which product categories have the highest ratings?
10. Which payment methods contribute the most payment value?
11. What is the average delivery time?
12. What percentage of orders were delivered late?
13. What percentage of reviews are 1-star versus 5-star?
14. How are reviews distributed across different rating levels?

---

## 📈 Business Value

This project demonstrates how SQL can be used beyond basic querying to support **real-world business analysis**.

The analysis can help businesses understand:

* Revenue performance
* Customer purchasing behavior
* Product and category performance
* Payment preferences
* Delivery efficiency
* Customer satisfaction
* Potential operational issues

---

## 🚀 Skills Demonstrated

Through this project, I practiced:

**SQL Development | Data Cleaning | Data Transformation | Data Analysis | Business Problem Solving | Customer Analysis | Sales Analysis | E-commerce Analytics**

---

## 👩‍💻 Author

**Riya Majhi**

Aspiring Data Analyst | MIS Executive

**Technical Skills:**
SQL • Advanced Excel • Power BI • Python • Data Analysis

---

⭐ Feel free to explore the SQL files to see the complete data-cleaning and business-analysis queries.
