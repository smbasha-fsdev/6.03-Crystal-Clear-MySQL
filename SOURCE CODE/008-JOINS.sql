
-- ============================================================
-- FILE 008: JOINS
-- DATABASE: CRYSTAL_CLEAR_MYSQL
-- MYSQL VERSION: 8.4
-- ============================================================


-- ============================================================
-- 1. INTRODUCTION TO SQL JOINS
-- ============================================================

-- A JOIN is used to retrieve related data from two or more
-- tables based on a common column or related condition.

-- In our database:
-- EMP table stores employee information.
-- DEPT table stores department information.

-- DEPT_ID is the common column between EMP and DEPT.
-- EMP.DEPT_ID references DEPT.DEPT_ID.

-- Instead of retrieving employee and department information
-- separately, we can combine them using a JOIN.


-- ============================================================
-- 2. WHY ARE JOINS NEEDED?
-- ============================================================

-- Example:
-- The EMP table contains EMP_ID, F_NAME, L_NAME, SALARY,
-- and DEPT_ID.

-- The DEPT table contains DEPT_ID and DEPT_NAME.

-- If we want to display employee names along with their
-- department names, we need to combine both tables.


-- ============================================================
-- 3. INNER JOIN
-- ============================================================

-- INNER JOIN returns only the records that have matching
-- values in both tables.

-- Example 1: Display employee names and department names.

SELECT
    EMP.F_NAME,
    EMP.L_NAME,
    DEPT.DEPT_NAME
FROM EMP
INNER JOIN DEPT
ON EMP.DEPT_ID = DEPT.DEPT_ID;


-- Example 2: Display employee ID, employee name,
-- salary, and department name.

SELECT
    EMP.EMP_ID,
    EMP.F_NAME,
    EMP.L_NAME,
    EMP.SALARY,
    DEPT.DEPT_NAME
FROM EMP
INNER JOIN DEPT
ON EMP.DEPT_ID = DEPT.DEPT_ID;


-- Example 3: Display employees belonging to the
-- Sales department.

SELECT
    EMP.F_NAME,
    EMP.L_NAME,
    DEPT.DEPT_NAME
FROM EMP
INNER JOIN DEPT
ON EMP.DEPT_ID = DEPT.DEPT_ID
WHERE DEPT.DEPT_NAME = 'Sales';


-- ============================================================
-- 4. INNER JOIN USING TABLE ALIASES
-- ============================================================

-- An alias is a temporary alternative name given to a table
-- or column within a SQL query.

-- E represents EMP.
-- D represents DEPT.

SELECT
    E.F_NAME,
    E.L_NAME,
    D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;


-- ============================================================
-- 5. INNER JOIN WITH MULTIPLE CONDITIONS
-- ============================================================

-- We can use additional conditions with AND in the ON clause.

-- Example: Match employees with their departments
-- using the department ID and a department name condition.

SELECT
    E.F_NAME,
    E.L_NAME,
    D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
AND D.DEPT_NAME = 'Sales';


-- ============================================================
-- END OF SECTION 1
-- ============================================================

-- ============================================================
-- 6. LEFT JOIN (LEFT OUTER JOIN)
-- ============================================================

-- LEFT JOIN returns all records from the LEFT table
-- and matching records from the RIGHT table.

-- If no matching record exists in the RIGHT table,
-- the result contains NULL values for the RIGHT table columns.

-- Example 1: Display all employees and their department names.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.DEPT_ID,
    D.DEPT_NAME
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;


-- Example 2: Display employees who do not belong to
-- any matching department.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.DEPT_ID,
    D.DEPT_NAME
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_ID IS NULL;


-- Example 3: Display all departments, including
-- departments that have no matching employees.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    E.EMP_ID,
    E.F_NAME
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID;


-- ============================================================
-- 7. RIGHT JOIN (RIGHT OUTER JOIN)
-- ============================================================

-- RIGHT JOIN returns all records from the RIGHT table
-- and matching records from the LEFT table.

-- If no matching record exists in the LEFT table,
-- the result contains NULL values for the LEFT table columns.

-- Example 1: Display all departments and their employees.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    D.DEPT_ID,
    D.DEPT_NAME
FROM EMP E
RIGHT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;


-- Example 2: Display departments that have no employees.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    E.EMP_ID,
    E.F_NAME
FROM EMP E
RIGHT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.EMP_ID IS NULL;


-- Example 3: Display all employees and departments
-- using RIGHT JOIN with the table order reversed.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    D.DEPT_NAME
FROM DEPT D
RIGHT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID;


-- ============================================================
-- END OF SECTION 2
-- ============================================================

-- ============================================================
-- 8. CROSS JOIN
-- ============================================================

-- CROSS JOIN returns the Cartesian product of two tables.

-- Every row from the first table is combined with
-- every row from the second table.

-- Number of result rows =
-- Number of rows in the first table *
-- Number of rows in the second table.

-- Example 1: CROSS JOIN between DEPT and J_GRADE.

SELECT
    D.DEPT_NAME,
    G.GRADE,
    G.LOW_SAL,
    G.HIGH_SAL
FROM DEPT D
CROSS JOIN J_GRADE G;


-- Example 2: CROSS JOIN between two small result sets.

SELECT
    E.F_NAME,
    D.DEPT_NAME
FROM EMP E
CROSS JOIN DEPT D
LIMIT 20;


-- ============================================================
-- 9. SELF JOIN
-- ============================================================

-- SELF JOIN means joining a table with itself.

-- It is useful when records in the same table are related.

-- Example:
-- In the EMP table, MANAGER_ID stores the EMP_ID
-- of the employee's manager.

-- Therefore, we can join EMP with itself to display
-- employee names and their manager names.

-- E represents the employee.
-- M represents the manager.

-- Example 1: Display employee names and manager names.

SELECT
    E.EMP_ID,
    E.F_NAME AS EMPLOYEE_NAME,
    M.F_NAME AS MANAGER_NAME
FROM EMP E
INNER JOIN EMP M
ON E.MANAGER_ID = M.EMP_ID;


-- Example 2: Display employees and their managers,
-- including employees who do not have a manager.

SELECT
    E.EMP_ID,
    E.F_NAME AS EMPLOYEE_NAME,
    M.F_NAME AS MANAGER_NAME
FROM EMP E
LEFT JOIN EMP M
ON E.MANAGER_ID = M.EMP_ID;


-- Example 3: Display employees who have a manager.

SELECT
    E.F_NAME AS EMPLOYEE_NAME,
    M.F_NAME AS MANAGER_NAME
FROM EMP E
INNER JOIN EMP M
ON E.MANAGER_ID = M.EMP_ID;


-- Example 4: Display employees who do not have a manager.

SELECT
    E.EMP_ID,
    E.F_NAME AS EMPLOYEE_NAME,
    E.MANAGER_ID
FROM EMP E
LEFT JOIN EMP M
ON E.MANAGER_ID = M.EMP_ID
WHERE M.EMP_ID IS NULL;


-- ============================================================
-- END OF SECTION 3
-- ============================================================

-- ============================================================
-- 10. NON-EQUI JOIN
-- ============================================================

-- A NON-EQUI JOIN combines records using comparison
-- operators other than the equality operator (=).

-- Common operators:
-- >
-- <
-- >=
-- <=
-- BETWEEN
-- <>

-- Example 1: Match employee salaries with salary grades.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY,
    G.GRADE,
    G.LOW_SAL,
    G.HIGH_SAL
FROM EMP E
INNER JOIN J_GRADE G
ON E.SALARY BETWEEN G.LOW_SAL AND G.HIGH_SAL;


-- IMPORTANT:
-- This example assumes EMP.SALARY and J_GRADE salary
-- ranges use the same units.
-- Check the source data before interpreting the grade results.


-- Example 2: Use a greater-than condition in a JOIN.

SELECT
    E1.F_NAME AS EMPLOYEE_1,
    E1.SALARY AS SALARY_1,
    E2.F_NAME AS EMPLOYEE_2,
    E2.SALARY AS SALARY_2
FROM EMP E1
INNER JOIN EMP E2
ON E1.SALARY > E2.SALARY;


-- ============================================================
-- 11. JOINING THREE TABLES
-- ============================================================

-- We can join more than two tables in a single SQL query.

-- Example:
-- EMP contains employee information.
-- DEPT contains department information.
-- J_GRADE contains salary grade information.

-- This query matches employee, department, and salary grade.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY,
    D.DEPT_NAME,
    G.GRADE
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
INNER JOIN J_GRADE G
ON E.SALARY BETWEEN G.LOW_SAL AND G.HIGH_SAL;


-- ============================================================
-- 12. JOIN USING DIFFERENT COMPARISON CONDITIONS
-- ============================================================

-- Example: Match employee records with department records
-- and filter departments using an additional condition.

SELECT
    E.F_NAME,
    E.L_NAME,
    D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_ID > 10;


-- ============================================================
-- END OF SECTION 4
-- ============================================================

-- ============================================================
-- 13. FULL OUTER JOIN
-- ============================================================

-- FULL OUTER JOIN returns:
-- 1. Matching records from both tables.
-- 2. Unmatched records from the left table.
-- 3. Unmatched records from the right table.

-- MySQL does not directly support FULL OUTER JOIN.

-- We can simulate it using LEFT JOIN and UNION ALL.

-- Example: Display all employees and all departments,
-- including unmatched records from either table.

SELECT
    E.EMP_ID,
    E.F_NAME,
    D.DEPT_ID,
    D.DEPT_NAME
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID

UNION ALL

SELECT
    E.EMP_ID,
    E.F_NAME,
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.EMP_ID IS NULL;


-- ============================================================
-- END OF SECTION 5
-- ============================================================

-- ============================================================
-- 14. DIFFERENCE BETWEEN SQL JOINS
-- ============================================================

-- INNER JOIN:
-- Returns only matching records from both tables.

-- LEFT JOIN:
-- Returns all records from the left table and matching
-- records from the right table.

-- RIGHT JOIN:
-- Returns all records from the right table and matching
-- records from the left table.

-- CROSS JOIN:
-- Returns the Cartesian product of two tables.

-- SELF JOIN:
-- Joins a table with itself.

-- NON-EQUI JOIN:
-- Joins tables using comparison conditions other than =.

-- FULL OUTER JOIN:
-- Returns matching and unmatched records from both tables.
-- MySQL can simulate this using LEFT JOIN and UNION ALL.


-- ============================================================
-- 15. DIFFERENCE BETWEEN ON AND WHERE
-- ============================================================

-- ON:
-- Specifies the condition used to match records
-- between joined tables.

-- WHERE:
-- Filters records after the join result is formed.

-- Example 1: Filter department records using ON.

SELECT
    E.F_NAME,
    D.DEPT_NAME
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
AND D.DEPT_NAME = 'Sales';


-- Example 2: Filter department records using WHERE.

SELECT
    E.F_NAME,
    D.DEPT_NAME
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_NAME = 'Sales';


-- IMPORTANT:
-- These two queries may return different results.
--
-- In Example 1:
-- All employees are retained. Employees without a matching
-- Sales department receive NULL for department columns.
--
-- In Example 2:
-- The WHERE condition removes rows where D.DEPT_NAME is NULL.
-- Therefore, unmatched employees are not included.


-- ============================================================
-- 16. FIND EMPLOYEES WITHOUT A MATCHING DEPARTMENT
-- ============================================================

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.DEPT_ID
FROM EMP E
LEFT JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
WHERE D.DEPT_ID IS NULL;


-- ============================================================
-- 17. FIND DEPARTMENTS WITHOUT EMPLOYEES
-- ============================================================

SELECT
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
WHERE E.EMP_ID IS NULL;


-- ============================================================
-- 18. FIND EMPLOYEES WHO EARN MORE THAN THEIR MANAGERS
-- ============================================================

SELECT
    E.F_NAME AS EMPLOYEE_NAME,
    E.SALARY AS EMPLOYEE_SALARY,
    M.F_NAME AS MANAGER_NAME,
    M.SALARY AS MANAGER_SALARY
FROM EMP E
INNER JOIN EMP M
ON E.MANAGER_ID = M.EMP_ID
WHERE E.SALARY > M.SALARY;


-- ============================================================
-- 19. DISPLAY EMPLOYEE COUNT IN EACH DEPARTMENT
-- ============================================================

SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    COUNT(E.EMP_ID) AS TOTAL_EMPLOYEES
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY
    D.DEPT_ID,
    D.DEPT_NAME
ORDER BY D.DEPT_ID;


-- ============================================================
-- 20. DISPLAY DEPARTMENT-WISE TOTAL SALARY
-- ============================================================

SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
LEFT JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY
    D.DEPT_ID,
    D.DEPT_NAME
ORDER BY D.DEPT_ID;


-- ============================================================
-- END OF FILE 008: JOINS
-- ============================================================
