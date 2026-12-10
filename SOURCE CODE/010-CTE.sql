
-- ============================================================
-- FILE 010: COMMON TABLE EXPRESSIONS (CTE)
-- DATABASE: CRYSTAL_CLEAR_MYSQL
-- MYSQL VERSION: 8.4.9
-- ============================================================


-- ============================================================
-- SECTION 1: INTRODUCTION TO CTE
-- ============================================================

-- 1. What is a CTE?
--
-- CTE stands for Common Table Expression.
--
-- A CTE is a temporary named result set that is defined
-- using the WITH keyword.
--
-- We can use a CTE inside a SELECT, INSERT, UPDATE or DELETE
-- statement.
--
-- A CTE exists only for the duration of the single statement
-- in which it is defined.
--
-- It helps us write complex queries in a simple and readable way.
--
-- A CTE is not a permanently stored table.


-- 2. Basic CTE Syntax
--
-- WITH cte_name AS
-- (
--     SELECT column_names
--     FROM table_name
-- )
-- SELECT *
-- FROM cte_name;
--
--
-- Explanation:
--
-- WITH       : Starts the CTE definition.
-- cte_name   : Name given to the temporary result set.
-- AS         : Introduces the query that produces the result.
-- SELECT     : Retrieves data from the CTE.
--
-- The CTE is defined first and used by the main query.


-- 3. First CTE Example
--
-- Display all employees using a CTE.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE;


-- 4. CTE with Selected Columns
--
-- Display employee names and salaries using a CTE.

WITH EMPLOYEE_CTE AS
(
    SELECT
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT
    F_NAME,
    L_NAME,
    SALARY
FROM EMPLOYEE_CTE;


-- 5. CTE with WHERE Condition
--
-- Display employees whose salary is greater than 3000.

WITH HIGH_SALARY_EMPLOYEES AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
    WHERE SALARY > 3000
)
SELECT *
FROM HIGH_SALARY_EMPLOYEES;


-- 6. CTE with ORDER BY
--
-- Display employees in descending order of salary.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
ORDER BY SALARY DESC;


-- 7. CTE with Column Aliases
--
-- We can assign new column names to the CTE result.

WITH EMPLOYEE_CTE
(
    EMPLOYEE_ID,
    FIRST_NAME,
    LAST_NAME,
    MONTHLY_SALARY
)
AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE;


-- END OF SECTION 1

-- ============================================================
-- SECTION 2: MULTIPLE CTEs
-- ============================================================

-- 1. What are Multiple CTEs?
--
-- We can define more than one CTE in a single WITH clause.
--
-- Each CTE definition is separated by a comma.
--
-- Syntax:
--
-- WITH
-- cte_name1 AS
-- (
--     SELECT ...
-- ),
-- cte_name2 AS
-- (
--     SELECT ...
-- )
-- SELECT ...
-- FROM cte_name1;
--
-- All CTEs defined in the WITH clause can be used
-- by the main query.


-- 2. Creating Two CTEs
--
-- First CTE: Display employees.
-- Second CTE: Display departments.

WITH
EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
),
DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT *
FROM EMPLOYEE_CTE;


-- 3. Using Two CTEs Together
--
-- Display employee names along with department names.

WITH
EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
),
DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    D.DEPT_NAME
FROM EMPLOYEE_CTE E
INNER JOIN DEPARTMENT_CTE D
ON E.DEPT_ID = D.DEPT_ID;


-- 4. Using One CTE Inside Another CTE
--
-- A later CTE can refer to an earlier CTE
-- defined in the same WITH clause.
--
-- First CTE: Select employees whose salary is greater than 3000.
-- Second CTE: Select employees from the first CTE
-- whose department ID is 20.

WITH
HIGH_SALARY_EMPLOYEES AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
    WHERE SALARY > 3000
),
DEPT_20_EMPLOYEES AS
(
    SELECT *
    FROM HIGH_SALARY_EMPLOYEES
    WHERE DEPT_ID = 20
)
SELECT *
FROM DEPT_20_EMPLOYEES;


-- 5. Multiple CTEs with Different Conditions
--
-- First CTE: Employees earning more than 3000.
-- Second CTE: Employees earning 3000 or less.
--
-- Display both groups using UNION ALL.

WITH
HIGH_SALARY_EMPLOYEES AS
(
    SELECT
        EMP_ID,
        F_NAME,
        SALARY
    FROM EMP
    WHERE SALARY > 3000
),
LOW_SALARY_EMPLOYEES AS
(
    SELECT
        EMP_ID,
        F_NAME,
        SALARY
    FROM EMP
    WHERE SALARY <= 3000
)
SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    'HIGH SALARY' AS SALARY_CATEGORY
FROM HIGH_SALARY_EMPLOYEES

UNION ALL

SELECT
    EMP_ID,
    F_NAME,
    SALARY,
    'LOW SALARY' AS SALARY_CATEGORY
FROM LOW_SALARY_EMPLOYEES;


-- 6. Multiple CTEs with Aggregation
--
-- First CTE: Calculate total salary department-wise.
-- Second CTE: Select departments whose total salary
-- is greater than 5000.

WITH
DEPARTMENT_SALARY AS
(
    SELECT
        DEPT_ID,
        SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
),
HIGH_SALARY_DEPARTMENTS AS
(
    SELECT *
    FROM DEPARTMENT_SALARY
    WHERE TOTAL_SALARY > 5000
)
SELECT *
FROM HIGH_SALARY_DEPARTMENTS
ORDER BY TOTAL_SALARY DESC;


-- END OF SECTION 2

-- ============================================================
-- SECTION 3: CTE WITH WHERE, ORDER BY AND JOIN
-- ============================================================


-- 1. CTE with WHERE Condition
--
-- Display employees whose salary is greater than 2000.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE SALARY > 2000;


-- 2. CTE with Multiple WHERE Conditions
--
-- Display employees whose salary is greater than 2000
-- and whose department ID is 20.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE SALARY > 2000
AND DEPT_ID = 20;


-- 3. CTE with ORDER BY ASC
--
-- Display employees in ascending order of salary.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
ORDER BY SALARY ASC;


-- 4. CTE with ORDER BY DESC
--
-- Display employees in descending order of salary.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
ORDER BY SALARY DESC;


-- 5. CTE with INNER JOIN
--
-- Display employee details along with department names.
--
-- Only matching department records are displayed.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
),
DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY,
    D.DEPT_NAME
FROM EMPLOYEE_CTE E
INNER JOIN DEPARTMENT_CTE D
ON E.DEPT_ID = D.DEPT_ID;


-- 6. CTE with LEFT JOIN
--
-- Display all departments and their employees.
--
-- Departments without employees are also displayed.

WITH
DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
),
EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        DEPT_ID
    FROM EMP
)
SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME
FROM DEPARTMENT_CTE D
LEFT JOIN EMPLOYEE_CTE E
ON D.DEPT_ID = E.DEPT_ID
ORDER BY D.DEPT_ID;


-- 7. CTE with RIGHT JOIN
--
-- Display all employees and their matching department details.
--
-- All employees are displayed, even if no matching
-- department is found.

WITH
EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        DEPT_ID
    FROM EMP
),
DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    D.DEPT_NAME
FROM DEPARTMENT_CTE D
RIGHT JOIN EMPLOYEE_CTE E
ON D.DEPT_ID = E.DEPT_ID;


-- 8. CTE with SELF JOIN
--
-- Display employee names along with their manager names.
--
-- EMPLOYEE_CTE is referenced twice:
-- E  : Represents employees.
-- M  : Represents managers.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        MANAGER_ID
    FROM EMP
)
SELECT
    E.EMP_ID,
    E.F_NAME AS EMPLOYEE_NAME,
    M.F_NAME AS MANAGER_NAME
FROM EMPLOYEE_CTE E
LEFT JOIN EMPLOYEE_CTE M
ON E.MANAGER_ID = M.EMP_ID;


-- 9. CTE with JOIN and WHERE
--
-- Display employees working in departments
-- whose department ID is 20.

WITH
EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
),
DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY,
    D.DEPT_NAME
FROM EMPLOYEE_CTE E
INNER JOIN DEPARTMENT_CTE D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.DEPT_ID = 20;


-- END OF SECTION 3

-- ============================================================
-- SECTION 4: CTE WITH GROUP BY, HAVING AND AGGREGATE FUNCTIONS
-- ============================================================


-- 1. CTE with GROUP BY
--
-- Display the total number of employees in each department.

WITH DEPARTMENT_EMPLOYEES AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_EMPLOYEES
ORDER BY DEPT_ID;


-- 2. CTE with COUNT()
--
-- Count employees department-wise.

WITH EMPLOYEE_COUNT AS
(
    SELECT
        DEPT_ID,
        COUNT(EMP_ID) AS TOTAL_EMPLOYEES
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM EMPLOYEE_COUNT;


-- 3. CTE with SUM()
--
-- Calculate total salary department-wise.

WITH DEPARTMENT_SALARY AS
(
    SELECT
        DEPT_ID,
        SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_SALARY
ORDER BY TOTAL_SALARY DESC;


-- 4. CTE with AVG()
--
-- Calculate average salary department-wise.

WITH DEPARTMENT_AVERAGE AS
(
    SELECT
        DEPT_ID,
        AVG(SALARY) AS AVERAGE_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_AVERAGE
ORDER BY AVERAGE_SALARY DESC;


-- 5. CTE with MIN() and MAX()
--
-- Display minimum and maximum salary in each department.

WITH DEPARTMENT_SALARY_RANGE AS
(
    SELECT
        DEPT_ID,
        MIN(SALARY) AS MINIMUM_SALARY,
        MAX(SALARY) AS MAXIMUM_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_SALARY_RANGE
ORDER BY DEPT_ID;


-- 6. CTE with Multiple Aggregate Functions
--
-- Display employee count, total salary, average salary,
-- minimum salary and maximum salary department-wise.

WITH DEPARTMENT_SUMMARY AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES,
        SUM(SALARY) AS TOTAL_SALARY,
        AVG(SALARY) AS AVERAGE_SALARY,
        MIN(SALARY) AS MINIMUM_SALARY,
        MAX(SALARY) AS MAXIMUM_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_SUMMARY
ORDER BY DEPT_ID;


-- 7. CTE with GROUP BY and HAVING
--
-- Display departments having more than 2 employees.

WITH DEPARTMENT_EMPLOYEES AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_EMPLOYEES
WHERE TOTAL_EMPLOYEES > 2;


-- 8. CTE with HAVING Condition
--
-- Display departments whose total salary is greater than 5000.

WITH DEPARTMENT_SALARY AS
(
    SELECT
        DEPT_ID,
        SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_SALARY
WHERE TOTAL_SALARY > 5000;


-- 9. CTE with Average Salary Condition
--
-- Display departments whose average salary is greater than 2000.

WITH DEPARTMENT_AVERAGE AS
(
    SELECT
        DEPT_ID,
        AVG(SALARY) AS AVERAGE_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_AVERAGE
WHERE AVERAGE_SALARY > 2000;


-- 10. CTE with WHERE and GROUP BY
--
-- First filter employees whose salary is greater than 1000.
-- Then calculate the total salary department-wise.

WITH FILTERED_EMPLOYEES AS
(
    SELECT
        EMP_ID,
        SALARY,
        DEPT_ID
    FROM EMP
    WHERE SALARY > 1000
)
SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES,
    SUM(SALARY) AS TOTAL_SALARY
FROM FILTERED_EMPLOYEES
GROUP BY DEPT_ID;


-- 11. CTE with Multiple GROUP BY Columns
--
-- Calculate employee count and total salary
-- for each department and job.

WITH DEPARTMENT_JOB_SUMMARY AS
(
    SELECT
        DEPT_ID,
        JOB_ID,
        COUNT(*) AS TOTAL_EMPLOYEES,
        SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID, JOB_ID
)
SELECT *
FROM DEPARTMENT_JOB_SUMMARY
ORDER BY DEPT_ID, JOB_ID;


-- 12. CTE with Department Names and Aggregation
--
-- Display department names, employee counts
-- and total salary.

WITH DEPARTMENT_SUMMARY AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES,
        SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    S.TOTAL_EMPLOYEES,
    S.TOTAL_SALARY
FROM DEPT D
INNER JOIN DEPARTMENT_SUMMARY S
ON D.DEPT_ID = S.DEPT_ID
ORDER BY D.DEPT_ID;


-- 13. CTE with HAVING and ORDER BY
--
-- Display departments having more than one employee.
-- Sort them by employee count in descending order.

WITH DEPARTMENT_EMPLOYEES AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_EMPLOYEES
WHERE TOTAL_EMPLOYEES > 1
ORDER BY TOTAL_EMPLOYEES DESC;


-- 14. CTE with WHERE vs HAVING
--
-- WHERE filters individual employee records before grouping.
-- HAVING filters groups after GROUP BY.
--
-- Example:
-- First select employees whose salary is greater than 1000.
-- Then display departments having more than one such employee.

WITH FILTERED_EMPLOYEES AS
(
    SELECT
        EMP_ID,
        SALARY,
        DEPT_ID
    FROM EMP
    WHERE SALARY > 1000
)
SELECT
    DEPT_ID,
    COUNT(*) AS TOTAL_EMPLOYEES
FROM FILTERED_EMPLOYEES
GROUP BY DEPT_ID
HAVING COUNT(*) > 1;


-- END OF SECTION 4

-- ============================================================
-- SECTION 5: CTE WITH SUBQUERIES AND ADVANCED QUERIES
-- ============================================================


-- 1. CTE with Scalar Subquery
--
-- Display employees whose salary is greater than
-- the overall average salary.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- 2. CTE with Maximum Salary Subquery
--
-- Display employees earning the highest salary.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE SALARY =
(
    SELECT MAX(SALARY)
    FROM EMP
);


-- 3. CTE with Minimum Salary Subquery
--
-- Display employees earning the lowest salary.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE SALARY =
(
    SELECT MIN(SALARY)
    FROM EMP
);


-- 4. CTE with IN Operator
--
-- Display employees working in departments located
-- in location 1700.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE LOC_ID = 1700
);


-- 5. CTE with EXISTS Operator
--
-- Display departments that have at least one employee.

WITH DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT *
FROM DEPARTMENT_CTE D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- 6. CTE with NOT EXISTS Operator
--
-- Display departments that do not have any employees.

WITH DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT *
FROM DEPARTMENT_CTE D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- 7. CTE with Correlated Subquery
--
-- Display employees earning more than the average salary
-- of their own department.
--
-- E.DEPT_ID refers to the department of the outer employee.
-- E2.DEPT_ID is used to calculate the corresponding average.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE E
WHERE SALARY >
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);


-- 8. CTE with Department-Wise Maximum Salary
--
-- Display the highest-paid employee or employees
-- from each department.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE E
WHERE SALARY =
(
    SELECT MAX(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);


-- 9. CTE with NOT IN Operator
--
-- Display employees who do not belong to departments
-- located in location 1700.
--
-- The subquery returns department IDs from DEPT.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE LOC_ID = 1700
);


-- 10. CTE with Multiple CTEs and Subquery
--
-- First CTE: Calculate department-wise average salary.
-- Second CTE: Select employees.
-- Main query: Display employees earning more than
-- their department's average salary.

WITH
DEPARTMENT_AVERAGE AS
(
    SELECT
        DEPT_ID,
        AVG(SALARY) AS AVERAGE_SALARY
    FROM EMP
    GROUP BY DEPT_ID
),
EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY,
    E.DEPT_ID,
    D.AVERAGE_SALARY
FROM EMPLOYEE_CTE E
INNER JOIN DEPARTMENT_AVERAGE D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY > D.AVERAGE_SALARY
ORDER BY E.DEPT_ID, E.SALARY DESC;


-- 11. CTE with Second-Highest Salary
--
-- Display employees earning the second-highest
-- distinct salary.
--
-- The inner MAX() finds the highest salary.
-- The outer MAX() finds the highest salary below it.

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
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


-- 12. CTE with Department Name and Average Salary
--
-- Display departments whose average salary is
-- greater than the overall average salary.

WITH DEPARTMENT_AVERAGE AS
(
    SELECT
        DEPT_ID,
        AVG(SALARY) AS AVERAGE_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    A.AVERAGE_SALARY
FROM DEPARTMENT_AVERAGE A
INNER JOIN DEPT D
ON A.DEPT_ID = D.DEPT_ID
WHERE A.AVERAGE_SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY A.AVERAGE_SALARY DESC;


-- END OF SECTION 5

-- ============================================================
-- SECTION 6: RECURSIVE CTE
-- ============================================================


-- 1. What is a Recursive CTE?
--
-- A recursive CTE is a CTE that refers to itself.
--
-- It is useful for:
-- 1. Generating number sequences.
-- 2. Displaying employee-manager hierarchies.
-- 3. Working with hierarchical data.
-- 4. Traversing parent-child relationships.
--
-- A recursive CTE uses the WITH RECURSIVE keyword.


-- 2. Basic Recursive CTE Syntax
--
-- WITH RECURSIVE cte_name AS
-- (
--     -- Anchor Member
--     SELECT ...
--
--     UNION ALL
--
--     -- Recursive Member
--     SELECT ...
--     FROM cte_name
-- )
-- SELECT *
-- FROM cte_name;
--
--
-- Anchor Member:
-- The first SELECT statement.
-- It provides the starting record or value.
--
-- Recursive Member:
-- The second SELECT statement.
-- It refers to the CTE itself and generates additional rows.
--
-- UNION ALL:
-- Combines the anchor and recursive results.
--
-- Recursion continues until the recursive member
-- produces no more rows or reaches a configured limit.


-- 3. Generate Numbers from 1 to 10
--
-- Anchor Member starts with 1.
-- Recursive Member adds 1 to the previous number.
-- The WHERE condition stops the sequence at 10.

WITH RECURSIVE NUMBER_CTE AS
(
    SELECT 1 AS NUM

    UNION ALL

    SELECT NUM + 1
    FROM NUMBER_CTE
    WHERE NUM < 10
)
SELECT *
FROM NUMBER_CTE;


-- 4. Generate Numbers from 1 to 20

WITH RECURSIVE NUMBER_CTE AS
(
    SELECT 1 AS NUM

    UNION ALL

    SELECT NUM + 1
    FROM NUMBER_CTE
    WHERE NUM < 20
)
SELECT *
FROM NUMBER_CTE;


-- 5. Generate Even Numbers from 2 to 20

WITH RECURSIVE EVEN_NUMBER_CTE AS
(
    SELECT 2 AS NUM

    UNION ALL

    SELECT NUM + 2
    FROM EVEN_NUMBER_CTE
    WHERE NUM < 20
)
SELECT *
FROM EVEN_NUMBER_CTE;


-- 6. Generate Odd Numbers from 1 to 19

WITH RECURSIVE ODD_NUMBER_CTE AS
(
    SELECT 1 AS NUM

    UNION ALL

    SELECT NUM + 2
    FROM ODD_NUMBER_CTE
    WHERE NUM < 19
)
SELECT *
FROM ODD_NUMBER_CTE;


-- 7. Generate a Multiplication Table of 5

WITH RECURSIVE MULTIPLICATION_CTE AS
(
    SELECT 1 AS NUM

    UNION ALL

    SELECT NUM + 1
    FROM MULTIPLICATION_CTE
    WHERE NUM < 10
)
SELECT
    5 AS NUMBER,
    NUM AS MULTIPLIER,
    5 * NUM AS RESULT
FROM MULTIPLICATION_CTE;


-- 8. Generate Dates
--
-- Display dates from 1 January 2026 to 10 January 2026.

WITH RECURSIVE DATE_CTE AS
(
    SELECT DATE('2026-01-01') AS GENERATED_DATE

    UNION ALL

    SELECT DATE_ADD(GENERATED_DATE, INTERVAL 1 DAY)
    FROM DATE_CTE
    WHERE GENERATED_DATE < '2026-01-10'
)
SELECT *
FROM DATE_CTE;


-- 9. Employee-Manager Hierarchy
--
-- Display the employee hierarchy starting with employees
-- who do not have a manager.
--
-- EMP_ID identifies the employee.
-- MANAGER_ID identifies the employee's manager.
--
-- The recursive member finds employees whose MANAGER_ID
-- matches the EMP_ID from the previous level.

WITH RECURSIVE EMPLOYEE_HIERARCHY AS
(
    -- Anchor Member:
    -- Select employees who do not have a manager.

    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        MANAGER_ID,
        1 AS HIERARCHY_LEVEL
    FROM EMP
    WHERE MANAGER_ID IS NULL

    UNION ALL

    -- Recursive Member:
    -- Find employees reporting to the previous level.

    SELECT
        E.EMP_ID,
        E.F_NAME,
        E.L_NAME,
        E.MANAGER_ID,
        H.HIERARCHY_LEVEL + 1
    FROM EMP E
    INNER JOIN EMPLOYEE_HIERARCHY H
    ON E.MANAGER_ID = H.EMP_ID
)
SELECT *
FROM EMPLOYEE_HIERARCHY
ORDER BY HIERARCHY_LEVEL, EMP_ID;


-- 10. Recursive CTE with a Recursion Limit in the Query
--
-- Generate numbers from 1 to 100.
--
-- The LIMIT controls the number of rows returned
-- by the outer SELECT. The WHERE condition controls
-- the recursive sequence itself.

WITH RECURSIVE NUMBER_CTE AS
(
    SELECT 1 AS NUM

    UNION ALL

    SELECT NUM + 1
    FROM NUMBER_CTE
    WHERE NUM < 100
)
SELECT *
FROM NUMBER_CTE
ORDER BY NUM;


-- END OF SECTION 6

-- ============================================================
-- SECTION 7: CTE VS DERIVED TABLE VS TEMPORARY TABLE VS VIEW
-- ============================================================


-- 1. CTE
--
-- CTE stands for Common Table Expression.
--
-- A CTE is a named result set defined using WITH.
-- It is available only within the statement where it is defined.
--
-- Example:

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE;


-- 2. DERIVED TABLE
--
-- A derived table is a temporary result set created
-- inside the FROM clause using a subquery.
--
-- It must have an alias in MySQL.
--
-- Example:

SELECT *
FROM
(
    SELECT
        EMP_ID,
        F_NAME,
        SALARY
    FROM EMP
    WHERE SALARY > 3000
) AS HIGH_SALARY_EMPLOYEES;


-- 3. TEMPORARY TABLE
--
-- A temporary table is created using CREATE TEMPORARY TABLE.
--
-- It can be used by multiple statements during the current
-- database session.
--
-- It is automatically dropped when the session ends.
--
-- Example:

CREATE TEMPORARY TABLE TEMP_EMPLOYEE AS
SELECT
    EMP_ID,
    F_NAME,
    L_NAME,
    SALARY,
    DEPT_ID
FROM EMP;


-- Display data from the temporary table.

SELECT *
FROM TEMP_EMPLOYEE;


-- Use the temporary table in another query.

SELECT *
FROM TEMP_EMPLOYEE
WHERE SALARY > 3000;


-- Drop the temporary table manually.

DROP TEMPORARY TABLE TEMP_EMPLOYEE;


-- 4. VIEW
--
-- A VIEW is a named database object based on a SELECT query.
--
-- A normal view stores its query definition, not a separate
-- physical copy of the result rows.
--
-- The view can be used in multiple statements.
--
-- Example:

CREATE OR REPLACE VIEW EMPLOYEE_VIEW AS
SELECT
    EMP_ID,
    F_NAME,
    L_NAME,
    SALARY,
    DEPT_ID
FROM EMP;


-- Display data from the view.

SELECT *
FROM EMPLOYEE_VIEW;


-- Use the view with a WHERE condition.

SELECT *
FROM EMPLOYEE_VIEW
WHERE SALARY > 3000;


-- Display the view definition.

SHOW CREATE VIEW EMPLOYEE_VIEW;


-- Drop the view after practising.

DROP VIEW EMPLOYEE_VIEW;


-- 5. CTE VS DERIVED TABLE
--
-- CTE:
-- Defined before the main SELECT using WITH.
-- Has a readable name.
-- Can be referenced more than once in the same statement.
--
-- DERIVED TABLE:
-- Defined inside the FROM clause.
-- Must have an alias.
-- Usually used as an inline subquery.
--
-- CTE Example:

WITH HIGH_SALARY_EMPLOYEES AS
(
    SELECT *
    FROM EMP
    WHERE SALARY > 3000
)
SELECT *
FROM HIGH_SALARY_EMPLOYEES;


-- Derived Table Example:

SELECT *
FROM
(
    SELECT *
    FROM EMP
    WHERE SALARY > 3000
) AS HIGH_SALARY_EMPLOYEES;


-- 6. CTE VS TEMPORARY TABLE
--
-- CTE:
-- Exists only for one SQL statement.
-- Does not need CREATE TABLE.
--
-- TEMPORARY TABLE:
-- Can be reused across multiple statements
-- during the current session.
-- Must be created using CREATE TEMPORARY TABLE.


-- 7. CTE VS VIEW
--
-- CTE:
-- Exists only for one statement.
-- Defined using WITH.
--
-- VIEW:
-- Stored as a named database object.
-- Can be reused in multiple statements.
-- Defined using CREATE VIEW.


-- 8. SUMMARY
--
-- CTE:
-- Temporary named result set for one statement.
--
-- DERIVED TABLE:
-- Subquery used inside FROM.
--
-- TEMPORARY TABLE:
-- Temporary table available during the current session.
--
-- VIEW:
-- Stored database object containing a SELECT definition.
--
-- A CTE, derived table, temporary table and view
-- are not interchangeable in every situation.


-- END OF SECTION 7

-- ============================================================
-- SECTION 8: CTE INTERVIEW QUESTIONS AND PRACTICAL EXAMPLES
-- ============================================================


-- 1. Display Employees Earning More Than Overall Average Salary

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);


-- 2. Display the Highest-Paid Employee in Each Department

WITH DEPARTMENT_MAX_SALARY AS
(
    SELECT
        DEPT_ID,
        MAX(SALARY) AS MAXIMUM_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY,
    E.DEPT_ID
FROM EMP E
INNER JOIN DEPARTMENT_MAX_SALARY D
ON E.DEPT_ID = D.DEPT_ID
AND E.SALARY = D.MAXIMUM_SALARY;


-- 3. Display the Second-Highest Distinct Salary

WITH SALARY_CTE AS
(
    SELECT DISTINCT SALARY
    FROM EMP
    WHERE SALARY IS NOT NULL
)
SELECT MAX(SALARY) AS SECOND_HIGHEST_SALARY
FROM SALARY_CTE
WHERE SALARY <
(
    SELECT MAX(SALARY)
    FROM SALARY_CTE
);


-- 4. Display Employees Earning More Than Their Department Average

WITH DEPARTMENT_AVERAGE AS
(
    SELECT
        DEPT_ID,
        AVG(SALARY) AS AVERAGE_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY,
    E.DEPT_ID,
    D.AVERAGE_SALARY
FROM EMP E
INNER JOIN DEPARTMENT_AVERAGE D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY > D.AVERAGE_SALARY;


-- 5. Display Departments Having More Than Two Employees

WITH DEPARTMENT_COUNT AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_COUNT
WHERE TOTAL_EMPLOYEES > 2;


-- 6. Display Departments Without Employees

WITH DEPARTMENT_CTE AS
(
    SELECT
        DEPT_ID,
        DEPT_NAME
    FROM DEPT
)
SELECT *
FROM DEPARTMENT_CTE D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);


-- 7. Display Employees Along With Their Department Names

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        DEPT_ID
    FROM EMP
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.SALARY,
    D.DEPT_NAME
FROM EMPLOYEE_CTE E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;


-- 8. Display Employees Who Do Not Have a Manager

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        MANAGER_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE MANAGER_ID IS NULL;


-- 9. Display Employees Whose Salary Is Between 2000 and 5000

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE SALARY BETWEEN 2000 AND 5000;


-- 10. Display Department-Wise Salary Statistics

WITH DEPARTMENT_SUMMARY AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES,
        SUM(SALARY) AS TOTAL_SALARY,
        AVG(SALARY) AS AVERAGE_SALARY,
        MIN(SALARY) AS MINIMUM_SALARY,
        MAX(SALARY) AS MAXIMUM_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT *
FROM DEPARTMENT_SUMMARY
ORDER BY DEPT_ID;


-- 11. Display Employees Working in the Same Department as Employee 7839

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        DEPT_ID
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM EMP
    WHERE EMP_ID = 7839
)
AND EMP_ID <> 7839;


-- 12. Display Employee Count and Total Salary for Each Department

WITH DEPARTMENT_SUMMARY AS
(
    SELECT
        DEPT_ID,
        COUNT(*) AS TOTAL_EMPLOYEES,
        SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT
    D.DEPT_ID,
    D.DEPT_NAME,
    S.TOTAL_EMPLOYEES,
    S.TOTAL_SALARY
FROM DEPT D
LEFT JOIN DEPARTMENT_SUMMARY S
ON D.DEPT_ID = S.DEPT_ID
ORDER BY D.DEPT_ID;


-- 13. Display Employees Having the Same Salary

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT
    E1.EMP_ID,
    E1.F_NAME,
    E1.SALARY
FROM EMPLOYEE_CTE E1
INNER JOIN EMPLOYEE_CTE E2
ON E1.SALARY = E2.SALARY
AND E1.EMP_ID < E2.EMP_ID
ORDER BY E1.SALARY;


-- 14. Display the Top Three Highest-Paid Employees

WITH EMPLOYEE_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY
    FROM EMP
)
SELECT *
FROM EMPLOYEE_CTE
ORDER BY SALARY DESC
LIMIT 3;


-- 15. Display Employees With Their Salary Rank

WITH EMPLOYEE_RANK_CTE AS
(
    SELECT
        EMP_ID,
        F_NAME,
        L_NAME,
        SALARY,
        RANK() OVER (ORDER BY SALARY DESC) AS SALARY_RANK
    FROM EMP
)
SELECT *
FROM EMPLOYEE_RANK_CTE
ORDER BY SALARY_RANK, EMP_ID;


-- ============================================================
-- IMPORTANT CTE RULES
-- ============================================================

-- 1. A CTE starts with the WITH keyword.
--
-- 2. A recursive CTE starts with WITH RECURSIVE.
--
-- 3. A CTE exists only for the SQL statement in which it is defined.
--
-- 4. Multiple CTEs are separated by commas.
--
-- 5. A later CTE can refer to an earlier CTE.
--
-- 6. The main SELECT statement follows the CTE definitions.
--
-- 7. A CTE does not permanently create a database table.
--
-- 8. CTEs can be used with JOIN, WHERE, GROUP BY and HAVING.
--
-- 9. CTEs can be combined with subqueries and window functions.
--
-- 10. MySQL 8.4 supports both non-recursive and recursive CTEs.


-- ============================================================
-- COMMON CTE INTERVIEW QUESTIONS
-- ============================================================

-- Q1. What is a CTE?
-- A CTE is a named temporary result set defined using WITH.
--
-- Q2. What is the full form of CTE?
-- Common Table Expression.
--
-- Q3. Which keyword is used to create a CTE?
-- WITH.
--
-- Q4. Which keyword is used for recursive CTE?
-- WITH RECURSIVE.
--
-- Q5. Can we create multiple CTEs in one query?
-- Yes, separate them using commas.
--
-- Q6. Can we use JOIN with a CTE?
-- Yes.
--
-- Q7. Can we use GROUP BY with a CTE?
-- Yes.
--
-- Q8. Can we use a CTE inside another CTE?
-- Yes, a later CTE can reference an earlier CTE.
--
-- Q9. Is a CTE a permanent table?
-- No.
--
-- Q10. How long does a CTE exist?
-- Only for the statement in which it is defined.
--
-- Q11. What is a recursive CTE?
-- A CTE that refers to itself.
--
-- Q12. What is an anchor member?
-- The starting query of a recursive CTE.
--
-- Q13. What is a recursive member?
-- The query that refers to the CTE and generates further rows.
--
-- Q14. What is the difference between CTE and a view?
-- A CTE is statement-scoped; a view is a stored database object.
--
-- Q15. What is the difference between CTE and a derived table?
-- A CTE is defined using WITH; a derived table is a subquery
-- inside the FROM clause.


-- END OF SECTION 8

-- ============================================================
-- SECTION 9: FINAL VERIFICATION
-- ============================================================


-- 1. Verify Total Departments

SELECT
    COUNT(*) AS TOTAL_DEPARTMENTS
FROM DEPT;


-- 2. Verify Total Employees

SELECT
    COUNT(*) AS TOTAL_EMPLOYEES
FROM EMP;


-- 3. Verify Total Grades

SELECT
    COUNT(*) AS TOTAL_GRADES
FROM J_GRADE;


-- 4. Verify All Original Tables

SHOW TABLES;


-- 5. Verify Database Name

SELECT DATABASE();


-- ============================================================
-- ORIGINAL DATA VERIFICATION
-- ============================================================

-- Expected original record counts:
--
-- DEPT     : 9
-- EMP      : 19
-- J_GRADE  : 7
--
-- TOTAL    : 35 RECORDS
--
-- The CTE practice queries should not modify
-- the original DEPT, EMP and J_GRADE records.


-- ============================================================
-- END OF FILE 010: CTE
-- ============================================================
