-- ==========================================
-- SQL DAY 21: VIEWS AND INDEXES
-- ==========================================

-- 1. Create Employee Table

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50),
    salary INT
);

-- 2. Insert Records

INSERT INTO Employee VALUES
(1, 'Rahul', 'rahul@gmail.com', 'IT', 30000),
(2, 'Priya', 'priya@gmail.com', 'HR', 40000),
(3, 'Aman', 'aman@gmail.com', 'IT', 35000),
(4, 'Riya', 'riya@gmail.com', 'Finance', 45000),
(5, 'Karan', 'karan@gmail.com', 'HR', 38000);

-- ==========================================
-- PART A: VIEWS
-- ==========================================

-- Q1. Create a View displaying employee names and departments.

CREATE VIEW Employee_View AS
SELECT name, department
FROM Employee;

-- Display View
SELECT * FROM Employee_View;


-- Q2. Create a View showing only IT employees.

CREATE VIEW IT_View AS
SELECT *
FROM Employee
WHERE department = 'IT';

SELECT * FROM IT_View;


-- Q3. Create a View showing department-wise average salary.

CREATE VIEW Dept_Avg_Salary AS
SELECT department, AVG(salary) AS avg_salary
FROM Employee
GROUP BY department;

SELECT * FROM Dept_Avg_Salary;


-- Q4. Update employee salary through an updatable View.

UPDATE IT_View
SET salary = 50000
WHERE emp_id = 1;


-- Q5. Drop a View.

DROP VIEW Employee_View;


-- ==========================================
-- PART B: INDEXES
-- ==========================================

-- Q6. Create an Index on employee name.

CREATE INDEX idx_emp_name
ON Employee(name);


-- Q7. Create a Unique Index on email.

CREATE UNIQUE INDEX idx_emp_email
ON Employee(email);


-- Q8. Create a Composite Index.

CREATE INDEX idx_dept_salary
ON Employee(department, salary);


-- Q9. Retrieve employees with salary greater than 35000.

SELECT *
FROM Employee
WHERE salary > 35000;


-- Q10. Find employees belonging to IT department.

SELECT *
FROM Employee
WHERE department = 'IT';


-- Q11. Delete the name Index.

DROP INDEX idx_emp_name ON Employee;


-- Q12. Delete the composite Index.

DROP INDEX idx_dept_salary ON Employee;


-- Q13. Delete the unique email Index.

DROP INDEX idx_emp_email ON Employee;


-- ==========================================
-- END OF DAY 21
-- ==========================================
