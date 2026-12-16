# Day 13 – SQL Window Functions

## Topics Covered
1. Introduction to Window Functions
2. OVER() Clause
3. PARTITION BY
4. ROW_NUMBER()
5. RANK()
6. DENSE_RANK()
7. GROUP BY vs PARTITION BY
8. Placement Interview Questions
9. Practice Problems

---

## 1. Sample Database

```sql
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO Employees VALUES
(1, 'A', 'IT', 50000),
(2, 'B', 'IT', 60000),
(3, 'C', 'HR', 40000),
(4, 'D', 'HR', 45000),
(5, 'E', 'IT', 70000),
(6, 'F', 'Sales', 55000);
```

## 2. What are Window Functions?

Window functions perform calculations across multiple rows without combining them into a single row.

### Syntax

```sql
SELECT column_name,
       WINDOW_FUNCTION() OVER (
           PARTITION BY column_name
           ORDER BY column_name
       )
FROM table_name;
```

### Example: Average Salary

```sql
SELECT
    name,
    department,
    salary,
    AVG(salary) OVER(
        PARTITION BY department
    ) AS avg_salary
FROM Employees;
```

**Explanation:**
- AVG() calculates average salary.
- OVER() defines the window.
- PARTITION BY divides employees department-wise.
- Every employee remains in the output.

## 3. ROW_NUMBER()

Assigns a unique sequential number to each row.

```sql
SELECT
    name,
    salary,
    ROW_NUMBER() OVER(
        ORDER BY salary DESC
    ) AS row_num
FROM Employees;
```

### Use Case
Useful for identifying duplicate records and selecting the first row from each group.

### First Employee in Each Department

```sql
SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY department
               ORDER BY salary DESC
           ) AS rn
    FROM Employees
) AS temp
WHERE rn = 1;
```

## 4. RANK()

Assigns the same rank to rows with equal values. The next rank is skipped.

```sql
SELECT
    name,
    salary,
    RANK() OVER(
        ORDER BY salary DESC
    ) AS ranking
FROM Employees;
```

Example ranking when salaries are 70000, 60000, 60000, 50000:

| Salary | Rank |
|---|---:|
| 70000 | 1 |
| 60000 | 2 |
| 60000 | 2 |
| 50000 | 4 |

## 5. DENSE_RANK()

Assigns equal ranks to equal values without skipping the next rank.

```sql
SELECT
    name,
    salary,
    DENSE_RANK() OVER(
        ORDER BY salary DESC
    ) AS ranking
FROM Employees;
```

Example:

| Salary | Dense Rank |
|---|---:|
| 70000 | 1 |
| 60000 | 2 |
| 60000 | 2 |
| 50000 | 3 |

## 6. Difference Between ROW_NUMBER(), RANK() and DENSE_RANK()

| Function | Output with ties |
|---|---|
| ROW_NUMBER() | 1, 2, 3, 4 |
| RANK() | 1, 2, 2, 4 |
| DENSE_RANK() | 1, 2, 2, 3 |

## 7. Second Highest Salary

```sql
SELECT MAX(salary) AS second_highest_salary
FROM Employees
WHERE salary < (
    SELECT MAX(salary)
    FROM Employees
);
```

### Using DENSE_RANK()

```sql
SELECT DISTINCT salary
FROM (
    SELECT salary,
           DENSE_RANK() OVER(
               ORDER BY salary DESC
           ) AS rnk
    FROM Employees
) AS temp
WHERE rnk = 2;
```

## 8. Highest Salary in Each Department

```sql
SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER(
               PARTITION BY department
               ORDER BY salary DESC
           ) AS rnk
    FROM Employees
) AS temp
WHERE rnk = 1;
```

DENSE_RANK() returns all employees tied for the highest salary in their department.

## 9. GROUP BY vs PARTITION BY

| GROUP BY | PARTITION BY |
|---|---|
| Groups rows together | Divides rows into windows |
| Reduces the number of rows | Keeps individual rows |
| Used with aggregate queries | Used with window functions |

## 10. Placement Interview Questions

### Q1. Find the second-highest salary.

```sql
SELECT DISTINCT salary
FROM (
    SELECT salary,
           DENSE_RANK() OVER(
               ORDER BY salary DESC
           ) AS rnk
    FROM Employees
) AS temp
WHERE rnk = 2;
```

### Q2. Find the highest salary in each department.

```sql
SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY department
               ORDER BY salary DESC
           ) AS rn
    FROM Employees
) AS temp
WHERE rn = 1;
```

### Q3. Find employees earning more than their department's average salary.

```sql
SELECT *
FROM (
    SELECT *,
           AVG(salary) OVER(
               PARTITION BY department
           ) AS avg_salary
    FROM Employees
) AS temp
WHERE salary > avg_salary;
```

### Q4. Display employee names in descending salary order with row numbers.

```sql
SELECT
    name,
    salary,
    ROW_NUMBER() OVER(
        ORDER BY salary DESC
    ) AS rn
FROM Employees;
```

### Q5. Find the top two highest-paid employees in each department.

```sql
SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER(
               PARTITION BY department
               ORDER BY salary DESC
           ) AS rnk
    FROM Employees
) AS temp
WHERE rnk <= 2;
```

## 11. Practice Questions

Try solving these independently.

1. Find the lowest-paid employee in each department.
2. Find the top three salaries using DENSE_RANK().
3. Display employee names with department-wise average salaries.
4. Find employees earning above the company average.
5. Assign a unique row number to employees based on salary.
6. Find the second-highest salary in each department.
7. Find employees who share the same salary rank.
8. Display the highest and lowest salary in each department.

## 12. MCQ Practice

**Q1. Which function assigns a unique number to each row?**

A. RANK()

B. ROW_NUMBER()

C. DENSE_RANK()

D. AVG()

**Answer:** B. ROW_NUMBER()

**Q2. Which clause divides rows into groups in window functions?**

A. GROUP BY

B. WHERE

C. PARTITION BY

D. DISTINCT

**Answer:** C. PARTITION BY

**Q3. Which function does not skip ranks after ties?**

A. RANK()

B. ROW_NUMBER()

C. DENSE_RANK()

D. COUNT()

**Answer:** C. DENSE_RANK()

**Q4. Does PARTITION BY remove individual rows?**

A. Yes

B. No

**Answer:** B. No

**Q5. Which clause is used to define the window calculation?**

A. OVER()

B. HAVING

C. LIMIT

D. DISTINCT

**Answer:** A. OVER()

---

## 13. Important Interview Notes

- Window functions preserve individual rows.
- OVER() defines the window.
- PARTITION BY creates groups for calculations.
- ORDER BY controls the order inside a window.
- ROW_NUMBER() assigns unique numbers.
- RANK() skips ranks after ties.
- DENSE_RANK() does not skip ranks.
- Window functions can be used for ranking, running totals, and analytical queries.

## 14. Day 13 Completion Checklist

- [ ] Understand Window Functions.
- [ ] Practice OVER().
- [ ] Understand PARTITION BY.
- [ ] Practice ROW_NUMBER().
- [ ] Practice RANK().
- [ ] Practice DENSE_RANK().
- [ ] Solve all 8 practice questions.
- [ ] Revise placement interview questions.

**Next Day:** SQL Day 14 – LEAD(), LAG(), FIRST_VALUE() and LAST_VALUE().
