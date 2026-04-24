-- Tạo database
CREATE DATABASE Hackathon_004;
USE Hackathon_004;

-- Tạo bảng

-- Customer
CREATE TABLE Customer(
	customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL UNIQUE,
    customer_phone VARCHAR(15) NOT NULL UNIQUE,
    customer_address VARCHAR(255) NOT NULL
);
-- Product
CREATE TABLE Product(
	product_id VARCHAR(5) PRIMARY KEY NOT NULL,
    product_name VARCHAR(50) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    category VARCHAR(20) NOT NULL,
    stock_quantity INT NOT NULL
);
-- Orders
CREATE TABLE Orders(
	order_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    customer_id VARCHAR(5), 
    product_id VARCHAR(5),
    order_date DATE NOT NULL,
    order_quantity INT NOT NULL,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
-- Payment
CREATE TABLE Payment(
	payment_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- chèn dữ liệu

-- Customer
INSERT INTO Customer (customer_id, customer_name, customer_email, customer_phone, customer_address)
VALUES 
	('C001','Nguyen Anh Tu','tu.nguyen@example.com','0987654321','Hanoi'),
    ('C002','Tran Thi Mai','mai.tran@example.com','0987654322','Ho Chi Minh'),
    ('C003','Le Minh Hoang','hoang.le@example.com','0987654323','Danang'),
    ('C004','Pham Hoang Nam','nam.pham@example.com','0987654324','Hue'),
    ('C005','Vu Minh Thu','thu.vu@example.com','0987654325','Hai Phong');
-- Product
INSERT INTO Product (product_id, product_name, category, product_price, stock_quantity)
VALUES 
	('P001','Laptop Dell','Electronics',15000,10),
    ('P002','iPhone 15','Electronics',20000,5),
    ('P003','T-Shirt','Clothing',200,50),
    ('P004','Running Shoes','Footwear',1500,20),
    ('P005','Table Lamp','Furniture',500,15);
-- Orders
INSERT INTO Orders (order_id, customer_id, product_id, order_date, order_quantity, total_amount)
VALUES 
	(1,'C001','P001','2025-06-01',1,15000),
    (2,'C002','P002','2025-06-02',2,400),
    (3,'C003','P003','2025-06-03',1,20000),
    (4,'C004','P004','2025-06-04',1,1500),
    (5,'C005','P005','2025-06-04',2,30000);
-- Payment
INSERT INTO Payment (payment_id, order_id, payment_date, payment_method, payment_status)
VALUES
	(1,1,'2025-06-01','Banking','Paid'),
    (2,2,'2025-06-02','Cash','Paid'),
    (3,3,'2025-06-03','Credit Card','Paid'),
    (4,4,'2025-06-04','Banking','Pending'),
    (5,5,'2025-06-05','Credit Crard','Paid');

-- cập nhật

 -- 3
 UPDATE Customer
 SET customer_phone = '0999888777'
 WHERE customer_id = 'C001';
 -- 4
 UPDATE Product
 SET stock_quantity = stock_quantity + 50,
	 product_price = product_price * 1.1
WHERE product_id = 'P003';
-- 5
DELETE FROM Payment	

WHERE payment_status = 'Pending' AND payment_method = 'Baking';
-- 6
SELECT product_id, product_name, product_price
FROM Product
WHERE category = 'Electronics' AND product_price > 10000;
-- 7
SELECT customer_name, customer_email, customer_address
FROM Customer
WHERE customer_name LIKE 'Nguyen%';
-- 8
SELECT order_id, order_date, total_amount
FROM Orders
ORDER BY total_amount DESC ;
-- 9
SELECT * 
FROM Payment
LIMIT 3;
-- 10
SELECT product_id, product_name 
FROM Product
LIMIT 3 OFFSET 2;
-- 11
SELECT 
	order_id,
    o.customer_name,
    product_name,
	total_amount
    FROM Orders o
    JOIN o.customer_name ON o.customer_id = customer_id
    
    where
		total_amount > 1000;
-- 12
SELECT
	product_id,
    product_name,
    order_id
    FROM Product p;
    
-- 13
	SELECT category, Total_Revenue
    FROM Product
    WHERE (SELECT 
			SUM(order_quantity*total_amount) AS Total_Revenue
			FROM Orders
            GROUP BY product_id
			)
             GROUP BY category;
		
