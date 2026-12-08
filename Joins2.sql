
-- ==========================================
-- SQL PRACTICE
-- DAY 3: SQL JOINS
-- ==========================================

CREATE DATABASE JoinPractice;

USE JoinPractice;

-- 1. Create Customers Table

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

-- 2. Create Orders Table

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);

-- 3. Insert Customers

INSERT INTO Customers VALUES
(1, 'Aman', 'Delhi'),
(2, 'Riya', 'Noida'),
(3, 'Rahul', 'Ghaziabad'),
(4, 'Priya', 'Delhi');

-- 4. Insert Orders

INSERT INTO Orders VALUES
(101, 1, 2500),
(102, 2, 1500),
(103, 2, 3000),
(104, 5, 2000);

-- ==========================================
-- 5. INNER JOIN
-- Returns matching records from both tables
-- ==========================================

SELECT
    Customers.customer_name,
    Orders.order_id,
    Orders.amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- ==========================================
-- 6. LEFT JOIN
-- Returns all records from left table
-- ==========================================

SELECT
    Customers.customer_name,
    Orders.order_id,
    Orders.amount
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- ==========================================
-- 7. RIGHT JOIN
-- Returns all records from right table
-- ==========================================

SELECT
    Customers.customer_name,
    Orders.order_id,
    Orders.amount
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- ==========================================
-- 8. CROSS JOIN
-- Returns all possible combinations
-- ==========================================

SELECT
    Customers.customer_name,
    Orders.order_id
FROM Customers
CROSS JOIN Orders;


-- ==========================================
-- 9. Find customers who have not placed orders
-- ==========================================

SELECT
    Customers.customer_name
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;


-- ==========================================
-- 10. Calculate total order amount per customer
-- ==========================================

SELECT
    Customers.customer_name,
    SUM(Orders.amount) AS total_amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_name;


-- ==========================================
-- 11. Customers having total orders > 2000
-- ==========================================

SELECT
    Customers.customer_name,
    SUM(Orders.amount) AS total_amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_name
HAVING SUM(Orders.amount) > 2000;
