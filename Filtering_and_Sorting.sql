
-- ==========================================
-- SQL PRACTICE REPOSITORY
-- Topic: Filtering and Sorting
-- Table: Students
-- ==========================================

-- 1. AND: Both conditions must be true
SELECT *
FROM Students
WHERE department = 'CSE' AND marks > 80;

-- 2. OR: At least one condition must be true
SELECT *
FROM Students
WHERE department = 'CSE' OR department = 'IT';

-- 3. NOT: Negates a condition
SELECT *
FROM Students
WHERE NOT department = 'CSE';

-- 4. BETWEEN: Checks a range (inclusive)
SELECT *
FROM Students
WHERE marks BETWEEN 70 AND 90;

-- 5. IN: Matches any value in a list
SELECT *
FROM Students
WHERE department IN ('CSE', 'IT');

-- 6. LIKE: Names starting with A
SELECT *
FROM Students
WHERE name LIKE 'A%';

-- 7. LIKE: Names ending with a
SELECT *
FROM Students
WHERE name LIKE '%a';

-- 8. LIKE: Names containing 'an'
SELECT *
FROM Students
WHERE name LIKE '%an%';

-- 9. IS NULL: Finds missing values
SELECT *
FROM Students
WHERE marks IS NULL;

-- 10. IS NOT NULL: Finds available values
SELECT *
FROM Students
WHERE marks IS NOT NULL;

-- 11. Combining multiple conditions
SELECT *
FROM Students
WHERE department = 'CSE'
AND marks BETWEEN 70 AND 100
ORDER BY marks DESC;
