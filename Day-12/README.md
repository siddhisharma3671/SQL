# Day 12 – SQL Window Functions

## Topics Covered
- Window Functions
- OVER() Clause
- PARTITION BY
- ORDER BY
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- Aggregate Window Functions

## Important Concepts

### ROW_NUMBER()
Assigns a unique sequential number to each row.

### RANK()
Assigns the same rank to tied values and skips subsequent ranks.

### DENSE_RANK()
Assigns the same rank to tied values without skipping ranks.

### PARTITION BY
Divides rows into separate groups for window calculations.

## Sample SQL Query

```sql
SELECT name, department, salary,
DENSE_RANK() OVER(
    PARTITION BY department
    ORDER BY salary DESC
) AS salary_rank
FROM Employee;
```

## Learning Outcome
Learned how to perform ranking and analytical calculations without grouping rows into a single result.

## Placement Preparation
Target Companies:
- TCS
- Infosys
- Accenture

Difficulty: Intermediate to Advanced
