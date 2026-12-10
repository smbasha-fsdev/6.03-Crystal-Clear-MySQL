/*
===============================================================================
015 - INDEXES
Compatible with MySQL 8.4
Prerequisite: Run 011-VIEWS.sql first.
===============================================================================
*/
USE CRYSTAL_CLEAR_MYSQL;

-- Indexes help MySQL locate rows more efficiently for suitable queries.
-- Indexes use storage and can make INSERT, UPDATE and DELETE operations slower.

-- 1. Inspect indexes already present on the demo table
SHOW INDEX FROM DEMO_EMPLOYEE;

-- 2. Create a single-column index
CREATE INDEX IDX_DEMO_EMPLOYEE_NAME
ON DEMO_EMPLOYEE (EMP_NAME);

SHOW INDEX FROM DEMO_EMPLOYEE;

-- 3. Query using the indexed column
SELECT *
FROM DEMO_EMPLOYEE
WHERE EMP_NAME = 'Asha';

-- 4. Create an index on salary
CREATE INDEX IDX_DEMO_EMPLOYEE_SALARY
ON DEMO_EMPLOYEE (SALARY);

SELECT EMP_ID, EMP_NAME, SALARY
FROM DEMO_EMPLOYEE
WHERE SALARY >= 60000;

-- 5. Create a composite index
CREATE INDEX IDX_DEMO_DEPT_SALARY
ON DEMO_EMPLOYEE (DEPT_ID, SALARY);

-- The leftmost-prefix rule matters:
-- This index can help with DEPT_ID, or DEPT_ID plus SALARY.
-- It is not generally equivalent to an index on SALARY alone.
SELECT *
FROM DEMO_EMPLOYEE
WHERE DEPT_ID = 20 AND SALARY >= 60000;

-- 6. Unique index example on email
-- Add a separate demo contact table so the original demo employee table
-- does not need an email column.
CREATE TABLE IF NOT EXISTS DEMO_EMPLOYEE_CONTACT (
    CONTACT_ID INT PRIMARY KEY,
    EMP_ID INT NOT NULL,
    EMAIL VARCHAR(120) NOT NULL
);

INSERT INTO DEMO_EMPLOYEE_CONTACT (CONTACT_ID, EMP_ID, EMAIL)
VALUES
(1, 101, 'asha@example.com'),
(2, 102, 'bharat@example.com')
ON DUPLICATE KEY UPDATE EMAIL = VALUES(EMAIL);

CREATE UNIQUE INDEX UQ_DEMO_EMPLOYEE_EMAIL
ON DEMO_EMPLOYEE_CONTACT (EMAIL);

-- 7. EXPLAIN: inspect the query execution plan
EXPLAIN
SELECT *
FROM DEMO_EMPLOYEE
WHERE EMP_NAME = 'Asha';

-- 8. EXPLAIN ANALYZE: execute and report actual plan details
EXPLAIN ANALYZE
SELECT *
FROM DEMO_EMPLOYEE
WHERE DEPT_ID = 20 AND SALARY >= 60000;

-- 9. Drop indexes
-- Run only when you intentionally want to remove the indexes.
-- DROP INDEX IDX_DEMO_EMPLOYEE_NAME ON DEMO_EMPLOYEE;
-- DROP INDEX IDX_DEMO_EMPLOYEE_SALARY ON DEMO_EMPLOYEE;
-- DROP INDEX IDX_DEMO_DEPT_SALARY ON DEMO_EMPLOYEE;
-- DROP INDEX UQ_DEMO_EMPLOYEE_EMAIL ON DEMO_EMPLOYEE_CONTACT;

-- 10. Key points
-- PRIMARY KEY: uniquely identifies each row; MySQL uses an index.
-- UNIQUE: prevents duplicate indexed values (NULL behavior depends on column).
-- COMPOSITE: index containing more than one column.
-- FULLTEXT: specialized text-search index for supported text columns.
-- SPATIAL: index for supported spatial data types.
-- An index does not guarantee that MySQL will use it; the optimizer decides.

SHOW INDEX FROM DEMO_EMPLOYEE;
SHOW INDEX FROM DEMO_EMPLOYEE_CONTACT;

-- END OF 015 - INDEXES
