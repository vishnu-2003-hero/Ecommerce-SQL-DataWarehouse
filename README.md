# E-Commerce SQL Data Warehouse

## Project Overview
This project demonstrates an end-to-end E-Commerce Data Warehouse solution using MySQL, Python, Pandas, SQLAlchemy, and Power BI.

The objective is to extract operational e-commerce data, transform and load it into a separate data warehouse, perform SQL-based business analysis, and develop an interactive Power BI dashboard.

## Technologies Used
- MySQL
- Python
- Pandas
- SQLAlchemy
- PyMySQL
- Power BI Desktop
- DAX

## Project Architecture
MySQL OLTP Database → Python ETL → MySQL Data Warehouse → SQL Business Analysis → Power BI Dashboard

## Database Tables

### Source Database: ecommerce_oltp
- customers
- products
- orders
- order_items
- payments
- inventory

### Data Warehouse: ecommerce_dw
- dim_customers
- dim_products
- dim_orders
- dim_payments
- fact_order_items
- fact_inventory

## ETL Process
1. Extract data from MySQL OLTP tables using Python.
2. Load the data into Pandas DataFrames.
3. Clean and transform selected fields.
4. Calculate order-item subtotals.
5. Load transformed records into MySQL warehouse tables.
6. Validate the loaded records.

## SQL Business Analysis
- Revenue by product category
- Highest revenue product
- Monthly sales analysis
- Customer-wise spending
- Customers without orders
- Order status analysis
- Payment method analysis
- Top-selling products
- Products that were never sold

## Power BI Dashboard

The dashboard includes:
- Total Revenue
- Total Customers
- Total Products Sold
- Total Orders
- Average Order Value
- Sales trend
- Revenue by product category
- Order status distribution
- Customer summary

## Dataset Summary

| Table | Records |
|---|---:|
| Customers | 10 |
| Products | 15 |
| Orders | 16 |
| Payments | 15 |
| Order Items | 22 |
| Inventory | 15 |
| **Total** | **93** |

## Key Results
- Total Revenue: 275,290
- Total Orders: 16
- Total Customers: 10
- Total Products Sold: 25
- Leading Category: Electronics

*Results are based on the project's sample dataset.*

## How to Run
1. Install Python dependencies using:

   `pip install -r requirements.txt`

2. Create the source and warehouse databases in MySQL.
3. Execute the SQL schema scripts.
4. Configure your MySQL connection credentials securely.
5. Run the Python ETL scripts.
6. Open the Power BI file to explore the dashboard.

## Learning Outcomes
- Relational database management
- SQL joins and aggregations
- Data warehousing concepts
- Python-based ETL development
- Data cleaning and transformation
- Business analysis using SQL
- Power BI dashboard development

## Future Enhancements
- Expand the dataset.
- Implement incremental ETL loading.
- Improve the warehouse dimensional model.
- Add more analytical measures and dashboard filters.
- Introduce automated data-quality checks.

## Author
Cheenuri Vishnu Vardhan

B.Tech – Computer Science and Engineering (Data Science)
