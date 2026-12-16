# SQL Day 14 – Advanced Window Functions

## Topics Covered
1. LEAD()
2. LAG()
3. FIRST_VALUE()
4. LAST_VALUE()
5. Window Frame
6. PARTITION BY
7. Placement Interview Questions
8. Practice Problems
9. MCQs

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

## 2. LEAD() Function

LEAD() accesses the value from the next row.

### Syntax

```sql
LEAD(column_name, offset, default_value)
OVER (ORDER BY column_name)
```

### Example

```sql
SELECT
    name,
    salary,
    LEAD(salary) OVER(
        ORDER BY salary
    ) AS next_salary
FROM Employees;
```

### Output

| Name | Salary | Next Salary |
|---|---:|---:|
| C | 40000 | 45000 |
| D | 45000 | 50000 |
| A | 50000 | 55000 |
| F | 55000 | 60000 |
| B | 60000 | 70000 |
| E | 70000 | NULL |

**Important Points:**
- LEAD() accesses the next row.
- Default offset is 1.
- Default value is NULL when no next row exists.

### Example with Offset

```sql
SELECT
    name,
    salary,
    LEAD(salary, 2) OVER(
        ORDER BY salary
    ) AS salary_after_two_rows
FROM Employees;
```

This accesses the salary two rows ahead.

---

## 3. LAG() Function

LAG() accesses the value from the previous row.

### Syntax

```sql
LAG(column_name, offset, default_value)
OVER (ORDER BY column_name)
```

### Example

```sql
SELECT
    name,
    salary,
    LAG(salary) OVER(
        ORDER BY salary
    ) AS previous_salary
FROM Employees;
```

### Output

| Name | Salary | Previous Salary |
|---|---:|---:|
| C | 40000 | NULL |
| D | 45000 | 40000 |
| A | 50000 | 45000 |
| F | 55000 | 50000 |
| B | 60000 | 55000 |
| E | 70000 | 60000 |

**Important Points:**
- LAG() accesses the previous row.
- Default offset is 1.
- Default value is NULL when no previous row exists.

### Example with Offset

```sql
SELECT
    name,
    salary,
    LAG(salary, 2) OVER(
        ORDER BY salary
    ) AS salary_two_rows_before
FROM Employees;
```

---

## 4. FIRST_VALUE() Function

FIRST_VALUE() returns the first value in the specified window frame.

### Example

```sql
SELECT
    name,
    salary,
    FIRST_VALUE(salary) OVER(
        ORDER BY salary
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS lowest_salary
FROM Employees;
```

### Output

| Name | Salary | Lowest Salary |
|---|---:|---:|
| C | 40000 | 40000 |
| D | 45000 | 40000 |
| A | 50000 | 40000 |
| F | 55000 | 40000 |
| B | 60000 | 40000 |
| E | 70000 | 40000 |

---

## 5. LAST_VALUE() Function

LAST_VALUE() returns the last value in the specified window frame.

### Example

```sql
SELECT
    name,
    salary,
    LAST_VALUE(salary) OVER(
        ORDER BY salary
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS highest_salary
FROM Employees;
```

### Output

| Name | Salary | Highest Salary |
|---|---:|---:|
| C | 40000 | 70000 |
| D | 45000 | 70000 |
| A | 50000 | 70000 |
| F | 55000 | 70000 |
| B | 60000 | 70000 |
| E | 70000 | 70000 |

**Important:** LAST_VALUE() often needs an explicit window frame to return the last value of the entire partition.

---

## 6. Understanding Window Frames

Window frames define which rows are included in a window calculation.

### Important Keywords

- UNBOUNDED PRECEDING: Starts from the first row.
- CURRENT ROW: Refers to the current row.
- UNBOUNDED FOLLOWING: Ends at the last row.

### Example

```sql
ROWS BETWEEN UNBOUNDED PRECEDING
AND UNBOUNDED FOLLOWING
```

This includes all rows in the current partition.

---

## 7. Difference Between LEAD() and LAG()

| LEAD() | LAG() |
|---|---|
| Accesses next row | Accesses previous row |
| Looks forward | Looks backward |
| Useful for future comparisons | Useful for previous comparisons |

## 8. Difference Between FIRST_VALUE() and LAST_VALUE()

| FIRST_VALUE() | LAST_VALUE() |
|---|---|
| Returns first value in frame | Returns last value in frame |
| Depends on frame ordering | Depends on frame ordering |
| Can find lowest value with ascending order | Can find highest value with ascending order and full frame |

---

# 9. Placement Interview Questions

## Q1. Find the difference between current and previous salary.

```sql
SELECT
    name,
    salary,
    salary - LAG(salary) OVER(
        ORDER BY salary
    ) AS salary_difference
FROM Employees;
```

## Q2. Display the next employee's salary.

```sql
SELECT
    name,
    salary,
    LEAD(salary) OVER(
        ORDER BY salary
    ) AS next_salary
FROM Employees;
```

## Q3. Find the highest salary in each department.

```sql
SELECT
    name,
    department,
    salary,
    LAST_VALUE(salary) OVER(
        PARTITION BY department
        ORDER BY salary
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS highest_salary
FROM Employees;
```

## Q4. Find the lowest salary in each department.

```sql
SELECT
    name,
    department,
    salary,
    FIRST_VALUE(salary) OVER(
        PARTITION BY department
        ORDER BY salary
    ) AS lowest_salary
FROM Employees;
```

## Q5. Find employees whose salary is greater than the previous employee's salary.

```sql
SELECT *
FROM (
    SELECT
        name,
        salary,
        LAG(salary) OVER(
            ORDER BY salary
        ) AS previous_salary
    FROM Employees
) AS temp
WHERE salary > previous_salary;
```

## Q6. Calculate the difference between current and next salary.

```sql
SELECT
    name,
    salary,
    LEAD(salary) OVER(
        ORDER BY salary
    ) - salary AS difference
FROM Employees;
```

## Q7. Find the previous employee's salary within each department.

```sql
SELECT
    name,
    department,
    salary,
    LAG(salary) OVER(
        PARTITION BY department
        ORDER BY salary
    ) AS previous_salary
FROM Employees;
```

---

# 10. Practice Questions

Solve these independently.

1. Display every employee's previous salary.
2. Display every employee's next salary.
3. Calculate the difference between current and previous salary.
4. Find the highest salary in each department using LAST_VALUE().
5. Find the lowest salary in each department using FIRST_VALUE().
6. Find the second employee's salary using LEAD() with offset 2.
7. Find the previous employee's salary department-wise.
8. Find employees earning more than their previous employee.
9. Display the next salary department-wise.
10. Calculate the salary difference between the next and current employee.

---

# 11. MCQ Practice

### Q1. Which function accesses the next row?

A. LAG()

B. LEAD()

C. RANK()

D. FIRST_VALUE()

**Answer: B. LEAD()**

### Q2. Which function accesses the previous row?

A. LEAD()

B. LAST_VALUE()

C. LAG()

D. DENSE_RANK()

**Answer: C. LAG()**

### Q3. What does LEAD() return for the last row by default?

A. 0

B. Same value

C. NULL

D. Error

**Answer: C. NULL**

### Q4. Which function returns the first value in a window frame?

A. FIRST_VALUE()

B. LAST_VALUE()

C. LAG()

D. LEAD()

**Answer: A. FIRST_VALUE()**

### Q5. Which function returns the last value in a window frame?

A. FIRST_VALUE()

B. LAST_VALUE()

C. ROW_NUMBER()

D. RANK()

**Answer: B. LAST_VALUE()**

### Q6. What does UNBOUNDED PRECEDING mean?

A. Current row

B. First row of the partition

C. Last row of the partition

D. Next row

**Answer: B. First row of the partition**

### Q7. What is the default offset of LEAD()?

A. 0

B. 1

C. 2

D. 3

**Answer: B. 1**

---

# 12. Important Interview Notes

- LEAD() accesses the next row.
- LAG() accesses the previous row.
- FIRST_VALUE() returns the first value in the window frame.
- LAST_VALUE() returns the last value in the window frame.
- PARTITION BY creates separate calculation groups.
- ORDER BY controls the row sequence.
- Window frames determine which rows are included in a calculation.
- These functions are useful for comparing employee salaries, sales trends and consecutive records.

---

# 13. Day 14 Completion Checklist

- [ ] Understand LEAD().
- [ ] Understand LAG().
- [ ] Practise FIRST_VALUE().
- [ ] Practise LAST_VALUE().
- [ ] Understand window frames.
- [ ] Solve all 10 practice questions.
- [ ] Complete all 7 MCQs.
- [ ] Revise Day 13 Window Functions.

**Next Day: SQL Day 15 – Running Total, Cumulative Sum and Moving Average.**
