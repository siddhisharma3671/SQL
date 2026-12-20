
-- DAY 19: SQL TRANSACTIONS AND TCL

-- 1. Create BankAccounts Table

CREATE TABLE BankAccounts (
    account_id INT PRIMARY KEY,
    holder_name VARCHAR(50),
    balance DECIMAL(10,2)
);

-- 2. Insert Records

INSERT INTO BankAccounts
VALUES
(1, 'Aman', 5000),
(2, 'Rahul', 3000),
(3, 'Priya', 7000);

-- View Initial Data

SELECT * FROM BankAccounts;


-- 3. COMMIT Example

START TRANSACTION;

UPDATE BankAccounts
SET balance = balance - 1000
WHERE account_id = 1;

UPDATE BankAccounts
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;

SELECT * FROM BankAccounts;


-- 4. ROLLBACK Example

START TRANSACTION;

UPDATE BankAccounts
SET balance = balance - 500
WHERE account_id = 1;

ROLLBACK;

SELECT * FROM BankAccounts;


-- 5. SAVEPOINT Example

START TRANSACTION;

UPDATE BankAccounts
SET balance = balance - 500
WHERE account_id = 1;

SAVEPOINT sp1;

UPDATE BankAccounts
SET balance = balance + 500
WHERE account_id = 2;

ROLLBACK TO SAVEPOINT sp1;

COMMIT;

SELECT * FROM BankAccounts;


-- 6. Multiple SAVEPOINTS

START TRANSACTION;

UPDATE BankAccounts
SET balance = balance + 100
WHERE account_id = 1;

SAVEPOINT sp1;

UPDATE BankAccounts
SET balance = balance + 200
WHERE account_id = 2;

SAVEPOINT sp2;

UPDATE BankAccounts
SET balance = balance + 300
WHERE account_id = 3;

ROLLBACK TO SAVEPOINT sp1;

COMMIT;

SELECT * FROM BankAccounts;


-- END OF DAY 19
