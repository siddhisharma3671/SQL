
-- ==========================================
-- SQL DAY 06: STRING AND DATE FUNCTIONS
-- ==========================================

-- Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    course VARCHAR(50),
    admission_date DATE
);

-- Insert Data
INSERT INTO Students VALUES
(1, 'siddhi', 'Delhi', 'Computer Science', '2024-08-10'),
(2, 'RAHUL', 'Mumbai', 'Information Technology', '2024-07-15'),
(3, 'Priya', 'Pune', 'Computer Science', '2024-09-20'),
(4, 'Aman', 'Delhi', 'Electronics', '2024-06-05'),
(5, 'Neha', 'Jaipur', 'Information Technology', '2024-08-25');

-- Display All Records
SELECT * FROM Students;

-- ==========================================
-- STRING FUNCTIONS
-- ==========================================

-- 1. UPPER()
SELECT UPPER(name) AS uppercase_name
FROM Students;

-- 2. LOWER()
SELECT LOWER(name) AS lowercase_name
FROM Students;

-- 3. LENGTH()
SELECT name, LENGTH(name) AS name_length
FROM Students;

-- 4. CHAR_LENGTH()
SELECT name, CHAR_LENGTH(name) AS character_count
FROM Students;

-- 5. CONCAT()
SELECT CONCAT(name, ' - ', city) AS student_details
FROM Students;

-- 6. SUBSTRING()
SELECT name, SUBSTRING(name, 1, 3) AS short_name
FROM Students;

-- 7. TRIM()
SELECT TRIM('   Hello SQL   ') AS clean_text;

-- 8. REPLACE()
SELECT REPLACE(course, 'Computer Science', 'CSE')
AS updated_course
FROM Students;

-- 9. LEFT()
SELECT name, LEFT(name, 3) AS first_three
FROM Students;

-- 10. RIGHT()
SELECT name, RIGHT(name, 3) AS last_three
FROM Students;

-- ==========================================
-- DATE FUNCTIONS
-- ==========================================

-- 11. CURDATE()
SELECT CURDATE() AS current_date;

-- 12. NOW()
SELECT NOW() AS current_datetime;

-- 13. YEAR()
SELECT name, YEAR(admission_date) AS admission_year
FROM Students;

-- 14. MONTH()
SELECT name, MONTH(admission_date) AS admission_month
FROM Students;

-- 15. DAY()
SELECT name, DAY(admission_date) AS admission_day
FROM Students;

-- 16. DATEDIFF()
SELECT name,
DATEDIFF(CURDATE(), admission_date) AS days_since_admission
FROM Students;

-- 17. DATE_FORMAT()
SELECT name,
DATE_FORMAT(admission_date, '%d-%m-%Y') AS formatted_date
FROM Students;

-- ==========================================
-- PRACTICE QUESTIONS
-- ==========================================

-- Q1. Display all student names in uppercase.
SELECT UPPER(name)
FROM Students;

-- Q2. Display each student's name and length.
SELECT name, LENGTH(name)
FROM Students;

-- Q3. Combine student name and city.
SELECT CONCAT(name, ' - ', city)
FROM Students;

-- Q4. Display first 3 characters of each name.
SELECT name, SUBSTRING(name, 1, 3)
FROM Students;

-- Q5. Display students admitted in 2024.
SELECT *
FROM Students
WHERE YEAR(admission_date) = 2024;

-- END OF DAY 06
