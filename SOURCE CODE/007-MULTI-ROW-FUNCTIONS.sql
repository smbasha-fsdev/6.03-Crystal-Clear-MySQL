
-- ============================================================
-- PROJECT      : CRYSTAL CLEAR MYSQL
-- FILE         : 007-MULTI-ROW-FUNCTIONS.sql
-- TOPIC        : MULTI-ROW FUNCTIONS / AGGREGATE FUNCTIONS
-- DATABASE     : CRYSTAL_CLEAR_MYSQL
-- MYSQL VERSION: 8.4
-- ============================================================


-- 1. INTRODUCTION
-- ------------------------------------------------------------
-- Multi-row functions are also called aggregate functions.
--
-- They perform calculations on multiple rows and return
-- a single result for all rows or one result for each group.
--
-- IMPORTANT AGGREGATE FUNCTIONS:
-- 1. COUNT()
-- 2. SUM()
-- 3. AVG()
-- 4. MIN()
-- 5. MAX()
--
-- Aggregate functions are commonly used with:
-- SELECT
-- WHERE (to filter rows before aggregation)
-- GROUP BY
-- HAVING
-- ORDER BY


-- 2. COUNT() FUNCTION
-- ------------------------------------------------------------
-- COUNT() returns the number of rows or non-NULL values.


-- 2.1 COUNT(*)
-- Counts all rows, including rows containing NULL values.

SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;


-- 2.2 COUNT(COLUMN_NAME)
-- Counts only non-NULL values in the specified column.

SELECT COUNT(COMMISSION_PCT) AS EMPLOYEES_WITH_COMMISSION
FROM EMP;


-- 2.3 COUNT(DISTINCT COLUMN_NAME)
-- Counts unique non-NULL values.

SELECT COUNT(DISTINCT DEPT_ID) AS TOTAL_DEPARTMENTS_WITH_EMPLOYEES
FROM EMP;


-- 2.4 COUNT() WITH A CONDITION
-- Counts employees whose salary is greater than 5000.

SELECT COUNT(*) AS EMPLOYEES_ABOVE_5000
FROM EMP
WHERE SALARY > 5000;


-- 2.5 COUNT() WITH MULTIPLE CONDITIONS

SELECT COUNT(*) AS EMPLOYEES_IN_DEPT_20
FROM EMP
WHERE DEPT_ID = 20;


-- 3. SUM() FUNCTION
-- ------------------------------------------------------------
-- SUM() returns the total of numeric values.
-- NULL values are ignored.


-- 3.1 SUM() OF SALARY

SELECT SUM(SALARY) AS TOTAL_SALARY
FROM EMP;


-- 3.2 SUM() WITH A CONDITION

SELECT SUM(SALARY) AS TOTAL_SALARY_DEPT_20
FROM EMP
WHERE DEPT_ID = 20;


-- 3.3 SUM() OF COMMISSION

SELECT SUM(COMMISSION_PCT) AS TOTAL_COMMISSION_PERCENTAGE
FROM EMP;


-- 3.4 SUM() WITH DISTINCT
-- Adds only distinct non-NULL values.

SELECT SUM(DISTINCT SALARY) AS TOTAL_DISTINCT_SALARIES
FROM EMP;


-- 4. AVG() FUNCTION
-- ------------------------------------------------------------
-- AVG() returns the average of numeric values.
-- NULL values are ignored.


-- 4.1 AVERAGE SALARY

SELECT AVG(SALARY) AS AVERAGE_SALARY
FROM EMP;


-- 4.2 AVERAGE SALARY WITH A CONDITION

SELECT AVG(SALARY) AS AVERAGE_SALARY_DEPT_20
FROM EMP
WHERE DEPT_ID = 20;


-- 4.3 AVERAGE COMMISSION

SELECT AVG(COMMISSION_PCT) AS AVERAGE_COMMISSION
FROM EMP;


-- 4.4 AVERAGE OF DISTINCT SALARIES

SELECT AVG(DISTINCT SALARY) AS AVERAGE_DISTINCT_SALARY
FROM EMP;


-- 5. MIN() FUNCTION
-- ------------------------------------------------------------
-- MIN() returns the smallest value.
-- NULL values are ignored.


-- 5.1 MINIMUM SALARY

SELECT MIN(SALARY) AS MINIMUM_SALARY
FROM EMP;


-- 5.2 MINIMUM SALARY IN DEPARTMENT 20

SELECT MIN(SALARY) AS MINIMUM_SALARY_DEPT_20
FROM EMP
WHERE DEPT_ID = 20;


-- 5.3 MINIMUM HIRE DATE

SELECT MIN(HIRE_DATE) AS FIRST_HIRE_DATE
FROM EMP;


-- 6. MAX() FUNCTION
-- ------------------------------------------------------------
-- MAX() returns the greatest value.
-- NULL values are ignored.


-- 6.1 MAXIMUM SALARY

SELECT MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP;


-- 6.2 MAXIMUM SALARY IN DEPARTMENT 20

SELECT MAX(SALARY) AS MAXIMUM_SALARY_DEPT_20
FROM EMP
WHERE DEPT_ID = 20;


-- 6.3 MAXIMUM HIRE DATE

SELECT MAX(HIRE_DATE) AS LATEST_HIRE_DATE
FROM EMP;


-- 7. MULTIPLE AGGREGATE FUNCTIONS IN ONE QUERY
-- ------------------------------------------------------------
-- Multiple aggregate functions can be used in one SELECT query.

SELECT
    COUNT(*) AS TOTAL_EMPLOYEES,
    SUM(SALARY) AS TOTAL_SALARY,
    AVG(SALARY) AS AVERAGE_SALARY,
    MIN(SALARY) AS MINIMUM_SALARY,
    MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP;


-- ============================================================
-- END OF AGGREGATE FUNCTIONS
-- ============================================================

-- ============================================================
-- 8. GROUP BY CLAUSE
-- ============================================================
-- GROUP BY groups rows that have the same values
-- in the specified column or columns.
--
-- Aggregate functions can then calculate one result
-- for each group.


-- 8.1 GROUP BY DEPT_ID
-- Counts employees department-wise.

SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPT_ID;


-- 8.2 GROUP BY WITH SUM()
-- Calculates total salary department-wise.

SELECT
    DEPT_ID,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;


-- 8.3 GROUP BY WITH AVG()
-- Calculates average salary department-wise.

SELECT
    DEPT_ID,
    AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID;


-- 8.4 GROUP BY WITH MIN() AND MAX()
-- Finds minimum and maximum salary department-wise.

SELECT
    DEPT_ID,
    MIN(SALARY) AS MINIMUM_SALARY,
    MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID;


-- 8.5 GROUP BY MULTIPLE COLUMNS
-- Groups employees by department and job.

SELECT
    DEPT_ID,
    JOB_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPT_ID, JOB_ID;


-- 8.6 GROUP BY WITH ORDER BY
-- Displays departments in ascending order of total salary.

SELECT
    DEPT_ID,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY TOTAL_SALARY ASC;


-- 8.7 GROUP BY WITH DISTINCT
-- Counts distinct job IDs in each department.

SELECT
    DEPT_ID,
    COUNT(DISTINCT JOB_ID) AS UNIQUE_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID;


-- 8.8 GROUP BY WITH JOIN
-- Displays department names and employee counts.
-- LEFT JOIN also keeps departments with no employees.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME;


-- ============================================================
-- 9. HAVING CLAUSE
-- ============================================================
-- HAVING filters groups after GROUP BY.
--
-- WHERE filters individual rows before grouping.
-- HAVING filters groups after aggregation.


-- 9.1 HAVING WITH COUNT()
-- Displays departments having more than 2 employees.

SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2;


-- 9.2 HAVING WITH SUM()
-- Displays departments whose total salary is greater than 10000.

SELECT
    DEPT_ID,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 10000;


-- 9.3 HAVING WITH AVG()
-- Displays departments whose average salary is greater than 5000.

SELECT
    DEPT_ID,
    AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 5000;


-- 9.4 HAVING WITH MIN() AND MAX()
-- Displays departments whose maximum salary is greater than 8000.

SELECT
    DEPT_ID,
    MIN(SALARY) AS MINIMUM_SALARY,
    MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) > 8000;


-- 9.5 HAVING WITH MULTIPLE CONDITIONS
-- Displays departments with more than 2 employees
-- and total salary greater than 10000.

SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2
   AND SUM(SALARY) > 10000;


-- 9.6 HAVING WITH ORDER BY
-- Displays departments with more than 1 employee,
-- sorted by employee count in descending order.

SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 1
ORDER BY TOTAL_EMPLOYEES DESC;


-- ============================================================
-- 10. WHERE VS HAVING
-- ============================================================

-- WHERE filters individual employees before grouping.
-- HAVING filters department groups after grouping.
--
-- Example:
-- First select employees whose salary is greater than 3000.
-- Then group those employees by department.
-- Finally display departments having more than 1 employee.

SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE SALARY > 3000
GROUP BY DEPT_ID
HAVING COUNT(*) > 1;


-- ============================================================
-- END OF GROUP BY AND HAVING
-- ============================================================

-- ============================================================
-- 11. AGGREGATE FUNCTIONS WITH NULL VALUES
-- ============================================================

-- 11.1 COUNT(*) COUNTS ALL ROWS
-- NULL values in individual columns do not exclude a row.

SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;


-- 11.2 COUNT(COLUMN_NAME) IGNORES NULL VALUES

SELECT COUNT(COMMISSION_PCT) AS NON_NULL_COMMISSIONS
FROM EMP;


-- 11.3 SUM() IGNORES NULL VALUES

SELECT SUM(COMMISSION_PCT) AS TOTAL_COMMISSION
FROM EMP;


-- 11.4 AVG() IGNORES NULL VALUES
-- NULL values are not included in the average calculation.

SELECT AVG(COMMISSION_PCT) AS AVERAGE_COMMISSION
FROM EMP;


-- 11.5 CHECK NULL VALUES USING IS NULL

SELECT COUNT(*) AS EMPLOYEES_WITHOUT_COMMISSION
FROM EMP
WHERE COMMISSION_PCT IS NULL;


-- 11.6 COALESCE() WITH SUM()
-- Returns 0 if SUM() produces NULL.

SELECT
    COALESCE(SUM(COMMISSION_PCT), 0) AS TOTAL_COMMISSION
FROM EMP;


-- ============================================================
-- 12. GROUP_CONCAT() FUNCTION
-- ============================================================
-- GROUP_CONCAT() combines values from multiple rows
-- into one string for each group.
--
-- It is a MySQL aggregate function.


-- 12.1 GROUP_CONCAT() WITHOUT GROUP BY

SELECT
    GROUP_CONCAT(F_NAME) AS EMPLOYEE_NAMES
FROM EMP;


-- 12.2 GROUP_CONCAT() WITH GROUP BY
-- Displays employee names department-wise.

SELECT
    DEPT_ID,
    GROUP_CONCAT(F_NAME) AS EMPLOYEE_NAMES
FROM EMP
GROUP BY DEPT_ID;


-- 12.3 GROUP_CONCAT() WITH SEPARATOR
-- Uses a comma and space between employee names.

SELECT
    DEPT_ID,
    GROUP_CONCAT(F_NAME SEPARATOR ', ') AS EMPLOYEE_NAMES
FROM EMP
GROUP BY DEPT_ID;


-- 12.4 GROUP_CONCAT() WITH ORDER BY
-- Sorts employee names alphabetically within each group.

SELECT
    DEPT_ID,
    GROUP_CONCAT(F_NAME ORDER BY F_NAME ASC SEPARATOR ', ') AS EMPLOYEE_NAMES
FROM EMP
GROUP BY DEPT_ID;


-- 12.5 GROUP_CONCAT() WITH DISTINCT
-- Displays unique job IDs department-wise.

SELECT
    DEPT_ID,
    GROUP_CONCAT(DISTINCT JOB_ID ORDER BY JOB_ID SEPARATOR ', ') AS JOB_LIST
FROM EMP
GROUP BY DEPT_ID;


-- ============================================================
-- 13. GROUP BY WITH ROLLUP
-- ============================================================
-- WITH ROLLUP adds summary rows to grouped results.
-- The summary row contains NULL in the grouping column.


-- 13.1 DEPARTMENT-WISE SALARY AND GRAND TOTAL

SELECT
    DEPT_ID,
    SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID WITH ROLLUP;


-- 13.2 DEPARTMENT-WISE EMPLOYEE COUNT AND GRAND TOTAL

SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
GROUP BY DEPT_ID WITH ROLLUP;


-- ============================================================
-- 14. AGGREGATE FUNCTIONS WITH DISTINCT
-- ============================================================

-- 14.1 COUNT DISTINCT JOB IDs

SELECT COUNT(DISTINCT JOB_ID) AS UNIQUE_JOBS
FROM EMP;


-- 14.2 COUNT DISTINCT DEPARTMENT IDs

SELECT COUNT(DISTINCT DEPT_ID) AS UNIQUE_DEPARTMENTS
FROM EMP;


-- 14.3 SUM DISTINCT SALARIES

SELECT SUM(DISTINCT SALARY) AS DISTINCT_SALARY_TOTAL
FROM EMP;


-- 14.4 AVG DISTINCT SALARIES

SELECT AVG(DISTINCT SALARY) AS DISTINCT_AVERAGE_SALARY
FROM EMP;


-- ============================================================
-- 15. AGGREGATE FUNCTIONS WITHOUT GROUP BY
-- ============================================================
-- An aggregate query without GROUP BY generally returns
-- one result row for the entire selected set.


SELECT
    COUNT(*) AS TOTAL_EMPLOYEES,
    SUM(SALARY) AS TOTAL_SALARY,
    AVG(SALARY) AS AVERAGE_SALARY
FROM EMP;


-- ============================================================
-- 16. FINAL RECORD VERIFICATION
-- ============================================================

SELECT COUNT(*) AS TOTAL_DEPARTMENTS
FROM DEPT;

SELECT COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;

SELECT COUNT(*) AS TOTAL_GRADES
FROM J_GRADE;


-- ============================================================
-- END OF FILE 007
-- CRYSTAL CLEAR MYSQL
-- ============================================================
