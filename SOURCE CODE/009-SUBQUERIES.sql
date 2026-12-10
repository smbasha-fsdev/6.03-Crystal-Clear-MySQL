
-- ============================================================
-- FILE 009: SUBQUERIES
-- DATABASE: CRYSTAL_CLEAR_MYSQL
-- MYSQL VERSION: 8.4
-- ============================================================


-- ============================================================
-- 1. INTRODUCTION TO SUBQUERIES
-- ============================================================

-- A subquery is a query written inside another SQL query.

-- The query inside is called the INNER QUERY or SUBQUERY.
-- The query outside is called the OUTER QUERY or MAIN QUERY.

-- A subquery is enclosed within parentheses.

-- The inner query executes to provide a result to the
-- outer query. MySQL may optimize the execution internally.

-- General syntax:

-- SELECT column_name
-- FROM table_name
-- WHERE column_name operator
--     (SELECT column_name
--      FROM another_table);


-- ============================================================
-- 2. SINGLE-ROW SUBQUERY
-- ============================================================

-- A single-row subquery returns only one row.

-- It is commonly used with single-row comparison operators:
-- =
-- >
-- <
-- >=
-- <=
-- <>


-- Example 1: Display employees earning more than
-- the average salary of all employees.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- Explanation:
-- INNER QUERY:
-- SELECT AVG(SALARY) FROM EMP;
--
-- Calculates the average salary.
--
-- OUTER QUERY:
-- Displays employees whose salary is greater
-- than the calculated average salary.


-- Example 2: Display employees earning the highest salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY =
(
    SELECT MAX(SALARY)
    FROM EMP
);


-- Example 3: Display employees earning the lowest salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY =
(
    SELECT MIN(SALARY)
    FROM EMP
);


-- Example 4: Display employees working in the
-- same department as employee ID 7839.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM EMP
    WHERE EMP_ID = 7839
);


-- Example 5: Display employees earning more than
-- the salary of employee ID 7839.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY >
(
    SELECT SALARY
    FROM EMP
    WHERE EMP_ID = 7839
);


-- Example 6: Display employees hired after
-- the employee with ID 7839.

SELECT
    EMP_ID,
    F_NAME,
    HIRE_DATE
FROM EMP
WHERE HIRE_DATE >
(
    SELECT HIRE_DATE
    FROM EMP
    WHERE EMP_ID = 7839
);


-- ============================================================
-- 3. SINGLE-ROW SUBQUERY WITH DIFFERENT OPERATORS
-- ============================================================

-- Example 1: Employees whose salary is not equal
-- to the highest salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY <>
(
    SELECT MAX(SALARY)
    FROM EMP
);


-- Example 2: Employees whose salary is less than
-- or equal to the average salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY <=
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- ============================================================
-- END OF SECTION 1
-- ============================================================

-- ============================================================
-- 4. MULTIPLE-ROW SUBQUERY
-- ============================================================

-- A multiple-row subquery returns more than one row.

-- We cannot normally use =, >, <, >=, <= directly
-- with a subquery that returns multiple rows.

-- We use multiple-row operators such as:
-- IN, NOT IN, ANY, ALL.


-- ============================================================
-- 5. IN OPERATOR WITH SUBQUERY
-- ============================================================

-- IN checks whether a value matches any value
-- returned by the subquery.

-- Example 1: Display employees working in departments
-- located in locations 1700 or 1800.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE LOC_ID IN (1700, 1800)
);


-- Example 2: Display employees working in departments
-- whose names contain the word 'Admin'.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME LIKE '%Admin%'
);


-- ============================================================
-- 6. NOT IN OPERATOR WITH SUBQUERY
-- ============================================================

-- NOT IN checks whether a value does not match
-- any value returned by the subquery.

-- Example 1: Display departments that have no employees.

SELECT
    DEPT_ID,
    DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE DEPT_ID IS NOT NULL
);


-- Example 2: Display employees who are not working
-- in departments located in location 1700.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE LOC_ID = 1700
);


-- IMPORTANT:
-- NOT IN can produce unexpected results if the subquery
-- returns NULL.
-- Use IS NOT NULL inside the subquery when appropriate.


-- ============================================================
-- 7. ANY OPERATOR WITH SUBQUERY
-- ============================================================

-- ANY compares a value with one or more values
-- returned by the subquery.

-- The condition is TRUE if it is satisfied by at least
-- one value returned by the subquery.

-- Example 1: Display employees earning more than
-- ANY salary of employees working in department 20.

SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    DEPT_ID
FROM EMP
WHERE SALARY > ANY
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 20
);


-- Example 2: Display employees earning less than
-- ANY salary of employees working in department 20.

SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    DEPT_ID
FROM EMP
WHERE SALARY < ANY
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 20
);


-- ============================================================
-- 8. ALL OPERATOR WITH SUBQUERY
-- ============================================================

-- ALL compares a value with every value returned
-- by the subquery.

-- The condition must be TRUE for all returned values.

-- Example 1: Display employees earning more than
-- ALL salaries of employees working in department 20.

SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    DEPT_ID
FROM EMP
WHERE SALARY > ALL
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 20
);


-- Example 2: Display employees earning less than
-- ALL salaries of employees working in department 20.

SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    DEPT_ID
FROM EMP
WHERE SALARY < ALL
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 20
);


-- ============================================================
-- END OF SECTION 2
-- ============================================================

-- ============================================================
-- 9. NON-CORRELATED SUBQUERY
-- ============================================================

-- A non-correlated subquery is independent of the outer query.

-- The inner query does not refer to columns of the outer query.

-- It can execute independently and its result is used
-- by the outer query.

-- Example 1: Display employees earning more than
-- the average salary of all employees.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- Explanation:
-- The inner query calculates the average salary.
-- The outer query compares each employee's salary
-- with that average.


-- Example 2: Display employees working in the
-- department named Sales.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Sales'
);


-- ============================================================
-- 10. CORRELATED SUBQUERY
-- ============================================================

-- A correlated subquery refers to a column from the outer query.

-- The inner query depends on the current row being processed
-- by the outer query.

-- It cannot be understood independently without the
-- outer query's column reference.

-- Example 1: Display employees earning more than
-- the average salary of their own department.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY,
    E.DEPT_ID
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);


-- Explanation:
-- E is the outer query alias.
-- E2 is the inner query alias.
--
-- E2.DEPT_ID = E.DEPT_ID connects the inner query
-- to the current employee's department.
--
-- The average salary is calculated separately
-- for the department of each outer employee.


-- Example 2: Display employees earning the highest salary
-- in their respective departments.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY,
    E.DEPT_ID
FROM EMP E
WHERE E.SALARY =
(
    SELECT MAX(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);


-- Example 3: Display employees earning the lowest salary
-- in their respective departments.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY,
    E.DEPT_ID
FROM EMP E
WHERE E.SALARY =
(
    SELECT MIN(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);


-- Example 4: Display employees who have at least
-- one other employee in the same department.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.DEPT_ID
FROM EMP E
WHERE EXISTS
(
    SELECT 1
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
      AND E2.EMP_ID <> E.EMP_ID
);


-- ============================================================
-- 11. DIFFERENCE BETWEEN CORRELATED AND
--     NON-CORRELATED SUBQUERIES
-- ============================================================

-- NON-CORRELATED SUBQUERY:
-- 1. Independent of the outer query.
-- 2. Does not refer to outer query columns.
-- 3. Can execute independently.

-- CORRELATED SUBQUERY:
-- 1. Depends on the outer query.
-- 2. Refers to outer query columns.
-- 3. The logical evaluation is related to each outer row.
-- 4. The optimizer may transform or optimize its execution.


-- ============================================================
-- END OF SECTION 3
-- ============================================================

-- ============================================================
-- 12. EXISTS OPERATOR
-- ============================================================

-- EXISTS checks whether the subquery returns at least one row.

-- If the subquery returns one or more rows, EXISTS is TRUE.

-- If the subquery returns no rows, EXISTS is FALSE.

-- EXISTS is commonly used with correlated subqueries.


-- Example 1: Display departments that have employees.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- Explanation:
-- The inner query checks whether an employee exists
-- for the current department.
--
-- If at least one employee exists, that department
-- is included in the result.


-- Example 2: Display employees who have a manager.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.MANAGER_ID
FROM EMP E
WHERE EXISTS
(
    SELECT 1
    FROM EMP M
    WHERE M.EMP_ID = E.MANAGER_ID
);


-- ============================================================
-- 13. NOT EXISTS OPERATOR
-- ============================================================

-- NOT EXISTS checks whether the subquery returns no rows.

-- If the subquery returns no rows, NOT EXISTS is TRUE.

-- If the subquery returns one or more rows,
-- NOT EXISTS is FALSE.


-- Example 1: Display departments that do not have employees.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- Example 2: Display employees who do not have a manager.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.MANAGER_ID
FROM EMP E
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP M
    WHERE M.EMP_ID = E.MANAGER_ID
);


-- ============================================================
-- 14. DIFFERENCE BETWEEN IN AND EXISTS
-- ============================================================

-- IN checks whether a value matches a value
-- returned by the subquery.

-- EXISTS checks whether the subquery returns
-- at least one row.

-- Example 1: Using IN.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
WHERE D.DEPT_ID IN
(
    SELECT E.DEPT_ID
    FROM EMP E
    WHERE E.DEPT_ID IS NOT NULL
);


-- Example 2: Using EXISTS.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- ============================================================
-- 15. SUBQUERY IN SELECT CLAUSE
-- ============================================================

-- A scalar subquery can be used in the SELECT clause.
-- It must return at most one row and one column.


-- Example 1: Display employee names along with
-- the overall average salary.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY,
    (
        SELECT AVG(SALARY)
        FROM EMP
    ) AS AVERAGE_SALARY
FROM EMP E;


-- Example 2: Display employee names along with
-- their department names using a scalar subquery.

SELECT
    E.EMP_ID,
    E.F_NAME,
    (
        SELECT D.DEPT_NAME
        FROM DEPT D
        WHERE D.DEPT_ID = E.DEPT_ID
    ) AS DEPARTMENT_NAME
FROM EMP E;


-- ============================================================
-- 16. SUBQUERY IN FROM CLAUSE
-- ============================================================

-- A subquery used in the FROM clause is called
-- a DERIVED TABLE.

-- A derived table must have a table alias.


-- Example 1: Calculate the average salary using
-- a derived table.

SELECT
    SALARY_SUMMARY.AVERAGE_SALARY
FROM
(
    SELECT AVG(SALARY) AS AVERAGE_SALARY
    FROM EMP
) AS SALARY_SUMMARY;


-- Example 2: Display employees earning more than
-- the average salary using a derived table.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY
FROM EMP E
CROSS JOIN
(
    SELECT AVG(SALARY) AS AVERAGE_SALARY
    FROM EMP
) AS A
WHERE E.SALARY > A.AVERAGE_SALARY;


-- ============================================================
-- 17. SUBQUERY IN WHERE CLAUSE
-- ============================================================

-- A subquery in the WHERE clause is used to filter records
-- based on the result of another query.


-- Example 1: Display employees earning more than
-- the average salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- Example 2: Display employees working in department 20
-- or departments located in location 1700.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE LOC_ID = 1700
);


-- ============================================================
-- END OF SECTION 4
-- ============================================================

-- ============================================================
-- 18. NESTED SUBQUERIES
-- ============================================================

-- A nested subquery is a subquery written inside another
-- subquery.

-- It means one query contains multiple levels of queries.

-- Example 1: Display employees working in departments
-- located in location 1700.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE LOC_ID =
    (
        SELECT LOC_ID
        FROM DEPT
        WHERE DEPT_ID = 10
    )
);


-- Explanation:
-- LEVEL 1: The innermost query retrieves the location ID
--          of department 10.
--
-- LEVEL 2: The middle query retrieves department IDs
--          belonging to that location.
--
-- LEVEL 3: The outer query retrieves employees
--          working in those departments.


-- Example 2: Display employees earning more than
-- the average salary of department 20.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
    WHERE DEPT_ID =
    (
        SELECT DEPT_ID
        FROM DEPT
        WHERE DEPT_NAME = 'Sales'
    )
);


-- ============================================================
-- 19. MULTIPLE-COLUMN SUBQUERY
-- ============================================================

-- A multiple-column subquery returns more than one column.

-- We can compare multiple columns using row constructors.

-- Example 1: Find employees whose department ID and salary
-- match the department ID and salary of employee 7839.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID,
    SALARY
FROM EMP
WHERE (DEPT_ID, SALARY) =
(
    SELECT DEPT_ID, SALARY
    FROM EMP
    WHERE EMP_ID = 7839
);


-- Example 2: Find employees whose department ID and manager ID
-- match the corresponding values of employee 7839.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID,
    MANAGER_ID
FROM EMP
WHERE (DEPT_ID, MANAGER_ID) =
(
    SELECT DEPT_ID, MANAGER_ID
    FROM EMP
    WHERE EMP_ID = 7839
);


-- Example 3: Find employees whose department ID and salary
-- match any department ID and salary combination returned
-- by the subquery.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.DEPT_ID,
    E.SALARY
FROM EMP E
WHERE (E.DEPT_ID, E.SALARY) IN
(
    SELECT DEPT_ID, MAX(SALARY)
    FROM EMP
    GROUP BY DEPT_ID
);


-- ============================================================
-- 20. MULTIPLE-COLUMN SUBQUERY WITH NOT IN
-- ============================================================

-- NOT IN can also compare multiple columns.

-- Example: Display employees whose department ID and salary
-- combination does not match any department's maximum salary.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.DEPT_ID,
    E.SALARY
FROM EMP E
WHERE (E.DEPT_ID, E.SALARY) NOT IN
(
    SELECT DEPT_ID, MAX(SALARY)
    FROM EMP
    WHERE DEPT_ID IS NOT NULL
      AND SALARY IS NOT NULL
    GROUP BY DEPT_ID
);


-- ============================================================
-- 21. SUBQUERY WITH GROUP BY
-- ============================================================

-- Example 1: Display departments whose average salary
-- is greater than the overall average salary.

SELECT
    DEPT_ID,
    AVG(SALARY) AS DEPARTMENT_AVERAGE
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- Example 2: Display departments having more employees
-- than the average number of employees per department.

SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP
WHERE DEPT_ID IS NOT NULL
GROUP BY DEPT_ID
HAVING COUNT(*) >
(
    SELECT AVG(EMPLOYEE_COUNT)
    FROM
    (
        SELECT COUNT(*) AS EMPLOYEE_COUNT
        FROM EMP
        WHERE DEPT_ID IS NOT NULL
        GROUP BY DEPT_ID
    ) AS DEPARTMENT_COUNTS
);


-- ============================================================
-- END OF SECTION 5
-- ============================================================

-- ============================================================
-- 22. IMPORTANT SUBQUERY INTERVIEW QUESTIONS
-- ============================================================


-- QUESTION 1:
-- Display employees earning more than the overall
-- average salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- QUESTION 2:
-- Display the employee or employees earning
-- the second-highest distinct salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY =
(
    SELECT MAX(SALARY)
    FROM EMP
    WHERE SALARY <
    (
        SELECT MAX(SALARY)
        FROM EMP
    )
);


-- QUESTION 3:
-- Display employees earning the highest salary
-- in each department.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY,
    E.DEPT_ID
FROM EMP E
WHERE E.SALARY =
(
    SELECT MAX(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);


-- QUESTION 4:
-- Display employees earning more than their
-- respective department's average salary.

SELECT
    E.EMP_ID,
    E.F_NAME,
    E.SALARY,
    E.DEPT_ID
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);


-- QUESTION 5:
-- Display departments that have at least one employee.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- QUESTION 6:
-- Display departments that do not have any employees.

SELECT
    D.DEPT_ID,
    D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- QUESTION 7:
-- Display employees who earn more than every employee
-- working in department 20.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY > ALL
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 20
);


-- QUESTION 8:
-- Display employees who earn more than at least
-- one employee working in department 20.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY > ANY
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 20
);


-- QUESTION 9:
-- Display employees working in the same department
-- as employee 7839.

SELECT
    EMP_ID,
    F_NAME,
    DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM EMP
    WHERE EMP_ID = 7839
)
AND EMP_ID <> 7839;


-- QUESTION 10:
-- Display employees who earn more than the
-- second-highest distinct salary.

SELECT
    EMP_ID,
    F_NAME,
    SALARY
FROM EMP
WHERE SALARY >
(
    SELECT MAX(SALARY)
    FROM EMP
    WHERE SALARY <
    (
        SELECT MAX(SALARY)
        FROM EMP
        WHERE SALARY <
        (
            SELECT MAX(SALARY)
            FROM EMP
        )
    )
);


-- ============================================================
-- 23. COMMON SUBQUERY MISTAKES
-- ============================================================

-- MISTAKE 1:
-- Using = when the subquery returns multiple rows.
--
-- A single-value comparison operator such as =
-- expects a scalar result.
--
-- If the subquery returns multiple rows, MySQL
-- raises an error.
--
-- Use IN, ANY, or ALL when appropriate.


-- MISTAKE 2:
-- Forgetting parentheses around a subquery.
--
-- A subquery must be enclosed in parentheses.


-- MISTAKE 3:
-- Using a scalar subquery that returns multiple rows.
--
-- A scalar subquery must return at most one row
-- and exactly one column.


-- MISTAKE 4:
-- Ignoring NULL values when using NOT IN.
--
-- If the subquery returns NULL, NOT IN can produce
-- UNKNOWN instead of TRUE.
--
-- Filter NULL values when appropriate, or use NOT EXISTS.


-- MISTAKE 5:
-- Forgetting the alias for a derived table.
--
-- A subquery in the FROM clause must have a table alias
-- in MySQL.


-- MISTAKE 6:
-- Confusing correlated and non-correlated subqueries.
--
-- A correlated subquery refers to a column from
-- the outer query.
--
-- A non-correlated subquery does not depend on
-- the outer query.


-- ============================================================
-- 24. IMPORTANT SUBQUERY DIFFERENCES
-- ============================================================

-- SINGLE-ROW SUBQUERY:
-- Returns one row.
-- Common operators: =, >, <, >=, <=, <>

-- MULTIPLE-ROW SUBQUERY:
-- Returns multiple rows.
-- Common operators: IN, NOT IN, ANY, ALL

-- MULTIPLE-COLUMN SUBQUERY:
-- Returns more than one column.
-- Can use row constructors such as:
-- (DEPT_ID, SALARY)

-- NON-CORRELATED SUBQUERY:
-- Independent of the outer query.

-- CORRELATED SUBQUERY:
-- Refers to columns from the outer query.

-- NESTED SUBQUERY:
-- A subquery inside another subquery.

-- SCALAR SUBQUERY:
-- Returns one column and at most one row.

-- DERIVED TABLE:
-- A subquery used in the FROM clause.


-- ============================================================
-- 25. FINAL RECORD VERIFICATION
-- ============================================================

-- Verify that all original records are preserved.

SELECT COUNT(*) AS TOTAL_DEPARTMENTS FROM DEPT;

SELECT COUNT(*) AS TOTAL_EMPLOYEES FROM EMP;

SELECT COUNT(*) AS TOTAL_GRADES FROM J_GRADE;


-- ============================================================
-- END OF FILE 009: SUBQUERIES
-- ============================================================
