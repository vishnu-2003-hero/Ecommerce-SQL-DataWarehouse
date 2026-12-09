-- Triggers.
use ecommerce_oltp;
-- After Insert (Trigger)
SELECT product_id, product_name, stock_quantity
FROM products
WHERE product_id = 1;

DELIMITER //
CREATE TRIGGER ReduceProductStock
after insert on order_items
for each row
begin
	update products
		set stock_quantity = stock_quantity - new.quantity
        where product_id = new.product_id;
end //
DELIMITER ;
SELECT order_id, customer_id, order_status
FROM orders
ORDER BY order_id;

INSERT INTO orders
(customer_id, order_date, order_status, total_amount)
VALUES
(10, CURDATE(), 'Pending', 110000);

SELECT *
FROM orders
ORDER BY order_id DESC
LIMIT 1;

INSERT INTO order_items
(order_id, product_id, quantity, unit_price, subtotal)
VALUES
(16, 1, 2, 55000, 110000);

SELECT product_name, stock_quantity
FROM products
WHERE product_id = 1;

-- Before Insert (Trigger)
DELIMITER //

CREATE TRIGGER CheckProductStock
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    DECLARE v_stock INT;

    SELECT stock_quantity
    INTO v_stock
    FROM products
    WHERE product_id = NEW.product_id;

    IF NEW.quantity > v_stock THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;
END //

DELIMITER ;

select * from products;
select * from orders;
select * from order_items;

Insert into order_items
(order_id, product_id, quantity, unit_price, subtotal)
values
(16, 1, 30, 55000, 1650000);

SELECT product_name, stock_quantity
FROM products
WHERE product_id = 1;

-- UPDATE Triggers.
-- BEFORE UPDATE
create Table Product_Price_History (
	history_id int auto_increment primary key,
    product_id int,
    old_price decimal(10,2),
    new_price decimal(10,2),
    changed_at timestamp default current_timestamp
);

-- After Update Trigger
 DELIMITER //
CREATE TRIGGER TrackProductPrice
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO Product_Price_History
        (product_id, old_price, new_price)
        VALUES
        (OLD.product_id, OLD.price, NEW.price);
    END IF;
END //
DELIMITER ;

select product_id, product_name, price from products
where product_id = 1;

update products set price = 56000 
where product_id = 1;

select * from Product_Price_History;

SHOW TRIGGERS;

-- BEFORE UPDATE Trigger
DELIMITER //
CREATE TRIGGER ValidateProductPrice
before update on products
for each row
begin
	if new.price <=0 then
		signal sqlstate '45000'
		set message_text = 'Product price must be greater than zero';
    end if;
end //
DELIMITER ;

update products 
set price = -100
where product_id = 1;

-- DELETE TRIGGERS.
-- BEFORE DELETE
CREATE TABLE Deleted_Products (
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER BackupDeletedProduct
before delete on products
for each row
begin
	insert into Deleted_Products
    (product_id, product_name, category, price)
    values
    (old.product_id, old.product_name, old.category, old.price);
end //
DELIMITER ;

INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES
('Test Product', 'Testing', 100, 10);

SELECT *
FROM products
WHERE product_name = 'Test Product';
DELETE FROM products
WHERE product_id = 16;

SELECT *
FROM Deleted_Products
WHERE product_id = 16;

-- AFTER DELETE
CREATE TABLE Product_Delete_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
create TRIGGER LogProductDeletion
after delete on products
for each row
begin 
	insert into Product_Delete_Log
    (product_id, product_name, price)
    values
    (old.product_id, old.product_name, old.price);
end //
DELIMITER ;

INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES
('Delete Test', 'Testing', 500, 5);

select * from products where product_name = 'Delete Test' ;

DELETE FROM products
WHERE product_id = 17;

SELECT * FROM Product_Delete_Log;

show tables;
select * from deleted_products;

-- Views.
create view Customer_Order_Details As
select 
	c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.order_status,
    o.total_amount
from customers c
join orders o
on c.customer_id = o.customer_id;

select * from Customer_Order_Details;
SELECT *
FROM Customer_Order_Details
WHERE order_status = 'Delivered';

-- Create a View named Product_Details that displays:
-- 1. product_id
-- 2. product_name
-- 3. category
-- 4. price
-- 5. stock_quantity
create view Product_details As
select 
	product_id,
    product_name,
    category,
    price,
    stock_quantity
from products;
select * from products;

select * from Product_details where price > 10000;

-- Create a View named Order_Payment_Details that displays:
-- From orders:
-- - order_id
-- - customer_id
-- - order_status
-- - total_amount
-- From payments:
-- - payment_method
-- - payment_status
-- - amount
select * from payments;
-- DROP VIEW IF EXISTS Order_Payment_Details;

create view Order_Payment_Details As
select
	o.order_id,
	o.customer_id,
	o.order_status,
	o.total_amount,
    p.payment_method,
	p.payment_status,
	p.amount
from orders o
inner join Payments p
on o.order_id = p.order_id;
select * from Order_Payment_Details;

-- Indexes and Query Optimization.

create index idx_product_category
on products(category);
show index from products;
select * from products;

select * from products where category = 'Electronics';
Explain select * from products where category = 'Electronics';

CREATE INDEX idx_customer_status
ON orders(customer_id, order_status);
SHOW INDEX FROM orders;

EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 5
AND order_status = 'Delivered';

-- Query Optimization.
select product_id, product_name, price from products;
select * from customers limit 5;


-- Write a query to:
-- 1. Retrieve product_name, category, and price.
-- 2. Display products costing more than 5,000.
-- 3. Sort them by price from highest to lowest.
-- 4. Display only the first 5 results.
select product_name, category, price 
from products where price > 5000 
order by price desc limit 5;

EXPLAIN
SELECT *
FROM products
WHERE category = 'Electronics';

EXPLAIN
SELECT *
FROM products
WHERE product_name = 'Laptop';

-- Transactions and TCL.
START TRANSACTION;

UPDATE products
SET price = 57000
WHERE product_id = 1;

COMMIT;

select product_name, price from products
where product_name = 'Laptop';

start transaction;
update products set price = 60000 where product_id = 1;

SELECT product_id, product_name, price
FROM products
WHERE product_id = 1;

rollback;

START TRANSACTION;

UPDATE products
SET price = 58000
WHERE product_id = 1;

COMMIT;

SELECT @@autocommit;
