-- Day 23: SQL Constraints

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    City VARCHAR(30) DEFAULT 'Delhi'
);

-- Insert records
INSERT INTO Students VALUES
(1, 'Rahul', 'rahul@gmail.com', 20, 'Delhi'),
(2, 'Priya', 'priya@gmail.com', 22, DEFAULT),
(3, 'Aman', 'aman@gmail.com', 19, 'Noida');

-- Display records
SELECT * FROM Students;

-- Foreign Key Example
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- Insert Department
INSERT INTO Department VALUES
(101, 'IT'),
(102, 'HR');

-- Insert Employee
INSERT INTO Employee VALUES
(1, 'Rohit', 101),
(2, 'Neha', 102);

-- Join tables
SELECT Employee.EmpName, Department.DeptName
FROM Employee
INNER JOIN Department
ON Employee.DeptID = Department.DeptID;
