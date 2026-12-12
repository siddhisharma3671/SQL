
-- =====================================
-- SQL PREPARATION - DAY 08
-- TOPIC: CASE STATEMENTS
-- =====================================

CREATE DATABASE Day8_Practice;

USE Day8_Practice;

-- Create Students Table

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    marks INT,
    city VARCHAR(30)
);

-- Insert Records

INSERT INTO Students VALUES
(1, 'Aarav', 'CSE', 92, 'Delhi'),
(2, 'Priya', 'IT', 78, 'Noida'),
(3, 'Rahul', 'CSE', 55, 'Ghaziabad'),
(4, 'Sneha', 'ECE', 35, 'Delhi'),
(5, 'Karan', 'IT', 88, 'Meerut'),
(6, 'Anjali', 'CSE', 67, 'Noida');

SELECT * FROM Students;


-- =====================================
-- 1. SIMPLE CASE STATEMENT
-- =====================================

SELECT name, department,
CASE department
    WHEN 'CSE' THEN 'Computer Science'
    WHEN 'IT' THEN 'Information Technology'
    WHEN 'ECE' THEN 'Electronics'
    ELSE 'Other Department'
END AS department_name
FROM Students;


-- =====================================
-- 2. CASE WITH CONDITIONS
-- =====================================

SELECT name, marks,
CASE
    WHEN marks >= 90 THEN 'A Grade'
    WHEN marks >= 75 THEN 'B Grade'
    WHEN marks >= 60 THEN 'C Grade'
    WHEN marks >= 40 THEN 'D Grade'
    ELSE 'Fail'
END AS grade
FROM Students;


-- =====================================
-- 3. CASE WITH PASS/FAIL
-- =====================================

SELECT name, marks,
CASE
    WHEN marks >= 40 THEN 'Pass'
    ELSE 'Fail'
END AS result
FROM Students;


-- =====================================
-- 4. CASE WITH UPDATE
-- =====================================

ALTER TABLE Students
ADD COLUMN performance VARCHAR(30);

UPDATE Students
SET performance =
CASE
    WHEN marks >= 90 THEN 'Excellent'
    WHEN marks >= 75 THEN 'Good'
    WHEN marks >= 50 THEN 'Average'
    ELSE 'Needs Improvement'
END;

SELECT * FROM Students;


-- =====================================
-- 5. CASE WITH ORDER BY
-- =====================================

SELECT name, marks
FROM Students
ORDER BY
CASE
    WHEN marks >= 90 THEN 1
    WHEN marks >= 75 THEN 2
    WHEN marks >= 50 THEN 3
    ELSE 4
END;


-- =====================================
-- 6. CASE WITH AGGREGATE FUNCTION
-- =====================================

SELECT
SUM(CASE WHEN marks >= 40 THEN 1 ELSE 0 END)
AS passed_students
FROM Students;


-- Count Failed Students

SELECT
SUM(CASE WHEN marks < 40 THEN 1 ELSE 0 END)
AS failed_students
FROM Students;


-- =====================================
-- 7. CASE WITH GROUP BY
-- =====================================

SELECT
CASE
    WHEN marks >= 75 THEN 'Good Performance'
    ELSE 'Needs Improvement'
END AS performance_category,
COUNT(*) AS total_students
FROM Students
GROUP BY performance_category;


-- =====================================
-- END OF DAY 08
-- =====================================
