
-- ==========================================
-- SQL PRACTICE REPOSITORY
-- Topic: Aggregate Functions
-- Table: Students
-- ==========================================

-- 1. Count total students
SELECT COUNT(*) AS Total_Students
FROM Students;

-- 2. Count students having marks
SELECT COUNT(marks) AS Students_With_Marks
FROM Students;

-- 3. Calculate total marks
SELECT SUM(marks) AS Total_Marks
FROM Students;

-- 4. Calculate average marks
SELECT AVG(marks) AS Average_Marks
FROM Students;

-- 5. Find highest marks
SELECT MAX(marks) AS Highest_Marks
FROM Students;

-- 6. Find lowest marks
SELECT MIN(marks) AS Lowest_Marks
FROM Students;

-- 7. Count unique departments
SELECT COUNT(DISTINCT department) AS Unique_Departments
FROM Students;

-- 8. Calculate average age
SELECT AVG(age) AS Average_Age
FROM Students;

-- 9. Calculate department-wise total marks
SELECT department, SUM(marks) AS Total_Marks
FROM Students
GROUP BY department;
