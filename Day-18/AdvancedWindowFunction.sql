
-- SQL DAY 18: ADVANCED WINDOW FUNCTIONS

-- 1. LEAD()
SELECT
    emp_name,
    salary,
    LEAD(salary) OVER(
        ORDER BY salary
    ) AS next_salary
FROM Employees;

-- 2. LAG()
SELECT
    emp_name,
    salary,
    LAG(salary) OVER(
        ORDER BY salary
    ) AS previous_salary
FROM Employees;

-- 3. FIRST_VALUE()
SELECT
    emp_name,
    department,
    salary,
    FIRST_VALUE(emp_name) OVER(
        PARTITION BY department
        ORDER BY salary DESC
    ) AS highest_paid_employee
FROM Employees;

-- 4. Lowest-paid employee in each department
SELECT
    emp_name,
    department,
    salary,
    FIRST_VALUE(emp_name) OVER(
        PARTITION BY department
        ORDER BY salary ASC
    ) AS lowest_paid_employee
FROM Employees;

-- 5. LAST_VALUE()
SELECT
    emp_name,
    salary,
    LAST_VALUE(salary) OVER(
        ORDER BY salary
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS highest_salary
FROM Employees;
