-- SQL Day 20: Database Normalization
-- Topic: 1NF, 2NF, 3NF and BCNF

-- Create Department Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Create Student Table
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- Insert Department Records
INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'IT');

-- Insert Student Records
INSERT INTO Student VALUES
(101, 'Rahul', 1),
(102, 'Priya', 2),
(103, 'Aman', 1);

-- Q1. Display all CSE students
SELECT s.student_name
FROM Student s
JOIN Department d
ON s.dept_id = d.dept_id
WHERE d.dept_name = 'CSE';

-- Q2. Count students in each department
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM Department d
LEFT JOIN Student s
ON d.dept_id = s.dept_id
GROUP BY d.dept_name;

-- Q3. Departments having more than one student
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM Department d
JOIN Student s
ON d.dept_id = s.dept_id
GROUP BY d.dept_name
HAVING COUNT(s.student_id) > 1;

-- Q4. Display student names alphabetically
SELECT student_name
FROM Student
ORDER BY student_name ASC;

-- Q5. Find Rahul's department
SELECT s.student_name, d.dept_name
FROM Student s
JOIN Department d
ON s.dept_id = d.dept_id
WHERE s.student_name = 'Rahul';
