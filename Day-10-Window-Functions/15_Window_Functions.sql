
-- ==========================================
-- DAY 10: SQL WINDOW FUNCTIONS
-- ==========================================

-- Window Functions perform calculations
-- across related rows without combining them
-- into a single row.

-- 1. ROW_NUMBER()

-- Assigns a unique sequential number to each row.

SELECT
    id,
    name,
    department,
    marks,
    ROW_NUMBER() OVER (ORDER BY marks DESC) AS row_num
FROM Students;


-- 2. RANK()

-- Assigns the same rank to equal values.
-- Skips the next rank after a tie.

SELECT
    id,
    name,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS student_rank
FROM Students;


-- 3. DENSE_RANK()

-- Assigns the same rank to equal values.
-- Does not skip ranks after a tie.

SELECT
    id,
    name,
    marks,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS dense_rank
FROM Students;


-- 4. PARTITION BY

-- Divides rows into groups based on department.
-- Ranking starts again within each department.

SELECT
    id,
    name,
    department,
    marks,
    RANK() OVER (
        PARTITION BY department
        ORDER BY marks DESC
    ) AS department_rank
FROM Students;


-- 5. SUM() OVER()

-- Calculates total marks without grouping rows.

SELECT
    id,
    name,
    marks,
    SUM(marks) OVER () AS total_marks
FROM Students;


-- 6. AVG() OVER()

-- Calculates average marks.

SELECT
    id,
    name,
    marks,
    AVG(marks) OVER () AS average_marks
FROM Students;


-- 7. Department-wise average marks

SELECT
    id,
    name,
    department,
    marks,
    AVG(marks) OVER (
        PARTITION BY department
    ) AS department_average
FROM Students;


-- 8. Department-wise total marks

SELECT
    id,
    name,
    department,
    marks,
    SUM(marks) OVER (
        PARTITION BY department
    ) AS department_total
FROM Students;


-- 9. Find the top-ranked student in each department

SELECT *
FROM (
    SELECT
        id,
        name,
        department,
        marks,
        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY marks DESC
        ) AS rn
    FROM Students
) AS ranked_students
WHERE rn = 1;


-- ==========================================
-- END OF DAY 10
-- ==========================================
