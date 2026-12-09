use ecommerce_oltp;
Show databases;

delimiter //
create procedure  ID()
begin

end //
delimiter ;

DELIMITER //

CREATE PROCEDURE GetAllProducts()
BEGIN
    SELECT * FROM products;
END //

DELIMITER ;

CALL GetAllProducts();

-- Instead of displaying all products, suppose you want to retrieve only 
-- one product using product_id.
delimiter //
create procedure  ID(in p_product_id Int)
begin
	select * from products where product_id = p_product_id;
end //
delimiter ;

call id(4);
call id(6);
call id(2);
call id(14);


delimiter //
create procedure  GetOrderBycustomerID(in customer_id int)
begin
	select * from orders 
    where order_id = customer_id ;
end //
delimiter ;

call GetOrderBycustomerID(4);

-- Create a procedure named GetOrdersByStatusAndAmount.
-- Requirements:
-- 1. Accept an order status.
-- 2. Accept a minimum order amount.
-- 3. Display orders matching both conditions.
-- 4. Display order_id, order_status, and total_amount. 
select * from orders;
delimiter //
create procedure  
	GetOrderByStatusAndAmount(in p_order_status varchar(30), in p_total_amount int)
begin
	select * from orders 
    where order_status = p_order_status 
    and 
    total_amount > p_total_amount ;
end //
delimiter ;

CALL GetOrderByStatusAndAmount('Delivered', 2000);


DELIMITER //

CREATE PROCEDURE GetTotalOrders(OUT total_orders INT)
BEGIN
    SELECT COUNT(*)
    INTO total_orders
    FROM orders;
END //

DELIMITER ;

CALL GetTotalOrders(@total);
SELECT @total;

DELIMITER //

CREATE PROCEDURE GetTotalSales(OUT total_sales DECIMAL(10,2))
BEGIN
    SELECT SUM(total_amount)
    INTO total_sales
    FROM orders;
END //

DELIMITER ;
CALL GetTotalSales(@sales);
SELECT @sales AS Total_Sales;

DELIMITER //

CREATE PROCEDURE CalculateBonus(INOUT amount DECIMAL(10,2))
BEGIN
    SET amount = amount + 1000;
END //

DELIMITER ;
SET @salary = 25000;
CALL CalculateBonus(@salary);
SELECT @salary AS Updated_Salary;

-- IF–ELSE Conditions in Stored Procedures
DELIMITER //

CREATE PROCEDURE CheckOrderValue(IN p_order_id INT)
BEGIN
    DECLARE v_amount DECIMAL(10,2);

    SELECT total_amount
    INTO v_amount
    FROM orders
    WHERE order_id = p_order_id;

    IF v_amount > 20000 THEN
        SELECT 'High Value Order' AS Order_Category;

    ELSEIF v_amount > 5000 THEN
        SELECT 'Medium Value Order' AS Order_Category;

    ELSE
        SELECT 'Low Value Order' AS Order_Category;
    END IF;

END //

DELIMITER ;
CALL CheckOrderValue(1);
CALL CheckOrderValue(4);
CALL CheckOrderValue(7);

select * from products;
Delimiter //
create procedure CheckProductStock(In P_Product_id int)
begin
	declare P_stock_quantity decimal(10,2);
    select stock_quantity into P_stock_quantity
    from products
    where product_id = P_Product_id;
    
    if P_stock_quantity > 50 THEN
        SELECT 'High Stock' AS Order_Category;
	elseif P_stock_quantity > 10 THEN
        SELECT 'Medium Stock' AS Order_Category;
	else
        SELECT 'low Stock' AS Stock_Status;
	end if;
end //
delimiter //
call CheckProductStock(1);
call CheckProductStock(4);
call CheckProductStock(7);

-- Loops in Stored Procedures
-- Loops allow us to execute a block of SQL statements repeatedly.

-- MySQL supports three main loop structures:
-- 1. LOOP
-- 2. WHILE
-- 3. REPEAT
DELIMITER //

CREATE PROCEDURE PrintNumbers()
BEGIN
    DECLARE counter INT DEFAULT 1;

    WHILE counter <= 5 DO
        SELECT counter;
        SET counter = counter + 1;
    END WHILE;

END //

DELIMITER ;
CALL PrintNumbers();

-- Create a stored procedure named PrintEvenNumbers.
Delimiter // 
create procedure PrintEvenNumbers()
begin
	declare Even_counter int default 2;
    while Even_counter <=10 do
		select Even_counter;
		set Even_counter = Even_counter + 2;
    end while;
end//
delimiter ;
call PrintEvenNumbers();

-- Repeat Loop.
DELIMITER //

CREATE PROCEDURE RepeatExample()
BEGIN
    DECLARE counter INT DEFAULT 1;

    REPEAT
        SELECT counter;
        SET counter = counter + 1;
    UNTIL counter > 5
    END REPEAT;

END //

DELIMITER ;
CALL RepeatExample();

-- Loop Statement.
DELIMITER //

CREATE PROCEDURE LoopExample()
BEGIN
    DECLARE counter INT DEFAULT 1;

    my_loop: LOOP

        SELECT counter;

        SET counter = counter + 1;

        IF counter > 5 THEN
            LEAVE my_loop;
        END IF;

    END LOOP my_loop;

END //

DELIMITER ;
CALL LoopExample();

DELIMITER //
CREATE PROCEDURE PrintNumbersLoop()
BEGIN 
	DECLARE counter INT DEFAULT 1;
    my_loop : Loop
		select counter;
        set counter = counter + 1;
        if counter > 10 then
			Leave my_loop;
		end if;
	end Loop my_loop;
end //
DELIMITER ;
CALL PrintNumbersLoop();

-- User-Defined Functions (UDFs).
DELIMITER //

CREATE FUNCTION CalculateGST(price DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN price * 0.18;
END //

DELIMITER ;

SELECT CalculateGST(1000) AS GST_Amount;

--  create a function named CalculateDiscount that:
-- - Accepts a product price.
-- - Calculates a 10% discount.
-- - Returns the discount amount.
DELIMITER //

CREATE FUNCTION CalculateDiscount(price DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN price / 10;
END //

DELIMITER ;
SELECT CalculateDiscount(2000) As Discount;

-- Using a function inside a query.
SELECT product_name, price,
	CalculateDiscount(price) as Discount
from products;

-- Create a function named CalculateFinalPrice that.
-- Accepts a product price.
-- Calculates a 10% discount.
-- Returns the final price after discount.
SELECT product_name, price,
	CalculateDiscount(price) as Discount,
    price - CalculateDiscount(price) As Final_Price
from products;

DELIMITER //

CREATE FUNCTION GetPriceCategory(price DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF price > 10000 THEN
        RETURN 'High Price';
    ELSEIF price > 5000 THEN
        RETURN 'Medium Price';
    ELSE
        RETURN 'Low Price';
    END IF;
END //

DELIMITER ;
SELECT GetPriceCategory(15000) AS Price_Category;

-- Create a function named GetStockStatus with these conditions:
-- 1. Stock greater than 50 → High Stock
-- 2. Stock greater than 10 → Medium Stock
-- 3. Otherwise → Low Stock
DELIMITER //
CREATE FUNCTION GetStockStatus(Stock_Status int)
RETURNS VARCHAR(20)
deterministic
BEGIN 
	IF Stock_Status > 50 THEN
		RETURN 'High stock';
	ELSEIF Stock_Status > 10 THEN
		RETURN 'Medium stock';
	ELSE
		RETURN 'Low stock';
	END IF;
END //
DELIMITER ;
SELECT GetStockStatus(7) AS STOCK_STATUS;

select * from products;
select Product_name, stock_quantity,
	GetStockStatus(stock_quantity) AS Stock_Status
from products;