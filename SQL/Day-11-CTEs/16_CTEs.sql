
-- SQL Day 11: Common Table Expressions (CTEs)

-- 1. Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    marks INT,
    salary INT
);

-- 2. Insert Sample Data
INSERT INTO Students VALUES
(1, 'Aman', 'CSE', 85, 40000),
(2, 'Riya', 'IT', 90, 45000),
(3, 'Rahul', 'CSE', 75, 35000),
(4, 'Priya', 'IT', 95, 50000),
(5, 'Karan', 'ECE', 80, 30000),
(6, 'Neha', 'CSE', 92, 48000);

-- 3. Basic CTE
WITH HighScorers AS (
    SELECT *
    FROM Students
    WHERE marks > 80
)
SELECT *
FROM HighScorers;

-- 4. CTE with GROUP BY
WITH DepartmentAverage AS (
    SELECT department, AVG(marks) AS avg_marks
    FROM Students
    GROUP BY department
)
SELECT *
FROM DepartmentAverage;

-- 5. CTE with WHERE
WITH DepartmentAverage AS (
    SELECT department, AVG(marks) AS avg_marks
    FROM Students
    GROUP BY department
)
SELECT *
FROM DepartmentAverage
WHERE avg_marks > 85;

-- 6. Multiple CTEs
WITH HighScorers AS (
    SELECT *
    FROM Students
    WHERE marks > 80
),
TopStudents AS (
    SELECT *
    FROM HighScorers
    WHERE marks > 90
)
SELECT *
FROM TopStudents;

-- 7. CTE to find maximum salary per department
WITH MaxSalary AS (
    SELECT department, MAX(salary) AS max_salary
    FROM Students
    GROUP BY department
)
SELECT *
FROM MaxSalary;

-- 8. CTE to find second highest salary
WITH SalaryRank AS (
    SELECT salary,
           DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM Students
)
SELECT DISTINCT salary
FROM SalaryRank
WHERE rnk = 2;
