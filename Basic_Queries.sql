
-- ==========================================
-- SQL PRACTICE REPOSITORY
-- Topic: Basic SQL Queries
-- Table: Students
-- ==========================================

-- 1. Display all student records
SELECT * FROM Students;

-- 2. Display only student names
SELECT name FROM Students;

-- 3. Display name and marks
SELECT name, marks FROM Students;

-- 4. Display unique departments
SELECT DISTINCT department FROM Students;

-- 5. Students scoring above 80
SELECT * FROM Students
WHERE marks > 80;

-- 6. Students belonging to CSE
SELECT * FROM Students
WHERE department = 'CSE';

-- 7. Students aged 20
SELECT * FROM Students
WHERE age = 20;

-- 8. Sort students by marks (ascending)
SELECT * FROM Students
ORDER BY marks ASC;

-- 9. Sort students by marks (descending)
SELECT * FROM Students
ORDER BY marks DESC;

-- 10. Display top 3 students
SELECT * FROM Students
ORDER BY marks DESC
LIMIT 3;
