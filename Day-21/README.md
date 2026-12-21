# Day 21 – SQL Views and Indexes

## 1. SQL Views

A View is a virtual table created using an SQL query. It displays data from one or more existing tables.

### Advantages of Views
- Provides data security.
- Hides unnecessary columns.
- Simplifies complex queries.
- Improves query reusability.

### Creating a View

```sql
CREATE VIEW Employee_View AS
SELECT emp_id, name, department
FROM Employee;
```

### Displaying a View

```sql
SELECT * FROM Employee_View;
```

### Simple View

A simple view is generally created using a single table without grouping or aggregate functions.

```sql
CREATE VIEW IT_Employees AS
SELECT emp_id, name, salary
FROM Employee
WHERE department = 'IT';
```

### Complex View

A complex view can involve multiple tables, joins or aggregate functions.

```sql
CREATE VIEW Department_Salary AS
SELECT department, AVG(salary) AS avg_salary
FROM Employee
GROUP BY department;
```

### Dropping a View

```sql
DROP VIEW Employee_View;
```

## 2. SQL Indexes

An Index is a database structure used to improve data retrieval speed.

It works similarly to the index of a book, helping locate information quickly.

### Advantages of Indexes
- Faster data retrieval.
- Improves searching and filtering.
- Helps with sorting and joining operations.

### Disadvantages of Indexes
- Requires additional storage.
- Can slow down INSERT operations.
- Requires maintenance during UPDATE and DELETE.

## 3. Types of Indexes

### Single-Column Index

Created on one column.

```sql
CREATE INDEX idx_name
ON Employee(name);
```

### Composite Index

Created on multiple columns.

```sql
CREATE INDEX idx_dept_salary
ON Employee(department, salary);
```

### Unique Index

Ensures that indexed values are unique.

```sql
CREATE UNIQUE INDEX idx_email
ON Employee(email);
```

### Clustered Index

Determines the physical organization of table rows in database systems that support clustered indexes.

### Non-Clustered Index

Maintains a separate index structure containing indexed values and references to table rows.

## 4. Difference Between View and Index

| View | Index |
|---|---|
| Virtual table | Data retrieval structure |
| Created using SELECT query | Created on table columns |
| Simplifies complex queries | Helps retrieve data faster |
| Can restrict visible columns | Uses additional storage |

## 5. Materialized View

A Materialized View stores the result of a query physically and can be refreshed when underlying data changes.

Unlike an ordinary View, it stores query results.

## 6. Interview Questions

1. What is a View in SQL?
2. What is an Index?
3. Difference between View and Index?
4. What is a Simple View?
5. What is a Complex View?
6. What is a Materialized View?
7. What is a Unique Index?
8. What is a Composite Index?
9. Difference between Clustered and Non-Clustered Index?
10. What are the disadvantages of Indexes?

## 7. Key Takeaways

- View = Virtual table.
- Index = Faster data retrieval.
- CREATE VIEW = Creates a View.
- DROP VIEW = Removes a View.
- CREATE INDEX = Creates an Index.
- Unique Index = Prevents duplicate indexed values.

**Day 21 Completed – SQL Views and Indexes.**
