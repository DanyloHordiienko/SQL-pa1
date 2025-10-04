DROP DATABASE if exists asign01;
CREATE DATABASE asign01;
USE asign01;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(30)
);

INSERT INTO Customers VALUES
	(1, 'John'),
	(2, 'Jane'),
	(3, 'Alice'),
	(4, 'Bob'),
	(5, 'Eve');

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(30),
    category VARCHAR(30),
    price DECIMAL(10)
);

INSERT INTO Products VALUES
	(1, 'Laptop', 'Electronics', 1200),
	(2, 'Phone', 'Electronics', 800),
	(3, 'Headphones', 'Electronics', 150),
	(4, 'Chair', 'Furniture', 300),
	(5, 'Table', 'Furniture', 120);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
);

INSERT INTO Orders Values
	(1, 1, '2025-02-01'),
	(2, 2, '2025-06-02'),
	(3, 3, '2025-08-05'),
	(4, 5, '2025-09-10'),
	(5, 4, '2025-09-25');

CREATE TABLE OrderDetails (
    orderdetail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO OrderDetails VALUES
	(1, 1, 1, 1),  
	(2, 1, 3, 2),  
	(3, 2, 2, 1),  
	(4, 3, 4, 3), 
	(5, 4, 5, 4),  
	(6, 5, 1, 6);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    orderdetail_id INT,
    payment_date DATE,
    amount DECIMAL(10)
);

INSERT INTO Payments VALUES
	(1, 1, '2025-02-05', 1200),
	(2, 2, '2025-02-07', 300),
	(3, 3, '2025-06-09', 800),
	(4, 4, '2025-08-11', 900),
	(5, 5, '2025-09-15', 480),
    (6, 6, '2025-09-26', 7200);
    
SELECT 
	c.customer_id,
    c.customer_name,
    o.order_id, 
    o.order_date,
    pr.product_name,
    od.orderdetail_id,
    od.quantity,
    p.payment_date,
    p.amount
FROM Customers c 
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Orderdetails od ON o.order_id = od.order_id
JOIN Products pr ON od.product_id = pr.product_id
JOIN Payments p ON od.orderdetail_id = p.orderdetail_id; 

WITH Customer_spends AS (
	SELECT c.customer_id,
		   c.customer_name,
           SUM(p.amount) as spends
	From Customers c 
    Join Orders o on c.customer_id = o.customer_id
    Join Orderdetails od on o.order_id = od.order_id
    Join Payments p on od.orderdetail_id = p.orderdetail_id
    Group by c.customer_id, c.customer_name
)

Select * from Customer_spends
Where spends > 800
Order by spends DESC
LIMIT 2;

WITH Customer_spends AS (
	SELECT c.customer_id,
		   c.customer_name,
           SUM(p.amount) as spends
	From Customers c 
    Join Orders o on c.customer_id = o.customer_id
    Join Orderdetails od on o.order_id = od.order_id
    Join Payments p on od.orderdetail_id = p.orderdetail_id
    Group by c.customer_id, c.customer_name
    Having spends > 1000
)

Select * from Customer_spends;


Select customer_name 
From customers 
Where customer_id IN(
	Select o.customer_id
    From Orders o 
    Join Orderdetails od on o.order_id = od.order_id
    Where od.product_id = 1 
);

Select customer_id, customer_name
From Customers 
Union
Select customer_id, order_id 
From Orders;







