
-- ==========================================
-- SQL PREPARATION - DAY 07
-- TOPIC: DATE FUNCTIONS
-- ==========================================

-- Create Database
CREATE DATABASE Day7_Practice;

USE Day7_Practice;

-- Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    course VARCHAR(50),
    admission_date DATE
);

-- Insert Sample Data
INSERT INTO Students VALUES
(1, 'Aarav', 'Delhi', 'BTech', '2023-07-15'),
(2, 'Priya', 'Noida', 'BCA', '2022-08-20'),
(3, 'Rahul', 'Ghaziabad', 'BTech', '2024-01-10'),
(4, 'Sneha', 'Delhi', 'MCA', '2021-06-25'),
(5, 'Karan', 'Meerut', 'BCA', '2023-09-05');

-- Display All Records
SELECT * FROM Students;


-- ==========================================
-- 1. CURDATE()
-- Returns Current Date
-- ==========================================

SELECT CURDATE();


-- ==========================================
-- 2. NOW()
-- Returns Current Date and Time
-- ==========================================

SELECT NOW();


-- ==========================================
-- 3. YEAR()
-- Extracts Year
-- ==========================================

SELECT name, admission_date,
YEAR(admission_date) AS admission_year
FROM Students;


-- ==========================================
-- 4. MONTH()
-- Extracts Month
-- ==========================================

SELECT name, admission_date,
MONTH(admission_date) AS admission_month
FROM Students;


-- ==========================================
-- 5. DAY()
-- Extracts Day
-- ==========================================

SELECT name, admission_date,
DAY(admission_date) AS admission_day
FROM Students;


-- ==========================================
-- 6. MONTHNAME()
-- Returns Month Name
-- ==========================================

SELECT name,
MONTHNAME(admission_date) AS month_name
FROM Students;


-- ==========================================
-- 7. DAYNAME()
-- Returns Day Name
-- ==========================================

SELECT name,
DAYNAME(admission_date) AS day_name
FROM Students;


-- ==========================================
-- 8. DATEDIFF()
-- Difference Between Two Dates
-- ==========================================

SELECT name,
DATEDIFF(CURDATE(), admission_date) AS days_since_admission
FROM Students;


-- ==========================================
-- 9. DATE_ADD()
-- Adds Days to a Date
-- ==========================================

SELECT name,
DATE_ADD(admission_date, INTERVAL 30 DAY) AS after_30_days
FROM Students;


-- ==========================================
-- 10. DATE_SUB()
-- Subtracts Days from a Date
-- ==========================================

SELECT name,
DATE_SUB(admission_date, INTERVAL 10 DAY) AS before_10_days
FROM Students;


-- ==========================================
-- 11. EXTRACT()
-- Extract Specific Date Part
-- ==========================================

SELECT name,
EXTRACT(YEAR FROM admission_date) AS year,
EXTRACT(MONTH FROM admission_date) AS month
FROM Students;


-- ==========================================
-- 12. DATE_FORMAT()
-- Formats Date
-- ==========================================

SELECT name,
DATE_FORMAT(admission_date, '%d-%m-%Y') AS formatted_date
FROM Students;


-- ==========================================
-- END OF DAY 07
-- ==========================================
