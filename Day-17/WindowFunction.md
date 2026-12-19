
-- SQL DAY 17: WINDOW FUNCTIONS

-- 1. ROW_NUMBER()
SELECT emp_name, salary,
       ROW_NUMBER() OVER(ORDER BY salary DESC) AS row_num
FROM Employees;

-- 2. RANK()
SELECT emp_name, salary,
       RANK() OVER(ORDER BY salary DESC) AS emp_rank
FROM Employees;

-- 3. DENSE_RANK()
SELECT emp_name, salary,
       DENSE_RANK() OVER(ORDER BY salary DESC) AS emp_rank
FROM Employees;

-- 4. Department-wise ranking
SELECT emp_name, department, salary,
       DENSE_RANK() OVER(
           PARTITION BY department
           ORDER BY salary DESC
       ) AS dept_rank
FROM Employees;

-- 5. Second-highest salary
SELECT emp_name, salary
FROM (
    SELECT emp_name, salary,
           DENSE_RANK() OVER(
               ORDER BY salary DESC
           ) AS rnk
    FROM Employees
) AS ranked
WHERE rnk = 2;

-- 6. Highest-paid employee in each department
SELECT emp_name, department, salary
FROM (
    SELECT emp_name, department, salary,
           ROW_NUMBER() OVER(
               PARTITION BY department
               ORDER BY salary DESC
           ) AS rn
    FROM Employees
) AS ranked
WHERE rn = 1;
