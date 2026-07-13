# 🛒 Zepto E-Commerce SQL Data Analysis Project

A complete end-to-end SQL Data Analysis project built using a real-world e-commerce inventory dataset scraped from **Zepto**, one of India's fastest-growing quick-commerce companies.

This project demonstrates how a Data Analyst works with raw data using **PostgreSQL**, covering database creation, data exploration, data cleaning, and business analysis through SQL.

---

# 📌 Project Overview

The objective of this project is to simulate real-world data analysis tasks performed in the e-commerce industry.

The project includes:

- Creating a PostgreSQL database
- Importing raw CSV data
- Exploring the dataset
- Cleaning inconsistent data
- Writing SQL queries to solve business problems
- Generating meaningful business insights

---

# 🎯 Objectives

- Build a real-world SQL project
- Perform Exploratory Data Analysis (EDA)
- Clean messy inventory data
- Analyze pricing and discounts
- Study inventory availability
- Estimate category-wise revenue
- Answer business questions using SQL

---

# 🛠 Tech Stack

- PostgreSQL
- pgAdmin 4
- SQL
- Git
- GitHub

---

# 📂 Dataset Information

**Source:** Kaggle

The dataset contains product inventory information scraped from Zepto's online store.

Each row represents a unique SKU (Stock Keeping Unit).

### Dataset Columns

| Column | Description |
|----------|-------------|
| sku_id | Product ID |
| name | Product Name |
| category | Product Category |
| mrp | Maximum Retail Price |
| discountPercent | Discount Percentage |
| discountedSellingPrice | Selling Price |
| availableQuantity | Available Inventory |
| weightInGms | Product Weight |
| outOfStock | Stock Availability |
| quantity | Units Per Package |

---

# 📂 Project Structure

```
zepto-sql-data-analysis/
│
├── README.md
├── zepto-sql-data-analysis.sql
└── zepto_v2.csv
```

---

# ⚙ Database Creation

A PostgreSQL table was created using appropriate data types for each column.

The dataset was then imported into PostgreSQL using pgAdmin.

---

# 📥 Data Import

The CSV dataset was imported into PostgreSQL.

During the import process, a UTF-8 encoding issue was encountered and resolved by saving the CSV file using **CSV UTF-8** format.

---

# 🔍 Exploratory Data Analysis

Performed the following analyses:

- Counted total records
- Displayed sample data
- Checked NULL values
- Found distinct product categories
- Compared In-stock vs Out-of-stock products
- Identified duplicate product names across different SKUs

---

# 🧹 Data Cleaning

Data cleaning included:

- Removed products with zero MRP
- Removed products with zero selling price
- Converted prices from paise to rupees
- Validated cleaned records

---

# 📊 Business Questions Solved

The following business problems were solved using SQL:

- Top 10 products with the highest discount
- Premium products currently out of stock
- Estimated revenue by category
- Products priced above ₹500 with low discounts
- Top 5 categories with highest average discounts
- Best value products based on price per gram
- Weight-based product segmentation
- Total inventory weight by category

---

# 💡 Key Insights

- Identified categories providing the highest discounts.
- Calculated estimated inventory value for each category.
- Discovered premium products frequently out of stock.
- Compared products based on price per gram.
- Grouped products into Low, Medium, and Bulk weight categories.
- Evaluated category-wise inventory distribution.

---

# 🧠 SQL Concepts Used

This project demonstrates practical usage of:

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- DISTINCT
- Aggregate Functions
- CASE WHEN
- CAST
- ROUND
- LIMIT
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Data Cleaning Techniques

---

# 🚀 How to Run

1. Clone this repository.

```bash
git clone https://github.com/yourusername/zepto-sql-data-analysis.git
```

2. Open PostgreSQL or pgAdmin.

3. Create a database.

4. Execute the SQL script:

```
zepto-sql-data-analysis.sql
```

5. Import:

```
zepto_v2.csv
```

6. Run all SQL queries.

---

# 📈 Skills Demonstrated

- SQL
- PostgreSQL
- Data Cleaning
- Exploratory Data Analysis
- Business Analytics
- Inventory Analysis
- Pricing Analysis
- Revenue Estimation
- Query Optimization
- Data Storytelling

---

# 📚 Learning Outcomes

Through this project I learned how to:

- Build a SQL database from scratch
- Import and validate raw data
- Clean real-world datasets
- Perform EDA using SQL
- Solve business problems with SQL
- Generate actionable business insights
- Organize a professional SQL portfolio project


# 👨‍💻 Author

**Jatin Tomar**

Aspiring Data Analyst

### Connect with me

- GitHub: https://github.com/jatintomar97
- LinkedIn: https://linkedin.com/in/jatintomar97

---

⭐ If you found this project helpful, consider giving it a Star.