
-- DAY 16: SQL VIEWS AND INDEXES

-- 1. Create Employees Table

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT
);

-- 2. Insert Records

INSERT INTO Employees VALUES
(1, 'Aman', 'IT', 50000),
(2, 'Riya', 'HR', 40000),
(3, 'Karan', 'IT', 60000),
(4, 'Neha', 'Sales', 45000),
(5, 'Priya', 'HR', 55000);

-- 3. Display All Employees

SELECT * FROM Employees;

-- 4. Create HR View

CREATE VIEW HR_Employees AS
SELECT emp_id, emp_name, salary
FROM Employees
WHERE department = 'HR';

-- 5. Display View

SELECT * FROM HR_Employees;

-- 6. Create Index on Salary

CREATE INDEX idx_salary
ON Employees(salary);

-- 7. Create Index on Employee Name

CREATE INDEX idx_emp_name
ON Employees(emp_name);

-- 8. Create Composite Index

CREATE INDEX idx_department_salary
ON Employees(department, salary);

-- 9. Query using indexed column

SELECT *
FROM Employees
WHERE salary > 45000;

-- 10. Replace View

CREATE OR REPLACE VIEW HR_Employees AS
SELECT emp_id, emp_name, salary
FROM Employees
WHERE department = 'HR'
AND salary > 45000;

-- 11. Display Updated View

SELECT * FROM HR_Employees;

-- 12. Drop Employee Name Index

DROP INDEX idx_emp_name
ON Employees;

-- 13. Drop View

DROP VIEW HR_Employees;
