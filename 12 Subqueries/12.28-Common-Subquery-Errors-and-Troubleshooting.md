# 12.28 Common Subquery Errors and Troubleshooting in MySQL

## 1. Introduction

Subqueries are useful for retrieving data based on the result of another SQL query. However, mistakes in subquery syntax, returned values, comparison operators, table references and query logic can cause errors or unexpected results.

Understanding these errors is important because a query may:

- Display an error message.
- Return more rows than expected.
- Return no rows even when matching records exist.
- Produce duplicate records.
- Return incorrect results because of NULL values.
- Execute slowly.
- Fail when used inside UPDATE or DELETE statements.

This document explains common MySQL subquery errors, why they occur, how to identify them and how to correct them.

All practical examples use the established `EMP`, `DEPT` and `J_GRADE` tables and their original records.

## 2. Error: Subquery Returns More Than 1 Row

<badge color="danger">Error 1242</badge>

**Error message:**

```text
ERROR 1242 (21000): Subquery returns more than 1 row
```

### Why Does This Error Occur?

This error occurs when a subquery returns multiple rows but the outer query uses an operator that expects only one value.

For example, the `=` operator expects a single value on its right side.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM DEPT
);
```

### Step 1: Execute the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT;
```

The inner query returns multiple department IDs:

| DEPT_ID |
|---:|
| 20 |
| 21 |
| 22 |
| 23 |
| 24 |
| 25 |
| 110 |
| 190 |
| 26 |

### Step 2: Understand the Problem

The outer query uses:

```sql
WHERE DEPT_ID = (multiple values)
```

The equality operator cannot compare one value against a multi-row result in this form.

Therefore, MySQL raises error 1242.

### Correct Query

Use `IN` when the inner query returns multiple values.

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
)
ORDER BY EMP_ID;
```

### Output

All 19 EMP records are returned because every employee's department ID exists in DEPT.

### Important Rule

| Subquery result | Suitable operator |
|---|---|
| One scalar value | =, >, <, >=, <=, <> |
| Multiple values | IN, NOT IN |
| At least one matching row | EXISTS |
| Comparison against any returned value | ANY or SOME |
| Comparison against every returned value | ALL |

**Remember:** The correct operator depends on the number and meaning of the values returned by the subquery.

## 3. Error: Subquery Returns More Than 1 Column

<badge color="danger">Error 1241</badge>

**Error message:**

```text
ERROR 1241 (21000): Operand should contain 1 column(s)
```

### Why Does This Error Occur?

This error occurs when a subquery returns more columns than the outer comparison expects.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID,
           DEPT_NAME
    FROM DEPT
);
```

The outer query compares one column, `DEPT_ID`, with a subquery returning two columns.

This is not valid for a scalar comparison.

### Correct Query 1: Return Only One Column

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
)
ORDER BY EMP_ID;
```

### Correct Query 2: Use a Multiple-Column Comparison

If the requirement is to compare two columns together, use a row comparison with a matching number of columns.

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID,
       JOB_ID
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
(
    SELECT DEPT_ID,
           JOB_ID
    FROM EMP
    WHERE SALARY > 50000
)
ORDER BY EMP_ID;
```

The inner query returns pairs of values, and the outer query compares pairs of values.

### Important Rule

For a scalar comparison, the subquery must return one column.

For a row comparison, the number of columns on both sides must match.

## 4. Error: Operand Should Contain 1 Column(s) in a Scalar Subquery

The same error 1241 can occur when a developer mistakenly places a multi-column SELECT inside an expression that expects one value.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME,
       (SELECT DEPT_ID, DEPT_NAME
        FROM DEPT
        WHERE DEPT_ID = EMP.DEPT_ID) AS DEPARTMENT
FROM EMP;
```

The SELECT list expects a single expression for the `DEPARTMENT` column, but the subquery returns two columns.

### Correct Query Using a JOIN

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       D.DEPT_ID,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

### Correct Query Using a Single-Column Scalar Subquery

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       (
           SELECT D.DEPT_NAME
           FROM DEPT D
           WHERE D.DEPT_ID = E.DEPT_ID
       ) AS DEPT_NAME
FROM EMP E
ORDER BY E.EMP_ID;
```

Both approaches retrieve department names, but the JOIN is generally clearer when multiple department columns are required.

## 5. Error: Subquery Returns No Rows

A scalar subquery that returns no rows does not necessarily produce an error.

In a scalar context, MySQL treats a subquery returning no rows as `NULL`.

### Example

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT SALARY
    FROM EMP
    WHERE EMP_ID = 100
);
```

There is no employee with EMP_ID 100.

Therefore, the inner query returns no rows.

The scalar subquery result becomes NULL.

The outer condition effectively becomes:

```sql
WHERE SALARY = NULL
```

This comparison does not evaluate to TRUE for any row.

### Output

Empty result set.

### How to Troubleshoot

First execute the inner query separately:

```sql
SELECT SALARY
FROM EMP
WHERE EMP_ID = 100;
```

Then verify whether the requested record exists.

### Important Rule

A scalar subquery returning no rows produces NULL. It does not automatically mean that the SQL statement is invalid.

## 6. Error: Using NOT IN with NULL Values

This is one of the most important subquery mistakes.

`NOT IN` can produce unexpected results when its subquery returns NULL.

### Example 1: Check for NULL in the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE MANAGER_ID IS NULL;
```

Output:

| DEPT_ID |
|---:|
| 190 |

### Example 2: Understand NOT IN

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT MANAGER_ID
    FROM DEPT
);
```

The inner query returns manager IDs, including NULL.

Conceptually, the outer comparison must evaluate whether a department ID differs from every returned manager ID.

When NULL is involved, the result of the comparison can become UNKNOWN rather than TRUE.

As a result, this query does not reliably return the expected records.

### Correct Query: Exclude NULL Values

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT MANAGER_ID
    FROM DEPT
    WHERE MANAGER_ID IS NOT NULL
)
ORDER BY DEPT_ID;
```

### Alternative: Use NOT EXISTS

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM DEPT X
    WHERE X.MANAGER_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

### Important Rule

When using `NOT IN`, check whether the inner query can return NULL.

If NULL values are possible, filter them out or consider using `NOT EXISTS`.

## 7. Error: Incorrect Use of = with a Multi-Row Subquery

This is a common logical mistake.

A developer may know that a subquery returns multiple rows but still use `=` instead of `IN`.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
);
```

The inner query returns several department IDs.

The equality operator expects one scalar result.

This can raise error 1242.

### Correct Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
)
ORDER BY EMP_ID;
```

### Explanation

- The inner query identifies the department IDs present in EMP.
- The inner query can return multiple rows.
- IN checks whether the outer employee's department ID belongs to the returned set.

## 8. Error: Incorrect Use of Aggregate Functions in a Subquery

Aggregate functions return calculated results. Mistakes in grouping or comparison can cause errors or incorrect results.

### Incorrect Query

```sql
SELECT DEPT_ID,
       AVG(SALARY)
FROM EMP
WHERE AVG(SALARY) > 30000
GROUP BY DEPT_ID;
```

### Why Is It Incorrect?

The WHERE clause filters individual rows before grouping and aggregation.

An aggregate condition such as `AVG(SALARY) > 30000` belongs in HAVING.

### Correct Query 1: Use HAVING

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

### Correct Query 2: Use a Subquery

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY DEPT_ID;
```

### Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Important Rule

- WHERE filters individual rows before grouping.
- HAVING filters groups after aggregation.
- A scalar aggregate subquery can be used to compare grouped results with another calculated value.

## 9. Error: Unknown Column in a Subquery

<badge color="danger">Error 1054</badge>

**Error message:**

```text
ERROR 1054 (42S22): Unknown column 'column_name' in 'where clause'
```

### Why Does This Error Occur?

This error occurs when a query references a column that does not exist in the table or is referenced using an incorrect table alias.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP E
WHERE DEPARTMENT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
);
```

There is no `DEPARTMENT_ID` column in EMP.

The correct column is `DEPT_ID`.

### Correct Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP E
WHERE E.DEPT_ID IN
(
    SELECT D.DEPT_ID
    FROM DEPT D
)
ORDER BY EMP_ID;
```

### Troubleshooting Steps

1. Verify the table name.
2. Verify the column name.
3. Check whether the correct table alias is used.
4. Check whether the column belongs to the outer query or inner query.
5. Use DESCRIBE to inspect the table structure.

Example:

```sql
DESC EMP;
```

```sql
DESC DEPT;
```

## 10. Error: Ambiguous Column Reference

<badge color="danger">Error 1052</badge>

**Error message:**

```text
ERROR 1052 (23000): Column 'DEPT_ID' in field list is ambiguous
```

### Why Does This Error Occur?

An ambiguous column error occurs when two or more tables contain a column with the same name and the query does not specify which table's column should be used.

EMP and DEPT both contain `DEPT_ID`.

### Incorrect Query

```sql
SELECT DEPT_ID,
       F_NAME,
       DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID;
```

MySQL cannot determine whether the unqualified DEPT_ID in the SELECT list refers to EMP or DEPT.

### Correct Query

```sql
SELECT E.DEPT_ID,
       E.F_NAME,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

### Important Rule

When multiple tables contain columns with the same name, qualify those columns using their table names or aliases.

This rule is particularly important in correlated subqueries and nested queries.

## 11. Error: Incorrect Correlation Between Inner and Outer Queries

A correlated subquery refers to a column from the outer query.

If the wrong alias or column is used, the query may return incorrect results.

### Requirement

Display employees whose salary is greater than the average salary of their own department.

### Incorrect Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(E.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
);
```

### Why Is It Incorrect?

The inner query uses `AVG(E.SALARY)`, which refers to the outer query's employee salary.

The intention is to calculate the average salary of employees in the matching department, so the aggregate must use the inner table alias `X`.

### Correct Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

### Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Understanding the Aliases

- `E` represents the current outer employee row.
- `X` represents the rows examined by the inner query.
- `X.DEPT_ID = E.DEPT_ID` connects the inner query to the current outer employee's department.
- `AVG(X.SALARY)` calculates the average salary of that department.

## 12. Error: Incorrect Use of GROUP BY in a Subquery

A grouped subquery can return multiple rows.

Using a scalar operator with that result may cause error 1242.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT MAX(SALARY)
    FROM EMP
    GROUP BY DEPT_ID
);
```

### Why Is It Incorrect?

The inner query calculates one maximum salary for each department.

Therefore, it returns multiple rows.

The outer query uses `=`, which expects one value.

### Correct Query 1: Use IN

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID,
       SALARY
FROM EMP
WHERE SALARY IN
(
    SELECT MAX(SALARY)
    FROM EMP
    GROUP BY DEPT_ID
)
ORDER BY EMP_ID;
```

This finds employees whose salaries match a department's maximum salary.

### Correct Query 2: Use a Correlated Subquery

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY =
(
    SELECT MAX(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

### Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 7 | Shashi | 22 | 85000 |
| 14 | Mamatha | 23 | 46000 |
| 3 | DEEP | 24 | 55000 |
| 5 | John | 25 | 18000 |
| 10 | Adam | 110 | 53000 |

## 13. Error: Incorrect Use of ANY and ALL

ANY and ALL compare a value with the values returned by a subquery.

Using the wrong operator can produce results different from the requirement.

### Example 1: > ANY

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ANY
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 23
)
ORDER BY EMP_ID;
```

The department 23 salaries are:

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

`> ANY` means the salary must be greater than at least one value in the returned set.

Because the smallest value is 12000, the condition is equivalent to:

```sql
SALARY > 12000
```

### Example 2: > ALL

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ALL
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 23
)
ORDER BY EMP_ID;
```

`> ALL` means the salary must be greater than every value returned by the subquery.

The highest salary in department 23 is 46000.

Therefore, the condition is equivalent to:

```sql
SALARY > 46000
```

### Important Difference

| Operator | Meaning |
|---|---|
| > ANY | Greater than at least one returned value |
| > ALL | Greater than every returned value |
| < ANY | Less than at least one returned value |
| < ALL | Less than every returned value |
| = ANY | Equivalent to IN for ordinary equality comparisons |
| <> ALL | Equivalent to NOT IN, subject to NULL behavior |

**Remember:** Always inspect the values returned by the inner query before deciding whether ANY or ALL is appropriate.

## 14. Error: Using ORDER BY and LIMIT Incorrectly in a Subquery

MySQL supports ORDER BY and LIMIT in many subquery contexts, but some combinations have restrictions.

One important restriction concerns LIMIT with IN, ALL, ANY and SOME subqueries.

### Example of Restricted Syntax

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY IN
(
    SELECT SALARY
    FROM EMP
    ORDER BY SALARY DESC
    LIMIT 5
);
```

MySQL does not support LIMIT directly in a subquery used with IN, ALL, ANY or SOME in this form.

### Alternative: Use a Derived Table

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY IN
(
    SELECT TOP_SALARIES.SALARY
    FROM
    (
        SELECT SALARY
        FROM EMP
        ORDER BY SALARY DESC
        LIMIT 5
    ) AS TOP_SALARIES
)
ORDER BY EMP_ID;
```

### Explanation

1. The innermost query selects the five highest salary values.
2. The derived table gives that result the alias TOP_SALARIES.
3. The outer subquery retrieves the salary values from the derived table.
4. IN compares employee salaries with those values.

### Important Rule

Understand the exact context in which LIMIT is used. A derived table can be used to work around the specific restriction described above.

## 15. Error: Table Specified Twice in UPDATE or DELETE Subquery

<badge color="danger">Error 1093</badge>

**Common error message:**

```text
ERROR 1093 (HY000): You can't specify target table for update in FROM clause
```

### Why Does This Error Occur?

MySQL restricts certain statements that attempt to modify a table while directly selecting from the same target table in a subquery.

For example, an UPDATE statement may try to update EMP while a subquery directly reads EMP.

### Example of a Problematic Query

```sql
UPDATE EMP
SET SALARY =
(
    SELECT MAX(SALARY)
    FROM EMP
    WHERE DEPT_ID = 23
)
WHERE EMP_ID = 9;
```

The target table is EMP, and the subquery directly reads EMP.

This form can produce error 1093.

### Alternative Using a Derived Table

```sql
UPDATE EMP
SET SALARY =
(
    SELECT SALARY_VALUE
    FROM
    (
        SELECT MAX(SALARY) AS SALARY_VALUE
        FROM EMP
        WHERE DEPT_ID = 23
    ) AS TEMP_SALARY
)
WHERE EMP_ID = 9;
```

The inner SELECT is wrapped in a derived table.

**Important:** This is a destructive UPDATE example. Do not execute it on the original practice data unless you intentionally want to change the record. Use a transaction or a disposable copy when testing modifications.

### Important Points

- Error 1093 is related to certain same-table modification and subquery patterns.
- Derived-table workarounds can be used in supported cases.
- MySQL optimizer behavior and derived-table merging can matter.
- A derived table should not be assumed to solve every possible 1093 case.
- Verify the statement with the exact MySQL version and query structure.

## 16. Error: Subquery Used in an Unsupported Context

A subquery cannot be placed anywhere without considering the syntax supported by MySQL.

For example, a subquery used as a scalar expression must return a single column.

A subquery used in FROM must have a table alias.

### Incorrect Query

```sql
SELECT *
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY)
    FROM EMP
    GROUP BY DEPT_ID
);
```

### Why Is It Incorrect?

The derived table in the FROM clause has no alias.

MySQL requires a derived table to have an alias.

### Correct Query

```sql
SELECT *
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPARTMENT_AVERAGES;
```

### Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Important Rule

A subquery used as a derived table in the FROM clause must have a table alias.

## 17. Error: Incorrect Parentheses in Nested Subqueries

Nested subqueries require correctly placed parentheses.

Missing or extra parentheses can cause syntax errors or change the meaning of the query.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping';
```

The closing parenthesis is missing.

### Correct Query

```sql
SELECT EMP_ID,
       F_NAME
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Shipping'
)
ORDER BY EMP_ID;
```

### Troubleshooting Steps

1. Identify where the inner query starts.
2. Check that every opening parenthesis has a matching closing parenthesis.
3. Check the position of semicolons.
4. Execute the inner query separately.
5. Add the outer query after confirming the inner result.

## 18. Error: Using an Incorrect Column Data Type or Comparison

A subquery may return a value that is not suitable for the outer comparison.

For example, comparing unrelated data types can cause implicit conversion or unexpected results.

### Example

`EMP.DEPT_ID` is a department identifier, while `DEPT.DEPT_NAME` contains department names.

Comparing them does not represent the intended relationship.

### Incorrect Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_NAME
    FROM DEPT
);
```

### Correct Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
)
ORDER BY EMP_ID;
```

### Important Rule

Compare columns representing the same type of information.

For the employee-department relationship, use:

```sql
EMP.DEPT_ID = DEPT.DEPT_ID
```

Do not compare department IDs with department names.

## 19. Error: Incorrect Logic When Using EXISTS

EXISTS checks whether the subquery returns at least one row.

It does not compare the value selected by the subquery with the outer query.

### Incorrect Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT E.DEPT_ID
    FROM EMP E
);
```

### Why Is It Incorrect?

The inner query is not correlated with the outer department.

Because EMP contains records, the EXISTS condition is TRUE for every row in DEPT.

The query therefore returns every department.

### Correct Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

### Explanation

The condition:

```sql
E.DEPT_ID = D.DEPT_ID
```

connects the inner query to the current department.

EXISTS becomes TRUE only when at least one employee belongs to that department.

### Important Rule

When using EXISTS to check a relationship between tables, verify that the inner query contains the correct correlation condition.

## 20. Error: Incorrect Use of NULL Comparisons

NULL represents an unknown or missing value.

It should not be compared using ordinary equality or inequality operators.

### Incorrect Query

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE MANAGER_ID = NULL;
```

This does not correctly identify NULL values.

### Correct Query

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE MANAGER_ID IS NULL;
```

Output:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 190 | Contracting |

### Example Inside a Subquery

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE MANAGER_ID IS NULL
);
```

Output:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 190 | Contracting |

### Important Rule

Use:

- `IS NULL` to identify NULL values.
- `IS NOT NULL` to identify non-NULL values.

Do not use `= NULL` or `<> NULL`.

## 21. Error: Unexpected Duplicate Rows

A query can return duplicate rows when its structure produces multiple matches.

This commonly occurs with JOINs, but subquery logic can also be affected when the outer query or selected data contains duplicates.

### Example Using JOIN

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
ORDER BY D.DEPT_ID;
```

A department appears once for each matching employee.

For example, department 22 appears six times because six employees belong to it.

### Correct Query When Only Unique Departments Are Required

```sql
SELECT DISTINCT D.DEPT_ID,
                D.DEPT_NAME
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
ORDER BY D.DEPT_ID;
```

### Alternative Using EXISTS

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

### Important Rule

Do not use DISTINCT automatically to hide duplicate rows.

First understand why duplicates are produced and whether the requirement needs one row per department or one row per employee.

## 22. Error: Slow Correlated Subquery

A correlated subquery refers to the outer query.

Depending on the query structure and execution plan, it may require repeated work for outer rows.

### Example

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY >
(
    SELECT AVG(X.SALARY)
    FROM EMP X
    WHERE X.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

This query compares every employee's salary with the average salary of that employee's department.

### Alternative Using a CTE and JOIN

```sql
WITH DEPARTMENT_AVERAGES AS
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY,
       D.AVG_SALARY
FROM EMP E
INNER JOIN DEPARTMENT_AVERAGES D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY > D.AVG_SALARY
ORDER BY E.EMP_ID;
```

Both queries solve the same requirement.

The CTE version calculates department averages as a grouped result and joins that result with EMP.

### Important Observation

Do not assume that rewriting a correlated subquery as a JOIN or CTE always improves performance.

Use EXPLAIN and compare the execution plans.

## 23. Error: Incorrect Assumption About Subquery Execution Order

A common beginner misunderstanding is that every inner query must always execute completely before the outer query.

This is not a reliable description of how MySQL executes every subquery.

### Logical Understanding

For learning purposes, it is useful to understand a simple non-correlated subquery in two steps:

1. Understand the result produced by the inner query.
2. Understand how the outer query uses that result.

### Actual Execution

MySQL's optimizer may transform subqueries into other execution strategies.

For example, depending on the query, it may use:

- Semijoin transformations.
- Materialization.
- EXISTS strategies.
- Other optimizer transformations.

A correlated subquery also does not necessarily mean that MySQL must execute the inner query independently from scratch for every outer row.

### Important Rule

Use the inner-query-first method to understand query logic, but use EXPLAIN to investigate the actual execution plan.

## 24. How to Troubleshoot a Subquery Step by Step

Whenever a subquery produces an error or unexpected result, follow this systematic approach.

### Step 1: Identify the Error Message

Read the complete MySQL error message.

Examples:

| Error code | Meaning |
|---:|---|
| 1052 | Ambiguous column |
| 1054 | Unknown column |
| 1093 | Target table restriction in certain UPDATE/DELETE subqueries |
| 1241 | Operand should contain one column |
| 1242 | Subquery returns more than one row |

### Step 2: Execute the Inner Query Separately

Take the inner SELECT and execute it independently.

Example:

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Shipping';
```

Check:

- How many rows are returned?
- How many columns are returned?
- Are there NULL values?
- Are the returned values correct?

### Step 3: Verify the Comparison Operator

Check whether the outer query uses the correct operator.

Examples:

- One value: `=`
- Multiple values: `IN`
- Existence: `EXISTS`
- Any matching comparison: `ANY`
- Every returned value: `ALL`

### Step 4: Verify Column Names

Use:

```sql
DESC EMP;
```

```sql
DESC DEPT;
```

Confirm that every referenced column exists.

### Step 5: Verify Table Aliases

For correlated subqueries, carefully identify:

- The outer query alias.
- The inner query alias.
- The correlation condition.
- The correct column used in aggregate functions.

### Step 6: Check NULL Values

Pay particular attention to:

- NOT IN
- Equality comparisons
- Inequality comparisons
- Aggregate results
- Nullable columns

### Step 7: Check Parentheses and Aliases

Verify that:

- Every opening parenthesis has a closing parenthesis.
- Derived tables have aliases.
- CTE names are spelled correctly.
- Column aliases are referenced correctly.

### Step 8: Check Aggregate Logic

Verify:

- Whether the aggregate belongs in WHERE or HAVING.
- Whether GROUP BY contains the correct grouping columns.
- Whether the subquery returns one result or multiple results.

### Step 9: Check the Execution Plan

Use EXPLAIN when the query runs slowly or when you need to understand its execution strategy.

Example:

```sql
EXPLAIN
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
);
```

### Step 10: Test the Final Query

After correcting the issue:

1. Execute the complete query.
2. Verify the returned rows.
3. Compare the result with the original requirement.
4. Check whether duplicates or NULL values affect the result.

## 25. Quick Error Reference

| Error or problem | Common cause | Solution |
|---|---|---|
| 1242 | Scalar comparison receives multiple rows | Use IN, ANY, ALL or a suitable query structure |
| 1241 | Scalar expression receives multiple columns | Return one column or use a valid row comparison |
| 1054 | Unknown column | Verify column names and aliases |
| 1052 | Ambiguous column | Qualify columns with table aliases |
| 1093 | Certain same-table UPDATE/DELETE subqueries | Use a supported derived-table or alternative query structure |
| Empty result | Inner query returns no rows or condition is not TRUE | Execute inner query and inspect its result |
| NOT IN returns unexpected result | Inner query contains NULL | Filter NULL or use NOT EXISTS |
| Incorrect aggregate result | Wrong grouping or filtering stage | Verify GROUP BY and HAVING |
| Duplicate rows | Multiple matching records | Understand the relationship; use DISTINCT or EXISTS if appropriate |
| Slow query | Inefficient query plan or expensive operations | Inspect EXPLAIN and evaluate alternatives |
| Syntax error | Incorrect parentheses, aliases or clause placement | Check query structure |

## 26. Practice Questions

Use only EMP, DEPT and J_GRADE with the established records.

### Basic Level

1. What happens when a scalar subquery returns multiple rows?
2. What is MySQL error 1242?
3. What is MySQL error 1241?
4. Why must a scalar subquery return one column?
5. What happens when a scalar subquery returns no rows?
6. Why can NOT IN behave unexpectedly when NULL is present?
7. What is the difference between IS NULL and = NULL?
8. What causes an unknown-column error?
9. What causes an ambiguous-column error?
10. Why does a derived table need an alias?

### Intermediate Level

11. Write a query to find employees belonging to departments returned by a multi-row subquery.
12. Correct a scalar subquery that returns multiple columns.
13. Write a query to find employees earning more than their department average.
14. Explain why the correlation condition is important.
15. Find departments without employees using NOT EXISTS.
16. Explain why a NOT IN query can return an unexpected result.
17. Correct a query that uses an aggregate function incorrectly in WHERE.
18. Find employees whose salaries match the maximum salary of any department.
19. Explain how GROUP BY can cause a subquery to return multiple rows.
20. Explain how a derived table can be used to address certain error 1093 cases.

### Advanced Level

21. What is the difference between error 1241 and error 1242?
22. Explain three-valued logic in SQL.
23. Why does NULL affect NOT IN?
24. How does EXISTS differ from IN?
25. How can an incorrect alias change a correlated subquery's result?
26. What is the difference between logical query processing and the optimizer's execution plan?
27. What is subquery materialization?
28. What is a semijoin transformation?
29. How can EXPLAIN help troubleshoot slow subqueries?
30. When should a correlated subquery be evaluated against a JOIN or CTE alternative?

## 27. Summary

Common subquery errors can be avoided by understanding the structure and result of every query.

Remember these important points:

- Use `=` when a scalar subquery returns one value.
- Use `IN` when comparing against a set of values.
- Ensure the number of returned columns matches the comparison context.
- Check NULL values before using NOT IN.
- Use IS NULL and IS NOT NULL for NULL comparisons.
- Qualify columns when multiple tables contain the same column name.
- Use the correct aliases in correlated subqueries.
- Use HAVING for aggregate conditions on groups.
- Give derived tables an alias.
- Understand MySQL restrictions for UPDATE and DELETE subqueries.
- Use EXPLAIN to investigate performance instead of assuming a particular query form is faster.

**Main concept:** When troubleshooting a subquery, first execute the inner query independently. Verify its rows, columns, NULL values and data types. Then check how the outer query uses that result. This simple method helps identify most subquery mistakes.
