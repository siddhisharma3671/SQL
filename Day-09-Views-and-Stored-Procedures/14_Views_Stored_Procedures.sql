-- ==========================================
-- DAY 09: SQL VIEWS AND STORED PROCEDURES
-- ==========================================

-- 1. SQL VIEWS

-- A View is a virtual table based on an SQL query.

-- Create a view
CREATE VIEW HighScorers AS
SELECT id, name, marks
FROM Students
WHERE marks >= 80;

-- Display view
SELECT * FROM HighScorers;

-- Display selected columns
SELECT name, marks
FROM HighScorers;

-- 2. UPDATE VIEW

CREATE OR REPLACE VIEW HighScorers AS
SELECT id, name, marks, department
FROM Students
WHERE marks >= 85;

SELECT * FROM HighScorers;

-- 3. DROP VIEW

-- DROP VIEW HighScorers;


-- ==========================================
-- 4. STORED PROCEDURES
-- ==========================================

-- A stored procedure is a saved SQL program
-- that can be executed whenever required.

DELIMITER //

CREATE PROCEDURE GetAllStudents()
BEGIN
    SELECT * FROM Students;
END //

DELIMITER ;

-- Execute procedure
CALL GetAllStudents();


-- ==========================================
-- 5. STORED PROCEDURE WITH PARAMETER
-- ==========================================

DELIMITER //

CREATE PROCEDURE GetStudentsByDepartment(
    IN dept VARCHAR(50)
)
BEGIN
    SELECT *
    FROM Students
    WHERE department = dept;
END //

DELIMITER ;

-- Call procedure
CALL GetStudentsByDepartment('CSE');


-- ==========================================
-- 6. SQL FUNCTIONS
-- ==========================================

-- Function returns a value.

DELIMITER //

CREATE FUNCTION GetGrade(marks INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    DECLARE grade VARCHAR(10);

    IF marks >= 90 THEN
        SET grade = 'A';

    ELSEIF marks >= 75 THEN
        SET grade = 'B';

    ELSEIF marks >= 60 THEN
        SET grade = 'C';

    ELSE
        SET grade = 'Fail';
    END IF;

    RETURN grade;
END //

DELIMITER ;

-- Use function
SELECT name, marks, GetGrade(marks) AS grade
FROM Students;

-- ==========================================
-- END OF DAY 09
-- ==========================================
