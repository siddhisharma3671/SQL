
# Day 19 - SQL Transactions and TCL

## Topic
SQL Transactions and Transaction Control Language (TCL)

## Concepts Covered
- What is a transaction?
- COMMIT
- ROLLBACK
- SAVEPOINT
- ROLLBACK TO SAVEPOINT
- ACID Properties

## 1. What is a Transaction?

A transaction is a group of SQL operations executed as one logical unit.

Example: Transferring money between two bank accounts.

## 2. TCL Commands

| Command | Description |
|---|---|
| COMMIT | Saves changes permanently |
| ROLLBACK | Undoes uncommitted changes |
| SAVEPOINT | Creates a rollback point |
| ROLLBACK TO | Returns to a specific savepoint |

## 3. ACID Properties

1. Atomicity - All operations succeed or none do.
2. Consistency - Database remains valid.
3. Isolation - Transactions execute without improper interference.
4. Durability - Committed changes remain saved.

## 4. Important Interview Questions

**Q1. What is a transaction?**

A transaction is a sequence of database operations treated as one logical unit.

**Q2. Difference between COMMIT and ROLLBACK?**

COMMIT saves changes permanently, whereas ROLLBACK undoes uncommitted changes.

**Q3. What is SAVEPOINT?**

SAVEPOINT creates a temporary point inside a transaction to which we can roll back.

**Q4. What are ACID properties?**

Atomicity, Consistency, Isolation and Durability.

**Q5. What is Atomicity?**

It ensures that either all operations of a transaction are completed or none are applied.

## Learning Outcomes

- Understand SQL transaction management.
- Use TCL commands.
- Understand ACID properties.
- Prepare for SQL and DBMS interviews.

**Day 19 Completed**
