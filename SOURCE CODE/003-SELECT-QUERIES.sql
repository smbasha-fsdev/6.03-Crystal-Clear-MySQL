
-- =====================================================
-- PROJECT : CRYSTAL CLEAR MYSQL
-- FILE    : 003-SELECT-QUERIES.sql
-- PURPOSE : Practise SELECT statements
-- DATABASE: MySQL 8.4
-- TABLES  : EMP, DEPT, J_GRADE
-- =====================================================


-- =====================================================
-- 1. RETRIEVE ALL COLUMNS FROM EMP
-- =====================================================

SELECT *
FROM EMP;


-- =====================================================
-- 2. RETRIEVE ALL COLUMNS FROM DEPT
-- =====================================================

SELECT *
FROM DEPT;


-- =====================================================
-- 3. RETRIEVE ALL COLUMNS FROM J_GRADE
-- =====================================================

SELECT *
FROM J_GRADE;


-- =====================================================
-- 4. RETRIEVE SPECIFIC COLUMNS FROM EMP
-- =====================================================

SELECT EMP_ID, F_NAME, L_NAME, SALARY
FROM EMP;


-- =====================================================
-- 5. RETRIEVE SPECIFIC COLUMNS FROM DEPT
-- =====================================================

SELECT DEPT_ID, DEPT_NAME
FROM DEPT;


-- =====================================================
-- 6. RETRIEVE SPECIFIC COLUMNS FROM J_GRADE
-- =====================================================

SELECT GRADE, LOW_SAL, HIGH_SAL
FROM J_GRADE;


-- =====================================================
-- 7. USE COLUMN ALIASES
-- =====================================================

SELECT
    EMP_ID AS EMPLOYEE_ID,
    F_NAME AS FIRST_NAME,
    L_NAME AS LAST_NAME,
    SALARY AS MONTHLY_SALARY
FROM EMP;


-- =====================================================
-- 8. USE TABLE ALIASES
-- =====================================================

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY
FROM EMP AS E;


-- =====================================================
-- 9. PERFORM ARITHMETIC OPERATIONS IN SELECT
-- =====================================================

-- Add 1000 to each employee's salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    SALARY + 1000 AS INCREASED_SALARY
FROM EMP;


-- =====================================================
-- 10. CALCULATE ANNUAL SALARY
-- =====================================================

-- Assuming SALARY represents monthly salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY AS MONTHLY_SALARY,
    SALARY * 12 AS ANNUAL_SALARY
FROM EMP;


-- =====================================================
-- 11. RETRIEVE A FIXED VALUE USING SELECT
-- =====================================================

SELECT
    'CRYSTAL CLEAR MYSQL' AS PROJECT_NAME,
    'MYSQL 8.4' AS DATABASE_VERSION;


-- =====================================================
-- 12. RETRIEVE THE TOTAL NUMBER OF COLUMNS
-- =====================================================

-- This query displays selected employee information.
-- It does not count the physical table columns.

SELECT
    EMP_ID,
    F_NAME,
    L_NAME,
    JOB_ID,
    SALARY
FROM EMP;


-- =====================================================
-- END OF FILE
-- =====================================================
