# Day 20 – Database Normalization

## 1. What is Normalization?
Normalization is the process of organizing data in database tables to reduce data redundancy and improve data integrity.

### Objectives
- Reduce duplicate data.
- Avoid insertion, update and deletion anomalies.
- Maintain data consistency.
- Organize database tables efficiently.

## 2. Normal Forms

### 1NF – First Normal Form
- Every column should contain atomic (single) values.
- No repeating groups.
- Each cell should contain only one value.

### 2NF – Second Normal Form
- Table must be in 1NF.
- No partial dependency.
- Every non-prime attribute must be fully dependent on candidate keys.

### 3NF – Third Normal Form
- Table must be in 2NF.
- No transitive dependency of non-prime attributes on candidate keys.

### BCNF – Boyce-Codd Normal Form
- Stronger version of 3NF.
- For every non-trivial functional dependency X → Y, X must be a super key.

## 3. Functional Dependency

Functional dependency means one attribute determines another attribute.

Example:

Student_ID → Student_Name

It means Student_ID uniquely determines Student_Name.

## 4. Database Anomalies

1. **Insertion Anomaly:** Difficulty inserting data without inserting unrelated information.
2. **Update Anomaly:** Same information needs to be updated in multiple places.
3. **Deletion Anomaly:** Deleting one record may accidentally remove other useful information.

## 5. SQL Practical

### Create Department Table

```sql
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
```

### Create Student Table

```sql
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES Department(dept_id)
);
```

### Insert Records

```sql
INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'IT');

INSERT INTO Student VALUES
(101, 'Rahul', 1),
(102, 'Priya', 2),
(103, 'Aman', 1);
```

### Display Students with Departments

```sql
SELECT s.student_id, s.student_name, d.dept_name
FROM Student s
JOIN Department d
ON s.dept_id = d.dept_id;
```

## 6. Practice Questions

1. Display all students belonging to CSE.
2. Count students in each department.
3. Display departments having more than one student.
4. Display student names in alphabetical order.
5. Find the department of Rahul.

## 7. Interview Questions

1. What is normalization?
2. Why is normalization required?
3. Explain 1NF, 2NF and 3NF.
4. What is partial dependency?
5. What is transitive dependency?
6. What is BCNF?
7. Difference between 3NF and BCNF.
8. What are database anomalies?
9. What is a composite key?
10. Can a table be in 3NF but not BCNF?

## 8. Key Takeaways

- 1NF: Atomic values.
- 2NF: No partial dependency.
- 3NF: No transitive dependency.
- BCNF: Every determinant must be a super key.

**Day 20 Completed – Database Normalization**
