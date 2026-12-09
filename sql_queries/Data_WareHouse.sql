-- Data WareHouse Concepts.
use ecommerce_oltp;
select * from orders;
SELECT
    MONTH(order_date) AS Sales_Month,
    SUM(total_amount) AS Monthly_Sales
FROM orders
GROUP BY MONTH(order_date)
ORDER BY Sales_Month;

SHOW TABLES;

USE ecommerce_dw;

SHOW TABLES;

-- Create the Customers dimension table.
CREATE TABLE dim_customers (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(20),
    gender VARCHAR(20),
    registration_date DATE,
    customer_status VARCHAR(30),
    UNIQUE (customer_id)
);

select * from dim_customers;
USE ecommerce_dw;

SELECT COUNT(*) FROM dim_customers;

-- Creating the Products Dimensions table. 
CREATE TABLE dim_products (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    product_name VARCHAR(150),
    category VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT,
    UNIQUE (product_id)
);

ALTER TABLE dim_products
ADD COLUMN created_at DATETIME;

select * from dim_products;

-- Creating the Orders Dimensions table.
CREATE TABLE dim_orders (
    order_key INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    customer_id INT,
    order_date DATETIME,
    order_status VARCHAR(30),
    total_amount DECIMAL(10,2),
    UNIQUE (order_id)
);
select * from dim_orders;

-- Creating the Order_items Dimensions table.
CREATE TABLE fact_order_items (
    order_item_key INT AUTO_INCREMENT PRIMARY KEY,
    order_item_id INT NOT NULL,
    order_key INT,
    product_key INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    UNIQUE (order_item_id),
    FOREIGN KEY (order_key) REFERENCES dim_orders(order_key),
    FOREIGN KEY (product_key) REFERENCES dim_products(product_key)
);
select * from fact_order_items;

-- Creating the payments Dimensions table.

CREATE TABLE dim_payments (
    payment_key INT AUTO_INCREMENT PRIMARY KEY,
    payment_id INT NOT NULL,
    order_id INT,
    payment_date DATETIME,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    amount DECIMAL(10,2),
    UNIQUE (payment_id)
);
select * from dim_payments;

-- Creating the inventory Dimensions table.
USE ecommerce_dw;

CREATE TABLE fact_inventory (
    inventory_key INT AUTO_INCREMENT PRIMARY KEY,
    inventory_id INT NOT NULL,
    product_key INT,
    transaction_type VARCHAR(30),
    quantity INT,
    transaction_date DATETIME,
    remarks VARCHAR(255),
    UNIQUE (inventory_id),
    FOREIGN KEY (product_key) REFERENCES dim_products(product_key)
);
select * from fact_inventory;


SELECT 'dim_customers' AS table_name, COUNT(*) AS total_records
FROM dim_customers

UNION ALL

SELECT 'dim_products', COUNT(*)
FROM dim_products

UNION ALL

SELECT 'dim_orders', COUNT(*)
FROM dim_orders

UNION ALL

SELECT 'dim_payments', COUNT(*)
FROM dim_payments

UNION ALL

SELECT 'fact_order_items', COUNT(*)
FROM fact_order_items

UNION ALL

SELECT 'fact_inventory', COUNT(*)
FROM fact_inventory;

SELECT customer_key, customer_id
FROM dim_customers;

SELECT product_key, product_id
FROM dim_products;

SELECT order_key, order_id
FROM dim_orders;

SELECT payment_key, payment_id
FROM dim_payments;

SELECT
    order_item_id,
    order_key,
    product_key
FROM fact_order_items;

SELECT
    inventory_id,
    product_key
FROM fact_inventory;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'ecommerce_dw'
AND REFERENCED_TABLE_NAME IS NOT NULL;

ALTER TABLE dim_orders
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES dim_customers(customer_key);

ALTER TABLE dim_payments
ADD CONSTRAINT fk_payments_orders
FOREIGN KEY (order_id)
REFERENCES dim_orders(order_key);

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'ecommerce_dw'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Total sales by product category.
select * from fact_order_items;
select * from dim_products;
SELECT
    p.category,
    SUM(subtotal) AS total_sales
FROM fact_order_items f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.category;

-- Which product generated the highest revenue.
SELECT
    p.product_name,
    SUM(f.subtotal) AS total_revenue
FROM fact_order_items f
JOIN dim_products p
    ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 1;

select 
	year(o.order_date) As Yearly_Sales,
    month(o.order_date) As sales_month,
    sum(f.subtotal) As monthly_salas
    FROM fact_order_items f
JOIN dim_orders o
    ON f.order_key = o.order_key
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date)
ORDER BY
    YEAR(o.order_date),
    MONTH(o.order_date);
    
-- Customer-wise sales analysis.
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(f.subtotal) AS total_spent
FROM dim_customers c
JOIN dim_orders o
    ON c.customer_key = o.customer_id
JOIN fact_order_items f
    ON o.order_key = f.order_key
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY
    total_spent DESC;
    
SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM dim_customers c
LEFT JOIN dim_orders o
    ON c.customer_key = o.customer_id
WHERE o.order_id IS NULL;


-- The company wants to calculate the total payment amount 
-- for each payment method.
SELECT
    payment_method,
    sum(amount) AS total_payment
FROM dim_payments
GROUP BY payment_method
ORDER BY total_payment DESC;


SELECT
    order_status,
    COUNT(order_id) AS total_orders
FROM dim_orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- The company wants to calculate the average order value.
select * from dim_orders;
select 
	order_status,
    avg(total_amount) As Average_order_amount
from dim_orders
group by order_status 
order by Average_order_amount desc;

-- Find the total quantity sold for each product.
select
	p.product_name,
    sum(oi.quantity) As Total_Quantity_Sold
from dim_products p
inner join fact_order_items oi
on p.product_key = oi.product_key
group by product_name
order by Total_Quantity_Sold desc;

-- The company wants to identify its top 5 products based on total 
-- quantity sold.
-- 1. Product name
-- 2. Total quantity sold
select * from dim_products;
select * from fact_order_items;
select
	p.product_name,
    sum(oi.quantity) As Total_Quantity_Sold
from dim_products p
inner join fact_order_items oi
on p.product_key = oi.product_key
group by product_name
order by Total_Quantity_Sold desc limit 5;

-- The company wants to identify products that have never been sold.
select 
	p.product_id,
    p.product_name
from dim_products p 
left join fact_order_items oi
on p.product_key = oi.product_key
where oi.product_key is null;