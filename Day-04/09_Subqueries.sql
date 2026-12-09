
-- =====================================
-- DAY 04: SQL SUBQUERIES
-- Topic: Single-row, Multiple-row,
-- Correlated Subquery and EXISTS
-- =====================================

-- Create Employees table

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

-- Insert sample data

INSERT INTO Employees VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Priya', 'HR', 30000),
(3, 'Aman', 'IT', 60000),
(4, 'Neha', 'HR', 40000),
(5, 'Karan', 'Sales', 70000);

-- 1. Employees earning more than
-- average salary

SELECT *
FROM Employees
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
);

-- 2. Employee earning maximum salary

SELECT *
FROM Employees
WHERE salary = (
    SELECT MAX(salary)
    FROM Employees
);

-- 3. Employees working in IT or HR

SELECT *
FROM Employees
WHERE department IN (
    SELECT department
    FROM Employees
    WHERE department IN ('IT', 'HR')
);

-- 4. Employees earning more than
-- their department average

SELECT *
FROM Employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
    WHERE department = e.department
);

-- 5. Using EXISTS

SELECT *
FROM Employees e
WHERE EXISTS (
    SELECT 1
    FROM Employees
    WHERE department = e.department
);

-- 6. Find employees earning
-- less than average salary

SELECT *
FROM Employees
WHERE salary < (
    SELECT AVG(salary)
    FROM Employees
);

-- 7. Find employees earning
-- second highest distinct salary

SELECT MAX(salary)
FROM Employees
WHERE salary < (
    SELECT MAX(salary)
    FROM Employees
);

-- =====================================
-- END OF DAY 04
-- =====================================
