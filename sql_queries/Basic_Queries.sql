-- Database ecommerce_oltp
create database if not exists ecommerce_oltp;

-- Database ecommerce_dw
create database if not exists ecommerce_dw;

-- select the ecommerce_oltp
use ecommerce_oltp;

-- display tables
show databases;

-- creating the customers table.
create table customers (
	customer_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(50) not null,
    phone varchar(15),
    gender varchar(10),
    registration_date datetime default current_timestamp,
    customer_status varchar(20) default 'Active',
    created_at timestamp default current_timestamp
);

describe customers;

show tables;

-- creating the Products table.
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

describe Products;

-- creating the Order table.
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'Pending',
    total_amount DECIMAL(10,2),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

DESCRIBE Orders;

-- creating the order_items table.
CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

-- creating the payments table.
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30) DEFAULT 'Pending',
    amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);

-- creating the Inventory table.
CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    transaction_type VARCHAR(30) NOT NULL,
    quantity INT NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(255),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

show tables;

-- Inserting values into customers table.alter
INSERT INTO Customers
(first_name, last_name, email, phone, gender, registration_date, customer_status)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 'Male', '2025-01-10', 'Active'),
('Priya', 'Reddy', 'priya@gmail.com', '9876543211', 'Female', '2025-01-15', 'Active'),
('Arjun', 'Kumar', 'arjun@gmail.com', '9876543212', 'Male', '2025-02-01', 'Active'),
('Sneha', 'Rao', 'sneha@gmail.com', '9876543213', 'Female', '2025-02-10', 'Active'),
('Kiran', 'Patel', 'kiran@gmail.com', '9876543214', 'Male', '2025-02-20', 'Inactive'),
('Ananya', 'Singh', 'ananya@gmail.com', '9876543215', 'Female', '2025-03-05', 'Active'),
('Vikram', 'Reddy', 'vikram@gmail.com', '9876543216', 'Male', '2025-03-12', 'Active'),
('Meena', 'Devi', 'meena@gmail.com', '9876543217', 'Female', '2025-03-20', 'Active'),
('Suresh', 'Kumar', 'suresh@gmail.com', '9876543218', 'Male', '2025-04-01', 'Inactive'),
('Divya', 'Sharma', 'divya@gmail.com', '9876543219', 'Female', '2025-04-10', 'Active');

select * from customers;

-- inserting the values into Products.
INSERT INTO Products
(product_name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 55000.00, 25),
('Smartphone', 'Electronics', 25000.00, 40),
('Wireless Mouse', 'Accessories', 799.00, 100),
('Keyboard', 'Accessories', 1499.00, 75),
('Headphones', 'Electronics', 1999.00, 60),
('Office Chair', 'Furniture', 6500.00, 20),
('Study Table', 'Furniture', 8500.00, 15),
('Smart Watch', 'Electronics', 4500.00, 35),
('USB Drive 64GB', 'Accessories', 599.00, 120),
('Monitor', 'Electronics', 12000.00, 30),
('Backpack', 'Bags', 1800.00, 50),
('Water Bottle', 'Lifestyle', 499.00, 90),
('Printer', 'Electronics', 9500.00, 18),
('Webcam', 'Accessories', 2200.00, 45),
('Bookshelf', 'Furniture', 5500.00, 12);

select * from Products;

-- inserting values into Orders.
INSERT INTO Orders
(customer_id, order_date, order_status, total_amount)
VALUES
(1, '2025-05-01 10:30:00', 'Delivered', 55799.00),
(2, '2025-05-02 11:15:00', 'Delivered', 26999.00),
(3, '2025-05-03 14:20:00', 'Shipped', 8499.00),
(4, '2025-05-04 09:45:00', 'Pending', 6500.00),
(5, '2025-05-05 16:30:00', 'Cancelled', 1999.00),
(6, '2025-05-06 12:10:00', 'Delivered', 12000.00),
(7, '2025-05-07 13:25:00', 'Shipped', 4500.00),
(8, '2025-05-08 15:40:00', 'Delivered', 10399.00),
(9, '2025-05-09 10:00:00', 'Pending', 9500.00),
(10, '2025-05-10 17:15:00', 'Delivered', 2299.00),
(1, '2025-05-11 11:30:00', 'Delivered', 8500.00),
(2, '2025-05-12 14:00:00', 'Shipped', 2998.00),
(3, '2025-05-13 09:20:00', 'Delivered', 12599.00),
(4, '2025-05-14 16:45:00', 'Pending', 1800.00),
(6, '2025-05-15 12:30:00', 'Delivered', 999.00);

select * from Orders;

-- inserting values into Order_Item table.
INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price, subtotal)
VALUES
(1, 1, 1, 55000.00, 55000.00),
(1, 3, 1, 799.00, 799.00),
(2, 2, 1, 25000.00, 25000.00),
(2, 5, 1, 1999.00, 1999.00),
(3, 6, 1, 6500.00, 6500.00),
(3, 5, 1, 1999.00, 1999.00),
(4, 6, 1, 6500.00, 6500.00),
(5, 5, 1, 1999.00, 1999.00),
(6, 10, 1, 12000.00, 12000.00),
(7, 8, 1, 4500.00, 4500.00),
(8, 7, 1, 8500.00, 8500.00),
(8, 11, 1, 1800.00, 1800.00),
(9, 13, 1, 9500.00, 9500.00),
(10, 11, 1, 1800.00, 1800.00),
(10, 12, 1, 499.00, 499.00),
(11, 7, 1, 8500.00, 8500.00),
(12, 4, 2, 1499.00, 2998.00),
(13, 10, 1, 12000.00, 12000.00),
(13, 9, 1, 599.00, 599.00),
(14, 11, 1, 1800.00, 1800.00),
(15, 12, 2, 499.00, 998.00);

select * from Order_items;

-- inserting values into Payments table.
DESCRIBE Payments;
INSERT INTO Payments
(order_id, payment_date, payment_method, payment_status, amount)
VALUES
(1, '2025-05-01 10:35:00', 'UPI', 'Completed', 55799.00),
(2, '2025-05-02 11:20:00', 'Credit Card', 'Completed', 26999.00),
(3, '2025-05-03 14:25:00', 'Debit Card', 'Completed', 8499.00),
(4, '2025-05-04 09:50:00', 'UPI', 'Pending', 6500.00),
(5, '2025-05-05 16:35:00', 'Credit Card', 'Failed', 1999.00),
(6, '2025-05-06 12:15:00', 'Net Banking', 'Completed', 12000.00),
(7, '2025-05-07 13:30:00', 'UPI', 'Completed', 4500.00),
(8, '2025-05-08 15:45:00', 'Debit Card', 'Completed', 10300.00),
(9, '2025-05-09 10:05:00', 'UPI', 'Pending', 9500.00),
(10, '2025-05-10 17:20:00', 'Credit Card', 'Completed', 2299.00),
(11, '2025-05-11 11:35:00', 'UPI', 'Completed', 8500.00),
(12, '2025-05-12 14:05:00', 'Net Banking', 'Completed', 2998.00),
(13, '2025-05-13 09:25:00', 'Debit Card', 'Completed', 12599.00),
(14, '2025-05-14 16:50:00', 'UPI', 'Pending', 1800.00),
(15, '2025-05-15 12:35:00', 'Cash', 'Completed', 998.00);

select * from Payments;

-- inserting values into inventory table.
DESCRIBE Inventory;
INSERT INTO Inventory
(product_id, transaction_type, quantity, remarks)
VALUES
(1, 'Stock In', 25, 'Initial stock'),
(2, 'Stock In', 40, 'Initial stock'),
(3, 'Stock In', 100, 'Initial stock'),
(4, 'Stock In', 75, 'Initial stock'),
(5, 'Stock In', 60, 'Initial stock'),
(6, 'Stock In', 20, 'Initial stock'),
(7, 'Stock In', 15, 'Initial stock'),
(8, 'Stock In', 35, 'Initial stock'),
(9, 'Stock In', 120, 'Initial stock'),
(10, 'Stock In', 30, 'Initial stock'),
(11, 'Stock In', 50, 'Initial stock'),
(12, 'Stock In', 90, 'Initial stock'),
(13, 'Stock In', 18, 'Initial stock'),
(14, 'Stock In', 45, 'Initial stock'),
(15, 'Stock In', 12, 'Initial stock');

select * from Inventory;

-- Database Validation.
SELECT 'Customers' AS table_name, COUNT(*) AS total_records FROM Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Inventory', COUNT(*) FROM Inventory;

-- checking the data relationship.
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    o.order_status,
    o.total_amount
FROM Orders o
INNER JOIN Customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;

SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.subtotal
FROM Orders o
INNER JOIN Customers c
    ON o.customer_id = c.customer_id
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
INNER JOIN Products p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;

-- Sql Practice Level 1.
select * from customers;

select * from customers where city = 'hyderabad';
select * from products where price > 5000;
select * from products order by price desc;
select * from Orders where order_status = 'delivered';

-- Level 2 Aggregate Functions.
describe customers;
select count(*) as Total_Customers from customers;
select sum(total_amount) as total_Order_value from orders;
select avg(price) as average_product_price from products;
select max(price) as highest_product_price from products;
select min(price) as lowest_product_price from products;
select gender, count(*) as total_customers from customers group by gender;
select order_status, count(*) as total_orders from orders group by order_status;
SELECT
    p.category,
    SUM(oi.subtotal) AS total_sales
FROM Order_Items oi
JOIN Products p
    ON oi.product_id = p.product_id
GROUP BY p.category;
describe products;
select category, count(*) as total_products from products group by category;
SELECT category, SUM(stock_quantity) AS total_quantity FROM Products GROUP BY category;
select order_status, avg(total_amount) as Average_Amount from Orders group by order_status;
SELECT category, COUNT(*) AS total_products FROM Products GROUP BY category;

SELECT category, COUNT(*) AS total_products FROM Products GROUP BY category HAVING COUNT(*) > 2;
select category, avg(price) as average_price from products group by category having avg(price) > 5000;

-- Level 3 Sql Joins.
SELECT
    c.customer_id,
    concat(c.first_name,' ',c.last_name) as Customer_Name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id;
    
-- Inner join.
select 
	c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
from customers c inner join orders o on c.customer_id = o.customer_id;

-- Left join.

select 
	p.product_id,
    p.product_name,
    p.category,
    oi.order_id 
from products p
left join order_items oi on p.product_id = oi.product_id;

-- multiple joins
describe Order_items;
select 
	o.order_id,
    concat(c.first_name,' ',c.last_name) as customer_name,
    p.product_name,
    oi.Quantity,
    oi.subtotal
from orders o
inner join customers c 
	on c.customer_id = o.customer_id
inner join order_items oi 
	on o.order_id = oi.order_id
inner join products p 
	on p.product_id = oi.product_id;

-- Level 4 Sub Queries.
describe products;
select avg(price) from products;
select * from Products where price > (select avg(price) from products);

select category from products group by category having count(*) > 2;

select product_name, price from products 
	where category in (
	select category 
    from products 
    group by category 
    having count(*) > 2
);

describe order_items;

select oi.product_id from order_items oi;

select product_id, product_name, price 
	from products 
    where product_id not in
    (
		select oi.product_id 
        from order_items oi
	);
    
-- Level 5 Correlated Sub Queries.
select p1.product_name, p1.category, p1.price
	from products p1
    where p1.price > 
    (
		select avg(p2.price) 
		from products p2
        where p2.category = p1.category
	);	
    
select p1.product_name, p1.category, p1.price
	from products p1
    where p1.price = (
		select max(p2.price) 
        from products p2
        where p2.category = p1.category
        );
    
-- Level 6 Subqueries with EXISTS and NOT EXISTS.

SELECT c.customer_id, c.first_name, c.last_name FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.customer_id = c.customer_id
);

SELECT c.customer_id, c.first_name, c.last_name FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.customer_id = c.customer_id
);

select p.product_id, p.product_name, p.category, p.price from products p
where exists (
	select 1
    from order_items oi
    where oi.product_id = p.product_id
);

select c.customer_id, c.first_name, c.last_name, c.email from customers c
where NOT EXISTS (
	Select 1 from orders o
    where o.customer_id = c.customer_id
);

-- Practicing queries...
-- 1) Display the product name, category, and price of products whose price is less than the 
-- average price of all products.--
select avg(price) from products;
select p1.product_name, p1.category, p1.price 
	from products p1
    where p1.price < (
		select avg(p2.price) from products p2
        );
        
-- 2) Display the product name, category, and price of products belonging to categories that have 
-- more than 2 products.
select product_name, category, price from products
where category In (
	select category 
    from products 
    group by category 
    having count(*) > 2
);

-- 3) Display products whose price is equal to the highest price in their own category.
select p1.product_name, p1.category, p1.price from products p1
where p1.price = (
	select max(p2.price) 
    from products p2
    where p2.category = p1.category
);

-- 4) Display customers who have placed at least one order.
select c.customer_id, c.first_name, c.last_name, c.email from customers c
where exists (
	select 1 
    from orders o
    where c.customer_id = o.customer_id
);

-- 5) Display products that have never been ordered.
describe  products;
select p.product_id, p.product_name, p.category, p.price from products p
where not exists (
	select 1 
    from order_items oi
    where oi.product_id = p.product_id
);

-- Level 7 CTEs (Common Table Expressions).
with AveragePrice as (
	select avg(price) as avg_price from products
)
select p.product_name, p.category, p.price
from products p
cross join AveragePrice a
where p.price > a.avg_price;

-- 1) Find the total sales amount for each product category.
describe products;
select  * from products;
select * from order_items;
describe order_items;
with TotalAmount as (
	select p.category,
    sum(oi.subtotal) as TotalSales
    from products p 
    inner join Order_items oi
    on p.product_id = oi.product_id
    group by p.category
)
select category, TotalSales from TotalAmount;

-- 2) Write a CTE to find the total sales amount for each product.
with TotalAmount As (
	select p.product_id, p.product_name, sum(oi.subtotal) as total_sales 
    from products p
    inner join order_items oi
    on p.product_id = oi.product_id
    group by p.product_id, p.product_name
)
select product_id, product_name, total_sales 
from TotalAmount;

-- 3) Find customers whose total spending is greater than ₹20,000.
select * from orders;
with TotalAmount As (
	select c.customer_id, 
    concat(c.first_name,' ',c.last_name) as customer_name, 
    sum(total_amount) as total_spending
    from customers c 
    inner join orders o
    on c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
select customer_id, customer_name, total_spending 
from TotalAmount where total_spending > 20000;

-- 4) Find the number of orders placed by each customer.
with NumberOfOrders As (
	select c.customer_id,
    concat(c.first_name,' ',c.last_name) as customer_name,
    count(o.order_status) as total_orders
    from customers c
    inner join orders o
    on c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
select customer_id, customer_name, total_orders
from NumberOfOrders;

-- 5) Find products whose total quantity sold is greater than 5.
select * from order_items;
with TotalQuantity As (
	select p.product_id, p.product_name,
    sum(oi.quantity) as total_quantity_sold
    from products p
    inner join order_items oi
    on oi.product_id = p.product_id
    group by p.product_id, p.product_name 
    having sum(oi.quantity) > 1
)
select product_id, product_name, total_quantity_sold
from TotalQuantity;

-- 6) Find the total revenue generated by each payment method.
select * from payments;
with TotalRevenue As (
	select payment_method,
    sum(amount) as total_revenue
    from payments
    where payment_status = 'completed' & 'pending'
    group by payment_method
)
select payment_method, total_revenue from TotalRevenue;


-- Level 8) Window Functions.
-- ROW_NUMBER()
select product_name,
	price,
    ROW_NUMBER() over(order by price desc) as row_num
from products;

-- Difference between ROW_NUMBER(), RANK(), and DENSE_RANK()
select 
	product_name,
    price,
    rank() over(order by price desc) as product_rank,
    dense_rank() over(order by price desc) as dense_product_rank
from products;

-- Find the rank of every product based on price, but this time rank products within their own category.
select product_name,
	category,
    price,
    rank() over(partition by category order by price desc) category_rank
from products;

-- Find the highest-priced product in each category using ROW_NUMBER().
select
	product_name,
    category,
    price,
    row_number() over(partition by category order by price desc)row_num
from products;

with HighestCategoryOfEach As (
	select
	product_name,
    category,
    price,
    row_number() over(partition by category order by price desc)row_num
	from products
)
select product_name,
    category,
    price,
    row_num
from HighestCategoryOfEach where row_num = 1;

-- Running Total using SUM() OVER()
-- Suppose we want to calculate a running total of order amounts.
describe orders;
select
	order_id,
    total_amount,
    sum(total_amount)
    over(order by order_id) running_total
from orders;

-- PARTITION BY with SUM()
-- Suppose we want to calculate a separate running total for each order status.
-- For example, Completed orders should have their own running total, and Pending orders should have another.
select 
	order_id,
    order_status,
	total_amount,
    sum(total_amount)
    over(partition by order_status order by order_id) as running_total
from orders;

-- LAG()
-- LAG() is used to retrieve a value from the previous row.
select 
	order_id,
    total_amount,
    lag(total_amount) 
    over(order by order_id) As previous_order_amount
from orders;

-- Find the difference between the current order amount and the previous order amount.
select
	order_id,
    total_amount,
    lag(total_amount)
    over(order by order_id) as previous_order_amount,
    total_amount - lag(total_amount)
    over(order by order_id) as difference_amount
from orders;

-- LEAD()
-- LEAD() is the opposite of LAG().
select 
	order_id,
    total_amount,
    lead(total_amount) 
    over(order by order_id) As next_order_amount
from orders;

-- Compare Previous and Next Order Amounts
select 
	order_id,
    total_amount,
    lag(total_amount) 
    over(order by order_id) As previous_order_amount,
    lead(total_amount) 
    over(order by order_id) As next_order_amount
from orders;


-- AVG() OVER()
-- Find each product's price and the average price of all products in the same result.
select 
	Product_name,
    category,
    price,
    avg(price)
    over() As average_price
from products;

-- Find the average price within each category.
select 
	Product_name,
    category,
    price,
    avg(price)
    over(partition by category) As average_price
from products;

-- Find each product's price and compare it with the average price of its category.
select
	product_name,
    category,
    price,
    avg(price)
    over(partition by category) As category_average,
    price - avg(price)
    over(partition by category) As price_difference
from products;

-- Find the highest-priced product in each category, displaying:
select 
	product_name,
    category,
    price,
    max(price)
    over(partition by category) As highest_price
from products;

with highest_Price_product As (
	select 
	product_name,
    category,
    price,
    max(price)
    over(partition by category) As highest_price,
    row_number() over(partition by category order by price desc) As row_num
	from products
)
select
	product_name,
    category,
    price,
    row_num
from highest_Price_product where row_num = 1;

with highest_Price_product As (
	select 
	product_name,
    category,
    price,
    max(price)
    over(partition by category) As highest_price,
    row_number() over(partition by category order by price desc) As row_num
	from products
)
select
	product_name,
    category,
    price,
    row_num
from highest_Price_product where row_num = 2;