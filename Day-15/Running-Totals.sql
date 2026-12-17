
-- ==========================================
-- SQL DAY 15
-- Running Totals, Cumulative Sum & Moving Average
-- Database: MySQL
-- ==========================================

-- 1. Create Database

CREATE DATABASE SQL_Day15;
USE SQL_Day15;

-- 2. Create Sales Table

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    employee VARCHAR(50),
    product VARCHAR(50),
    amount DECIMAL(10,2)
);

-- 3. Insert Sample Data

INSERT INTO Sales VALUES
(1, '2026-01-01', 'A', 'Laptop', 100),
(2, '2026-01-02', 'A', 'Mobile', 200),
(3, '2026-01-03', 'A', 'Tablet', 150),
(4, '2026-01-04', 'A', 'Laptop', 300),
(5, '2026-01-05', 'A', 'Mobile', 250),
(6, '2026-01-01', 'B', 'Laptop', 150),
(7, '2026-01-02', 'B', 'Mobile', 250),
(8, '2026-01-03', 'B', 'Tablet', 350);

-- ==========================================
-- 4. RUNNING TOTAL
-- ==========================================

SELECT
    sale_date,
    amount,
    SUM(amount) OVER (
        ORDER BY sale_date, sale_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM Sales
WHERE employee = 'A';

-- ==========================================
-- 5. EMPLOYEE-WISE RUNNING TOTAL
-- ==========================================

SELECT
    employee,
    sale_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY employee
        ORDER BY sale_date, sale_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_sales
FROM Sales;

-- ==========================================
-- 6. MOVING AVERAGE
-- ==========================================

SELECT
    sale_date,
    amount,
    ROUND(
        AVG(amount) OVER (
            ORDER BY sale_date, sale_id
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS moving_average
FROM Sales
WHERE employee = 'A';

-- ==========================================
-- 7. RUNNING MAXIMUM SALES
-- ==========================================

SELECT
    sale_date,
    amount,
    MAX(amount) OVER (
        ORDER BY sale_date, sale_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_maximum
FROM Sales
WHERE employee = 'A';

-- ==========================================
-- 8. RUNNING COUNT OF SALES
-- ==========================================

SELECT
    employee,
    sale_date,
    COUNT(*) OVER (
        PARTITION BY employee
        ORDER BY sale_date, sale_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_count
FROM Sales;

-- ==========================================
-- 9. PRODUCT-WISE CUMULATIVE REVENUE
-- ==========================================

SELECT
    product,
    sale_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY product
        ORDER BY sale_date, sale_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_revenue
FROM Sales;

-- ==========================================
-- 10. THREE-ROW MOVING AVERAGE
-- ==========================================

SELECT
    sale_date,
    amount,
    ROUND(
        AVG(amount) OVER (
            ORDER BY sale_date, sale_id
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS three_row_average
FROM Sales
WHERE employee = 'A';

-- ==========================================
-- END OF DAY 15
-- ==========================================
