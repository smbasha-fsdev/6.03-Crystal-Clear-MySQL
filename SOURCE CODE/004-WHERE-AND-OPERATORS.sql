
-- =====================================================
-- PROJECT : CRYSTAL CLEAR MYSQL
-- FILE    : 004-WHERE-AND-OPERATORS.sql
-- PURPOSE : Practise WHERE clause and SQL operators
-- DATABASE: MySQL 8.4
-- TABLES  : EMP, DEPT, J_GRADE
-- =====================================================


-- =====================================================
-- 1. WHERE CLAUSE
-- =====================================================

-- Retrieve employees whose salary is 34000.

SELECT *
FROM EMP
WHERE SALARY = 34000;


-- =====================================================
-- 2. COMPARISON OPERATORS
-- =====================================================

-- Equal to (=)

SELECT *
FROM EMP
WHERE DEPT_ID = 22;


-- Not equal to (!=)

SELECT *
FROM EMP
WHERE DEPT_ID != 22;


-- Not equal to (<>)

SELECT *
FROM EMP
WHERE DEPT_ID <> 22;


-- Greater than (>)

SELECT *
FROM EMP
WHERE SALARY > 30000;


-- Less than (<)

SELECT *
FROM EMP
WHERE SALARY < 20000;


-- Greater than or equal to (>=)

SELECT *
FROM EMP
WHERE SALARY >= 30000;


-- Less than or equal to (<=)

SELECT *
FROM EMP
WHERE SALARY <= 20000;


-- =====================================================
-- 3. LOGICAL OPERATORS
-- =====================================================

-- AND: Both conditions must be TRUE.

SELECT *
FROM EMP
WHERE DEPT_ID = 22
AND SALARY > 30000;


-- OR: At least one condition must be TRUE.

SELECT *
FROM EMP
WHERE DEPT_ID = 22
OR SALARY > 50000;


-- NOT: Reverses a condition.

SELECT *
FROM EMP
WHERE NOT DEPT_ID = 22;


-- Multiple conditions using AND and OR.

SELECT *
FROM EMP
WHERE DEPT_ID = 22
AND (SALARY > 30000 OR JOB_ID = 'ST_CLERK');


-- =====================================================
-- 4. BETWEEN OPERATOR
-- =====================================================

-- Retrieve employees whose salary is between 20000 and 40000.
-- BETWEEN includes both boundary values.

SELECT *
FROM EMP
WHERE SALARY BETWEEN 20000 AND 40000;


-- NOT BETWEEN

SELECT *
FROM EMP
WHERE SALARY NOT BETWEEN 20000 AND 40000;


-- =====================================================
-- 5. IN OPERATOR
-- =====================================================

-- Retrieve employees belonging to departments 22, 23 and 24.

SELECT *
FROM EMP
WHERE DEPT_ID IN (22, 23, 24);


-- NOT IN

SELECT *
FROM EMP
WHERE DEPT_ID NOT IN (22, 23, 24);


-- =====================================================
-- 6. LIKE OPERATOR
-- =====================================================

-- Names starting with 'A'.

SELECT *
FROM EMP
WHERE F_NAME LIKE 'A%';


-- Names ending with 'a'.

SELECT *
FROM EMP
WHERE F_NAME LIKE '%a';


-- Names containing 'an'.

SELECT *
FROM EMP
WHERE F_NAME LIKE '%an%';


-- Names with exactly four characters.

SELECT *
FROM EMP
WHERE F_NAME LIKE '____';


-- Names whose second character is 'a'.

SELECT *
FROM EMP
WHERE F_NAME LIKE '_a%';


-- =====================================================
-- 7. NOT LIKE OPERATOR
-- =====================================================

-- Names not starting with 'A'.

SELECT *
FROM EMP
WHERE F_NAME NOT LIKE 'A%';


-- =====================================================
-- 8. IS NULL OPERATOR
-- =====================================================

-- Retrieve employees without a manager ID.

SELECT *
FROM EMP
WHERE MANAGER_ID IS NULL;


-- Retrieve employees without commission percentage.

SELECT *
FROM EMP
WHERE COMMISSION_PCT IS NULL;


-- =====================================================
-- 9. IS NOT NULL OPERATOR
-- =====================================================

-- Retrieve employees who have a manager ID.

SELECT *
FROM EMP
WHERE MANAGER_ID IS NOT NULL;


-- Retrieve employees who have a commission percentage.

SELECT *
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL;


-- =====================================================
-- 10. COMBINATION OF OPERATORS
-- =====================================================

-- Employees in departments 22 or 23
-- whose salary is greater than 20000.

SELECT *
FROM EMP
WHERE DEPT_ID IN (22, 23)
AND SALARY > 20000;


-- Employees whose salary is between 10000 and 50000
-- and whose first name starts with 'M'.

SELECT *
FROM EMP
WHERE SALARY BETWEEN 10000 AND 50000
AND F_NAME LIKE 'M%';


-- =====================================================
-- END OF FILE
-- =====================================================
