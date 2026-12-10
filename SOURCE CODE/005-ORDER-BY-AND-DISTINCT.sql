
-- =====================================================
-- PROJECT : CRYSTAL CLEAR MYSQL
-- FILE    : 005-ORDER-BY-AND-DISTINCT.sql
-- PURPOSE : Practise ORDER BY and DISTINCT
-- DATABASE: MySQL 8.4
-- TABLES  : EMP, DEPT, J_GRADE
-- =====================================================


-- =====================================================
-- 1. ORDER BY CLAUSE
-- =====================================================

-- Display employees in ascending order of salary.

SELECT *
FROM EMP
ORDER BY SALARY ASC;


-- =====================================================
-- 2. DESCENDING ORDER
-- =====================================================

-- Display employees in descending order of salary.

SELECT *
FROM EMP
ORDER BY SALARY DESC;


-- =====================================================
-- 3. ORDER BY WITHOUT ASC OR DESC
-- =====================================================

-- ASC is the default sorting order.

SELECT *
FROM EMP
ORDER BY F_NAME;


-- =====================================================
-- 4. SORT USING MULTIPLE COLUMNS
-- =====================================================

-- First sort by department ID in ascending order.
-- Within each department, sort salary in descending order.

SELECT *
FROM EMP
ORDER BY DEPT_ID ASC, SALARY DESC;


-- =====================================================
-- 5. SORT USING COLUMN ALIASES
-- =====================================================

SELECT
    EMP_ID,
    F_NAME,
    SALARY AS MONTHLY_SALARY
FROM EMP
ORDER BY MONTHLY_SALARY DESC;


-- =====================================================
-- 6. SORT USING COLUMN POSITIONS
-- =====================================================

-- The first selected column is EMP_ID.
-- The second selected column is F_NAME.
-- The third selected column is SALARY.

SELECT EMP_ID, F_NAME, SALARY
FROM EMP
ORDER BY 3 DESC;


-- =====================================================
-- 7. ORDER BY WITH WHERE CLAUSE
-- =====================================================

-- Retrieve employees earning more than 20000.
-- Display the result in descending salary order.

SELECT *
FROM EMP
WHERE SALARY > 20000
ORDER BY SALARY DESC;


-- =====================================================
-- 8. DISTINCT OPERATOR
-- =====================================================

-- Retrieve unique department IDs from EMP.

SELECT DISTINCT DEPT_ID
FROM EMP;


-- =====================================================
-- 9. DISTINCT ON A SINGLE COLUMN
-- =====================================================

-- Retrieve unique job IDs.

SELECT DISTINCT JOB_ID
FROM EMP;


-- =====================================================
-- 10. DISTINCT ON MULTIPLE COLUMNS
-- =====================================================

-- Retrieve unique combinations of department ID and job ID.

SELECT DISTINCT DEPT_ID, JOB_ID
FROM EMP;


-- =====================================================
-- 11. DISTINCT WITH ORDER BY
-- =====================================================

-- Retrieve unique job IDs in ascending order.

SELECT DISTINCT JOB_ID
FROM EMP
ORDER BY JOB_ID ASC;


-- =====================================================
-- 12. DISTINCT WITH MULTIPLE COLUMNS AND ORDER BY
-- =====================================================

SELECT DISTINCT DEPT_ID, JOB_ID
FROM EMP
ORDER BY DEPT_ID ASC, JOB_ID ASC;


-- =====================================================
-- 13. DISTINCT WITH WHERE CLAUSE
-- =====================================================

-- Retrieve unique job IDs from department 22.

SELECT DISTINCT JOB_ID
FROM EMP
WHERE DEPT_ID = 22;


-- =====================================================
-- 14. DISTINCT AND NULL VALUES
-- =====================================================

-- DISTINCT returns NULL only once if multiple NULL values exist.

SELECT DISTINCT MANAGER_ID
FROM EMP;


-- =====================================================
-- END OF FILE
-- =====================================================
