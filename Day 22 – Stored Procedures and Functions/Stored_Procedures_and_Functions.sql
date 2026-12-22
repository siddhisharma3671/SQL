# SQL Day 22 – Practical Queries

```sql
-- Create Database
CREATE DATABASE SQL_Day22;
USE SQL_Day22;

-- Create Employee Table
CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Insert Records
INSERT INTO Employee VALUES
(1, 'Rahul', 'IT', 40000),
(2, 'Priya', 'HR', 35000),
(3, 'Aman', 'IT', 50000),
(4, 'Neha', 'Sales', 30000),
(5, 'Riya', 'HR', 45000);

-- Q1. Display all employees using Stored Procedure

DELIMITER //

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM Employee;
END //

DELIMITER ;

CALL GetAllEmployees();


-- Q2. Display employees department-wise

DELIMITER //

CREATE PROCEDURE GetByDepartment(IN dept VARCHAR(50))
BEGIN
    SELECT *
    FROM Employee
    WHERE Department = dept;
END //

DELIMITER ;

CALL GetByDepartment('IT');


-- Q3. Display employees earning more than given salary

DELIMITER //

CREATE PROCEDURE HighSalary(IN amount DECIMAL(10,2))
BEGIN
    SELECT *
    FROM Employee
    WHERE Salary > amount;
END //

DELIMITER ;

CALL HighSalary(40000);


-- Q4. Count total employees using OUT parameter

DELIMITER //

CREATE PROCEDURE TotalEmployees(OUT total INT)
BEGIN
    SELECT COUNT(*) INTO total
    FROM Employee;
END //

DELIMITER ;

CALL TotalEmployees(@result);
SELECT @result;


-- Q5. Function to calculate 10% bonus

DELIMITER //

CREATE FUNCTION CalculateBonus(salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN salary * 0.10;
END //

DELIMITER ;

SELECT Name, Salary, CalculateBonus(Salary) AS Bonus
FROM Employee;


-- Q6. Function to calculate annual salary

DELIMITER //

CREATE FUNCTION AnnualSalary(salary DECIMAL(10,2))
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    RETURN salary * 12;
END //

DELIMITER ;

SELECT Name, Salary, AnnualSalary(Salary) AS AnnualSalary
FROM Employee;
```

**End of Day 22**
