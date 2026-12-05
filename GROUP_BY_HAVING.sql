
-- ==========================================
-- SQL PRACTICE REPOSITORY
-- Topic: GROUP BY and HAVING
-- Table: Students
-- ==========================================

-- 1. Count students department-wise
SELECT department, COUNT(*) AS Total_Students
FROM Students
GROUP BY department;

-- 2. Calculate average marks department-wise
SELECT department, AVG(marks) AS Average_Marks
FROM Students
GROUP BY department;

-- 3. Find highest marks in each department
SELECT department, MAX(marks) AS Highest_Marks
FROM Students
GROUP BY department;

-- 4. Find lowest marks in each department
SELECT department, MIN(marks) AS Lowest_Marks
FROM Students
GROUP BY department;

-- 5. Calculate total marks department-wise
SELECT department, SUM(marks) AS Total_Marks
FROM Students
GROUP BY department;

-- 6. Departments having more than 2 students
SELECT department, COUNT(*) AS Total_Students
FROM Students
GROUP BY department
HAVING COUNT(*) > 2;

-- 7. Departments having average marks above 80
SELECT department, AVG(marks) AS Average_Marks
FROM Students
GROUP BY department
HAVING AVG(marks) > 80;

-- 8. Count students in each department
-- who scored more than 75
SELECT department, COUNT(*) AS Total_Students
FROM Students
WHERE marks > 75
GROUP BY department;

-- 9. Find departments with total marks above 200
SELECT department, SUM(marks) AS Total_Marks
FROM Students
GROUP BY department
HAVING SUM(marks) > 200;

-- 10. Display average marks in descending order
SELECT department, AVG(marks) AS Average_Marks
FROM Students
GROUP BY department
ORDER BY Average_Marks DESC;
