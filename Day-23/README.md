# Day 23 – SQL Constraints

## Topics Covered
- NOT NULL
- UNIQUE
- PRIMARY KEY
- FOREIGN KEY
- CHECK
- DEFAULT

## What are Constraints?
SQL Constraints are rules applied to table columns to maintain data accuracy and integrity.

## Practical Examples

```sql
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    City VARCHAR(30) DEFAULT 'Delhi'
);
```

## Foreign Key Example

```sql
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);
```

## Key Learnings
- Constraints maintain data integrity.
- PRIMARY KEY uniquely identifies records.
- FOREIGN KEY establishes relationships.
- CHECK validates conditions.
- DEFAULT provides predefined values.

## Day 23 Status
Completed SQL Constraints and practical examples.
