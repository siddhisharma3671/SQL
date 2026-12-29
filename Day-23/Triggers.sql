
CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT
);

CREATE TABLE Employee_Audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    old_salary INT,
    new_salary INT,
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO Employee VALUES
(101, 'Rahul', 30000),
(102, 'Aman', 40000),
(103, 'Priya', 50000);

-- Trigger for salary updates
DELIMITER //

CREATE TRIGGER salary_update_trigger
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit
    (emp_id, old_salary, new_salary)
    VALUES
    (OLD.emp_id, OLD.salary, NEW.salary);
END //

DELIMITER ;

-- Update employee salary
UPDATE Employee
SET salary = 45000
WHERE emp_id = 102;

-- View updated employee data
SELECT * FROM Employee;

-- View audit history
SELECT * FROM Employee_Audit;
