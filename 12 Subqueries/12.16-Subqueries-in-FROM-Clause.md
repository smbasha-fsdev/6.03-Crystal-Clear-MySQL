# 12.16 Subqueries in the FROM Clause

## 1. Introduction

A subquery can be written inside the `FROM` clause of an SQL statement.

When a subquery is used in the FROM clause, its result behaves like a temporary table for the outer query.

This temporary result is called a **derived table**.

In simple words:

1. The inner query executes and produces a result set.
2. That result set is treated as a table.
3. The outer query retrieves, filters, sorts or further processes the derived table.

A derived table is not a permanently stored table. It exists only while the statement is executing.

### Basic Example

```sql
SELECT *
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_DETAILS;
```

Here:

- The inner query calculates the employee count for each department.
- Its result is treated as a temporary table named `DEPT_DETAILS`.
- The outer query retrieves all rows from that derived table.

## 2. Basic Syntax

```sql
SELECT column1,
       column2
FROM
(
    SELECT column1,
           column2
    FROM table_name
    WHERE condition
) AS derived_table_alias;
```

### Important Rules

1. The subquery must be enclosed in parentheses.
2. In MySQL, a derived table must have a table alias.
3. The outer query can access the columns produced by the inner query.
4. The inner query's output columns should have unique names when they are referenced as columns of the derived table.
5. The derived table exists only for the current SQL statement.

### Why Is an Alias Required?

The alias gives a name to the result of the inner query.

For example:

```sql
FROM
(
    SELECT DEPT_ID, COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_DETAILS
```

Here, `DEPT_DETAILS` is the alias of the derived table.

Without an alias, MySQL raises an error because the derived table has no table name.

## 3. Display All Department-Wise Employee Counts

### Requirement

Calculate the number of employees in each department and display the result using a derived table.

### Query

```sql
SELECT *
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_DETAILS
ORDER BY DEPT_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

The inner query groups employees by department and counts the employees in each group.

### Inner Query Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

### Step 2: Treat the Inner Result as a Table

The inner query result behaves like this temporary table:

`DEPT_DETAILS`

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

### Step 3: Understand the Outer Query

```sql
SELECT *
FROM DEPT_DETAILS;
```

The outer query retrieves the rows produced by the inner query.

### Final Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

**Important:** The derived table contains only departments that have employees because the inner query starts from EMP.

## 4. Display Department-Wise Total Salary

### Requirement

Calculate the total salary for each department and display the result through a derived table.

### Query

```sql
SELECT DEPT_ID,
       TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_SALARY
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

The inner query calculates the sum of salaries in each department.

### Inner Query Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

## 5. Display Departments Whose Average Salary Is Greater Than the Overall Average Salary

### Requirement

First calculate the average salary for each department. Then display only those departments whose average salary is greater than the overall average salary.

### Query

```sql
SELECT DEPT_ID,
       AVG_SALARY
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_AVERAGES
WHERE AVG_SALARY >
      (SELECT AVG(SALARY)
       FROM EMP)
ORDER BY DEPT_ID;
```

### Step 1: Understand the Derived Table Subquery

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Inner result:

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Step 2: Understand the Scalar Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 3: Understand the Outer Condition

```sql
WHERE AVG_SALARY > 35552.6316
```

Compare each department's average salary:

| DEPT_ID | AVG_SALARY | Condition | Result |
|---:|---:|---|---|
| 21 | 34000 | 34000 > 35552.6316 | FALSE |
| 22 | 45500 | 45500 > 35552.6316 | TRUE |
| 23 | 25625 | 25625 > 35552.6316 | FALSE |
| 24 | 40000 | 40000 > 35552.6316 | TRUE |
| 25 | 18000 | 18000 > 35552.6316 | FALSE |
| 110 | 32000 | 32000 > 35552.6316 | FALSE |

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

**Important:** This statement contains two subqueries:

- A derived-table subquery in the FROM clause.
- A scalar subquery in the WHERE clause.

## 6. Display Departments Whose Total Salary Is Greater Than 100000

### Requirement

Calculate the total salary for each department and display departments whose total salary is greater than 100000.

### Query

```sql
SELECT DEPT_ID,
       TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_TOTALS
WHERE TOTAL_SALARY > 100000
ORDER BY DEPT_ID;
```

### Inner Query Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

### Outer Query Condition

```sql
WHERE TOTAL_SALARY > 100000
```

The outer query filters the derived table.

Qualifying departments:

- Department 22: 273000
- Department 23: 102500
- Department 24: 120000
- Department 110: 128000

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

## 7. Display Employees Earning More Than Their Department's Average Salary Using a Derived Table

### Requirement

Calculate the average salary of each department and display employees whose salary is greater than their department's average.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY,
       D.AVG_SALARY
FROM EMP E
INNER JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY > D.AVG_SALARY
ORDER BY E.EMP_ID;
```

### Step 1: Understand the Derived Table

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

The result is assigned the alias `D`.

### Step 2: Understand the JOIN

```sql
FROM EMP E
INNER JOIN DEPT_AVERAGES D
ON E.DEPT_ID = D.DEPT_ID
```

The employee records are matched with their department's average salary.

### Step 3: Understand the WHERE Condition

```sql
WHERE E.SALARY > D.AVG_SALARY
```

Only employees earning more than their own department's average salary are retained.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY | AVG_SALARY |
|---:|---|---:|---:|---:|
| 3 | DEEP | 24 | 55000 | 40000 |
| 7 | Shashi | 22 | 85000 | 45500 |
| 10 | Adam | 110 | 53000 | 32000 |
| 11 | Meghana | 24 | 53000 | 40000 |
| 14 | Mamatha | 23 | 46000 | 25625 |

### Important Observation

The derived table calculates department averages once as a grouped result. The outer query joins that result to employee records and compares salaries.

## 8. Display the Highest Salary in Each Department Using a Derived Table

### Requirement

Calculate the maximum salary for each department and display the result.

### Query

```sql
SELECT DEPT_ID,
       MAX_SALARY
FROM
(
    SELECT DEPT_ID,
           MAX(SALARY) AS MAX_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_MAX_SALARY
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAX_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

### Inner Query Output

| DEPT_ID | MAX_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 25 | 18000 |
| 110 | 53000 |

### Final Output

The outer query retrieves the same department-wise maximum values from the derived table.

## 9. Display the Lowest Salary in Each Department Using a Derived Table

### Requirement

Calculate the minimum salary for each department.

### Query

```sql
SELECT DEPT_ID,
       MIN_SALARY
FROM
(
    SELECT DEPT_ID,
           MIN(SALARY) AS MIN_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_MIN_SALARY
ORDER BY DEPT_ID;
```

### Inner Query Output

| DEPT_ID | MIN_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

### Final Output

The outer query displays the department-wise minimum salary values produced by the inner query.

## 10. Use Multiple Aggregate Functions in a Derived Table

A derived table can contain multiple aggregate expressions.

### Requirement

Display department-wise employee count, total salary, average salary, minimum salary and maximum salary.

### Query

```sql
SELECT DEPT_ID,
       EMP_COUNT,
       TOTAL_SALARY,
       AVG_SALARY,
       MIN_SALARY,
       MAX_SALARY
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT,
           SUM(SALARY) AS TOTAL_SALARY,
           AVG(SALARY) AS AVG_SALARY,
           MIN(SALARY) AS MIN_SALARY,
           MAX(SALARY) AS MAX_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_SUMMARY
ORDER BY DEPT_ID;
```

### Inner Query Output

| DEPT_ID | EMP_COUNT | TOTAL_SALARY | AVG_SALARY | MIN_SALARY | MAX_SALARY |
|---:|---:|---:|---:|---:|---:|
| 21 | 1 | 34000 | 34000 | 34000 | 34000 |
| 22 | 6 | 273000 | 45500 | 28500 | 85000 |
| 23 | 4 | 102500 | 25625 | 12000 | 46000 |
| 24 | 3 | 120000 | 40000 | 12000 | 55000 |
| 25 | 1 | 18000 | 18000 | 18000 | 18000 |
| 110 | 4 | 128000 | 32000 | 9500 | 53000 |

### Explanation

The inner query calculates five aggregate values for every department.

The outer query selects those calculated columns from the derived table.

This is useful when multiple calculations must be performed on a grouped result.

## 11. Use ORDER BY with a Derived Table

### Requirement

Display department-wise total salary in descending order.

### Query

```sql
SELECT DEPT_ID,
       TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_TOTALS
ORDER BY TOTAL_SALARY DESC;
```

### Inner Query Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

### Outer Query

```sql
ORDER BY TOTAL_SALARY DESC;
```

The outer query sorts the derived table by total salary from highest to lowest.

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 110 | 128000 |
| 24 | 120000 |
| 23 | 102500 |
| 21 | 34000 |
| 25 | 18000 |

### Important

The outer ORDER BY controls the final result order.

Do not depend on an inner query's ordering to guarantee the final output order.

## 12. Use LIMIT with a Derived Table

### Requirement

Display the two departments having the highest total salary.

### Query

```sql
SELECT DEPT_ID,
       TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS DEPT_TOTALS
ORDER BY TOTAL_SALARY DESC
LIMIT 2;
```

### Step 1: Inner Query

The inner query calculates total salary for each department.

### Step 2: Outer Query

```sql
ORDER BY TOTAL_SALARY DESC
LIMIT 2;
```

The outer query sorts the department totals and returns the first two rows.

### Final Output

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 110 | 128000 |

## 13. Use a Derived Table with a JOIN

A derived table can be joined with another table.

### Requirement

Display department names and their employee counts, including departments without employees.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COALESCE(E.EMP_COUNT, 0) AS EMP_COUNT
FROM DEPT D
LEFT JOIN
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS E
ON D.DEPT_ID = E.DEPT_ID
ORDER BY D.DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

The inner query calculates employee counts for departments that have employees.

### Step 2: LEFT JOIN

```sql
FROM DEPT D
LEFT JOIN DEPT_COUNTS E
ON D.DEPT_ID = E.DEPT_ID
```

All departments are retained.

Matching employee counts are supplied by the derived table.

For departments without employees, the derived table has no matching row.

### Step 3: COALESCE

```sql
COALESCE(E.EMP_COUNT, 0)
```

This displays zero when the derived table has no matching department.

### Final Output

| DEPT_ID | DEPT_NAME | EMP_COUNT |
|---:|---|---:|
| 20 | Admin | 0 |
| 21 | Marketing | 1 |
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 25 | Executive | 1 |
| 26 | Admin | 0 |
| 110 | Acc | 4 |
| 190 | Contracting | 0 |

## 14. Use a Derived Table with HAVING

The inner query can use GROUP BY and HAVING before producing the derived table.

### Requirement

Calculate department-wise average salary and retain only departments whose average salary is greater than 30000.

### Query

```sql
SELECT DEPT_ID,
       AVG_SALARY
FROM
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
    HAVING AVG(SALARY) > 30000
) AS QUALIFIED_DEPTS
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000;
```

The inner query:

1. Groups employees by department.
2. Calculates the average salary.
3. Uses HAVING to filter grouped results.

### Inner Query Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 24 | 40000 |
| 110 | 32000 |

### Outer Query

The outer query retrieves the qualifying departments from the derived table.

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 24 | 40000 |
| 110 | 32000 |

## 15. Use Multiple Derived Tables in One Query

A FROM clause can contain more than one derived table.

### Requirement

Compare department-wise employee count with department-wise total salary.

### Query

```sql
SELECT C.DEPT_ID,
       C.EMP_COUNT,
       S.TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS C
INNER JOIN
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS S
ON C.DEPT_ID = S.DEPT_ID
ORDER BY C.DEPT_ID;
```

### First Derived Table

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

Alias: `C`

### Second Derived Table

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

Alias: `S`

### JOIN Condition

```sql
ON C.DEPT_ID = S.DEPT_ID
```

The two derived tables are matched using department ID.

### Final Output

| DEPT_ID | EMP_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 21 | 1 | 34000 |
| 22 | 6 | 273000 |
| 23 | 4 | 102500 |
| 24 | 3 | 120000 |
| 25 | 1 | 18000 |
| 110 | 4 | 128000 |

### Important

Both derived tables are based on EMP, so both contain the same six department IDs.

An INNER JOIN is sufficient for this example.

## 16. Derived Tables and Column Aliases

A derived table exposes the columns produced by its inner SELECT statement.

The outer query must refer to those output column names.

### Example

```sql
SELECT DEPT_ID,
       TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS D;
```

Here:

- `DEPT_ID` is produced by the inner query.
- `TOTAL_SALARY` is the alias assigned to `SUM(SALARY)`.
- The outer query can refer to both columns through the derived table.

The following is also valid:

```sql
SELECT D.DEPT_ID,
       D.TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS D;
```

Using the table alias to qualify columns improves readability, particularly when multiple tables or derived tables are involved.

## 17. Derived Table vs Temporary Table vs View

These three concepts are related but different.

| Feature | Derived Table | Temporary Table | View |
|---|---|---|---|
| Created using | Subquery in FROM | CREATE TEMPORARY TABLE | CREATE VIEW |
| Permanently stored | No | No | Stores a query definition |
| Explicit creation required | No separate creation statement | Yes | Yes |
| Lifetime | Current statement | Current session, subject to dropping or session end | Until dropped |
| Can be reused in another statement | No | Yes, within its session | Yes, subject to access and dependencies |
| Main purpose | Intermediate query result | Temporary stored data | Reusable named query |

### Derived Table Example

```sql
SELECT *
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS D;
```

The result exists only within this statement.

### Temporary Table Example

```sql
CREATE TEMPORARY TABLE DEPT_COUNTS AS
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

This creates a temporary table that can be referenced by later statements in the same session.

### View Example

```sql
CREATE VIEW DEPT_EMP_COUNTS AS
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

A view stores a query definition that can be referenced in later statements.

**Note:** These CREATE statements are examples of different database objects. They are not required to run the derived-table queries in this file.

## 18. Derived Table vs Common Table Expression (CTE)

A derived table and a Common Table Expression can both make complex queries easier to understand.

### Derived Table

```sql
SELECT DEPT_ID,
       EMP_COUNT
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS D
WHERE EMP_COUNT > 3;
```

### CTE

```sql
WITH DEPT_COUNTS AS
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
)
SELECT DEPT_ID,
       EMP_COUNT
FROM DEPT_COUNTS
WHERE EMP_COUNT > 3;
```

### Difference

| Feature | Derived Table | CTE |
|---|---|---|
| Definition | Subquery inside FROM | WITH clause |
| Naming | Alias after the subquery | Name assigned in WITH |
| Readability | Can become deeply nested | Often easier to read |
| Reuse within statement | Referenced through its table occurrence | Can be referenced multiple times in a statement |
| Recursive queries | Not recursive by itself | Recursive CTE is supported |

Both approaches can express the same calculation in many situations.

A CTE is not simply another name for a derived table; it has its own syntax and capabilities.

## 19. MySQL Derived Table Rules and Important Notes

### Rule 1: A Derived Table Requires an Alias

Correct:

```sql
SELECT *
FROM
(
    SELECT DEPT_ID
    FROM EMP
) AS D;
```

The alias is `D`.

### Rule 2: The Outer Query Can Access Only the Derived Table's Output Columns

Correct:

```sql
SELECT D.DEPT_ID,
       D.EMP_COUNT
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS D;
```

The outer query can use `DEPT_ID` and `EMP_COUNT` because the inner query produces them.

### Rule 3: Derived Tables Are Not Automatically Correlated

A regular derived table in the FROM clause cannot ordinarily refer to columns from another table at the same query level.

For example, a derived table placed alongside `DEPT D` cannot simply reference `D.DEPT_ID` in its inner query.

When a FROM-clause subquery needs to reference a preceding table, MySQL supports the `LATERAL` derived-table feature in supported versions.

### Rule 4: LATERAL Derived Tables

A LATERAL derived table can refer to columns from tables that appear earlier in the same FROM clause.

Example:

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       E.EMP_ID,
       E.F_NAME
FROM DEPT D
LEFT JOIN LATERAL
(
    SELECT EMP_ID,
           F_NAME
    FROM EMP
    WHERE EMP.DEPT_ID = D.DEPT_ID
    ORDER BY SALARY DESC
    LIMIT 1
) AS E
ON TRUE
ORDER BY D.DEPT_ID;
```

This example retrieves the highest-paid employee in each department.

The inner query refers to `D.DEPT_ID`, which comes from the preceding DEPT table.

`LATERAL` allows that reference.

For departments without employees, the LEFT JOIN preserves the department and returns NULL for the employee columns.

**Version note:** LATERAL derived tables are supported starting with MySQL 8.0.14. Check the database version before using this syntax.

### Rule 5: Derived Tables May Be Optimized

MySQL may merge a derived table into the outer query or materialize its result, depending on the query and optimizer decisions.

Materialization means MySQL creates an internal temporary result for processing.

The exact strategy depends on the statement and execution plan.

### Rule 6: ORDER BY Inside a Derived Table Does Not Guarantee Final Order

If the final output must be sorted, place ORDER BY in the outer query.

### Rule 7: Avoid Duplicate Output Column Names

Give calculated columns clear aliases.

For example:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

A clear alias makes the derived table easier to reference.

## 20. Common Errors and Troubleshooting

### Error 1: Missing Derived Table Alias

Incorrect:

```sql
SELECT *
FROM
(
    SELECT DEPT_ID
    FROM EMP
);
```

The derived table has no alias.

Correct:

```sql
SELECT *
FROM
(
    SELECT DEPT_ID
    FROM EMP
) AS D;
```

### Error 2: Referencing a Column That the Derived Table Does Not Produce

Incorrect:

```sql
SELECT D.DEPT_ID,
       D.SALARY
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS D;
```

The derived table does not produce a `SALARY` column.

Correct:

```sql
SELECT D.DEPT_ID,
       D.EMP_COUNT
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS D;
```

### Error 3: Incorrect GROUP BY Usage

Incorrect:

```sql
SELECT DEPT_ID,
       F_NAME,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

The query selects `F_NAME` without grouping it or aggregating it.

With MySQL's default `ONLY_FULL_GROUP_BY` mode, this query is rejected.

Correct:

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID;
```

If employee names are also required, a suitable JOIN or another query structure is needed.

### Error 4: Incorrect Alias Reference

The alias of a derived table is different from the aliases of its columns.

Example:

```sql
SELECT D.DEPT_ID,
       D.EMP_COUNT
FROM
(
    SELECT DEPT_ID,
           COUNT(*) AS EMP_COUNT
    FROM EMP
    GROUP BY DEPT_ID
) AS D;
```

Here:

- `D` is the derived table alias.
- `DEPT_ID` is a column.
- `EMP_COUNT` is a calculated column alias.

## 21. Performance and EXPLAIN

Derived tables can make complex SQL easier to organize, but their performance depends on the execution plan.

Use EXPLAIN to inspect a query.

```sql
EXPLAIN
SELECT DEPT_ID,
       TOTAL_SALARY
FROM
(
    SELECT DEPT_ID,
           SUM(SALARY) AS TOTAL_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS D
WHERE TOTAL_SALARY > 100000;
```

EXPLAIN helps identify:

- Tables accessed by the query.
- Access methods.
- Possible indexes.
- Selected indexes.
- Estimated rows examined.
- Additional operations shown in the plan.

### Performance Guidelines

1. Select only the columns needed by the outer query.
2. Use meaningful aliases.
3. Avoid unnecessary nested derived tables.
4. Filter rows as early as appropriate without changing the required result.
5. Compare derived-table solutions with JOIN and CTE alternatives.
6. Inspect execution plans rather than assuming a particular optimization.
7. Consider indexes on columns used for filtering and joining.

## 22. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display department-wise employee counts using a derived table.
2. Display department-wise total salary using a derived table.
3. Display department-wise average salary.
4. Display department-wise maximum salary.
5. Display department-wise minimum salary.
6. Display department-wise employee counts and total salaries together.
7. Sort department-wise total salary in descending order.
8. Display the two departments with the highest total salary.

### Intermediate Level

9. Display departments whose average salary is greater than the overall average salary.
10. Display departments whose total salary is greater than 100000.
11. Display employees earning more than their department's average salary using a derived table and JOIN.
12. Display departments with average salary greater than 30000 using HAVING inside a derived table.
13. Display all departments with their employee counts, including departments without employees.
14. Display employees with their department-wise maximum salary.
15. Use two derived tables to compare department-wise employee count and total salary.

### Advanced Level

16. Rewrite a department-wise average salary query using a CTE.
17. Compare a derived table with a correlated scalar subquery.
18. Use a LATERAL derived table to retrieve the highest-paid employee in each department.
19. Use EXPLAIN to inspect a derived-table query.
20. Explain the difference between merging and materializing a derived table.

### Concept and Interview Questions

21. What is a derived table?
22. Why is a derived table called a temporary result?
23. Why is an alias mandatory for a MySQL derived table?
24. Can a derived table be used with JOIN?
25. Can multiple derived tables be used in one FROM clause?
26. Can GROUP BY and HAVING be used inside a derived table?
27. What is the difference between a derived table and a temporary table?
28. What is the difference between a derived table and a view?
29. What is the difference between a derived table and a CTE?
30. Can a regular derived table refer to a preceding table in the same FROM clause?
31. What is a LATERAL derived table?
32. Which MySQL version introduced LATERAL derived tables?
33. What is derived-table materialization?
34. How can EXPLAIN help analyze a derived table?

## 23. Summary

A subquery in the FROM clause is called a derived table.

Important points:

1. A derived table behaves like a temporary table within the current statement.
2. It must be enclosed in parentheses.
3. It requires an alias in MySQL.
4. The outer query can access columns produced by the inner query.
5. Derived tables can contain aggregate functions and GROUP BY.
6. The outer query can filter, sort and join derived-table results.
7. Multiple derived tables can be used in one query.
8. Derived tables can be compared with temporary tables, views and CTEs.
9. LATERAL derived tables can reference preceding FROM-clause tables in supported MySQL versions.
10. MySQL may merge or materialize a derived table depending on the query and optimizer.

**Main concept:** A derived table allows the result of an inner query to be treated as a table so that an outer query can process that result further.
