# Day 22 – Stored Procedures and Functions

## 1. What is a Stored Procedure?
A Stored Procedure is a collection of SQL statements stored in the database that can be executed whenever required.

### Syntax:
```sql
DELIMITER //

CREATE PROCEDURE GetEmployees()
BEGIN
    SELECT * FROM Employee;
END //

DELIMITER ;
```

### Execution:
```sql
CALL GetEmployees();
```

## 2. Types of Parameters

- **IN:** Passes input values to a procedure.
- **OUT:** Returns output values from a procedure.
- **INOUT:** Accepts input and returns a modified value.

## 3. Stored Procedure with IN Parameter
```sql
DELIMITER //

CREATE PROCEDURE GetByDepartment(IN dept VARCHAR(50))
BEGIN
    SELECT *
    FROM Employee
    WHERE Department = dept;
END //

DELIMITER ;

CALL GetByDepartment('IT');
```

## 4. Stored Procedure with OUT Parameter
```sql
DELIMITER //

CREATE PROCEDURE GetTotalEmployees(OUT total INT)
BEGIN
    SELECT COUNT(*) INTO total
    FROM Employee;
END //

DELIMITER ;

CALL GetTotalEmployees(@result);
SELECT @result;
```

## 5. What is a Function?
A Function is a database object that performs an operation and must return a value.

### Example:
```sql
DELIMITER //

CREATE FUNCTION CalculateBonus(salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN salary * 0.10;
END //

DELIMITER ;
```

### Execution:
```sql
SELECT CalculateBonus(30000);
```

Output: `3000`

## 6. Difference Between Stored Procedure and Function

| Stored Procedure | Function |
|---|---|
| Created using PROCEDURE | Created using FUNCTION |
| Executed using CALL | Used in SQL expressions |
| Return value is not compulsory | Must return a value |
| Supports IN, OUT, INOUT | Uses input parameters |
| Used to perform multiple operations | Generally used for calculations |

## 7. Important SQL Keywords

- `CREATE PROCEDURE` – Creates a stored procedure.
- `CREATE FUNCTION` – Creates a function.
- `CALL` – Executes a procedure.
- `RETURN` – Returns a function value.
- `BEGIN` – Starts the procedure/function body.
- `END` – Ends the body.
- `DELIMITER` – Changes the statement delimiter in MySQL.

## 8. Practice Questions

1. Create a stored procedure to display all employees.
2. Create a procedure to display employees of a given department.
3. Create a procedure to display employees earning more than 40,000.
4. Create a function to calculate a 10% bonus.
5. Create a function to calculate annual salary.

## 9. Interview Questions

1. What is a Stored Procedure?
2. What is a Function?
3. What is the difference between Procedure and Function?
4. What is the use of DELIMITER?
5. Explain IN, OUT and INOUT parameters.
6. How do we execute a Stored Procedure?
7. Can a function return multiple values?
8. What are the advantages of Stored Procedures?

**Day 22 Completed – Stored Procedures and Functions.**
