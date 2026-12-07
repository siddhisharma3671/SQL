
-- SQL Practice - Day 3
-- Topic: SQL JOINS

CREATE DATABASE JoinPractice;
USE JoinPractice;

-- Create Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

-- Create Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Product VARCHAR(50),
    Amount INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert Customer Records
INSERT INTO Customers VALUES
(1, 'Rahul', 'Delhi'),
(2, 'Priya', 'Noida'),
(3, 'Aman', 'Ghaziabad'),
(4, 'Sneha', 'Delhi'),
(5, 'Rohit', 'Meerut');

-- Insert Order Records
INSERT INTO Orders VALUES
(101, 1, 'Laptop', 50000),
(102, 2, 'Mobile', 20000),
(103, 1, 'Keyboard', 1500),
(104, 3, 'Mouse', 800),
(105, 6, 'Monitor', 12000);

-- 1. INNER JOIN
-- Display customers who have placed orders

SELECT Customers.CustomerName,
       Orders.Product,
       Orders.Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 2. LEFT JOIN
-- Display all customers, including those without orders

SELECT Customers.CustomerName,
       Orders.Product,
       Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 3. RIGHT JOIN
-- Display all orders, including unmatched orders

SELECT Customers.CustomerName,
       Orders.Product,
       Orders.Amount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 4. CROSS JOIN
-- Display all possible customer and order combinations

SELECT Customers.CustomerName,
       Orders.Product
FROM Customers
CROSS JOIN Orders;

-- 5. Find customers who have not placed any orders

SELECT Customers.CustomerName
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;

-- 6. Find total order amount for each customer

SELECT Customers.CustomerName,
       SUM(Orders.Amount) AS Total_Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName;
