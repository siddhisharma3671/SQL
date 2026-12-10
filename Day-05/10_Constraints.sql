
-- SQL DAY 5: CONSTRAINTS

CREATE DATABASE Day5_Practice;
USE Day5_Practice;

-- 1. Parent Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE NOT NULL
);

-- 2. Employee Table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    salary INT DEFAULT 20000,
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES Department(dept_id)
);

-- 3. Insert Departments
INSERT INTO Department
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Sales');

-- 4. Insert Employees
INSERT INTO Employee
(emp_id, emp_name, email, age, dept_id)
VALUES
(101, 'Rahul', 'rahul@gmail.com', 22, 1),
(102, 'Priya', 'priya@gmail.com', 24, 2),
(103, 'Aman', 'aman@gmail.com', 21, 1);

-- 5. Display Employees
SELECT * FROM Employee;

-- 6. Display Departments
SELECT * FROM Department;
