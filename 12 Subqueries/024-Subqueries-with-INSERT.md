# 12.24 Subqueries with INSERT in MySQL

## 1. Introduction

Subqueries can also be used with the `INSERT` statement in MySQL.

An INSERT statement adds new records to a table. A subquery can provide the values that need to be inserted.

Subqueries with INSERT are useful when we need to:

- Insert records selected from another query.
- Insert records based on a condition.
- Insert the result of an aggregate query.
- Insert records from a SELECT statement.
- Insert values calculated using scalar subqueries.
- Insert only records that satisfy a particular condition.
- Avoid inserting records that already exist.

There are two important approaches:

1. `INSERT INTO ... SELECT`
2. `INSERT INTO ... VALUES` with scalar subqueries.

This document explains both approaches and their behavior.

**Important:** INSERT modifies table data. The examples use only the established `EMP`, `DEPT` and `J_GRADE` tables. No additional practice tables, columns or sample records are introduced. Where an example would add or duplicate records, the statement is explained without inventing new records for the practice tables.

## 2. Understanding INSERT with a Subquery

A subquery can provide the rows or values that an INSERT statement needs.

### General Syntax

```sql
INSERT INTO table_name (column1, column2, column3)
SELECT column1,
       column2,
       column3
FROM another_table
WHERE condition;
```

### Explanation

- `INSERT INTO` identifies the target table.
- The column list identifies the target columns.
- `SELECT` retrieves the values to insert.
- `FROM` identifies the source table.
- `WHERE` optionally filters the source records.

The number of selected columns must match the number of target columns.

The corresponding data types must also be compatible.

## 3. Understanding INSERT INTO SELECT

`INSERT INTO ... SELECT` inserts the rows returned by a SELECT statement.

The SELECT statement can contain:

- WHERE
- JOIN
- GROUP BY
- HAVING
- ORDER BY
- Aggregate functions
- Subqueries

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
WHERE condition;
```

### Important Difference

A normal SELECT displays records.

An INSERT INTO SELECT takes the records returned by SELECT and inserts them into the target table.

## 4. INSERT INTO SELECT Using a Subquery in WHERE

A subquery can filter which source records should be inserted.

### General Structure

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
WHERE column_name IN
(
    SELECT column_name
    FROM another_table
    WHERE condition
);
```

### Example Using the Established Tables

The following statement demonstrates the structure using EMP as both the source and target.

It deliberately selects no rows so that it can be executed without inserting duplicate employee records.

```sql
INSERT INTO EMP
(
    EMP_ID,
    F_NAME,
    L_NAME,
    EMAIL,
    PHONE_NUMBER,
    HIRE_DATE,
    JOB_ID,
    SALARY,
    COMMISSION_PCT,
    MANAGER_ID,
    DEPT_ID
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.EMAIL,
    E.PHONE_NUMBER,
    E.HIRE_DATE,
    E.JOB_ID,
    E.SALARY,
    E.COMMISSION_PCT,
    E.MANAGER_ID,
    E.DEPT_ID
FROM EMP E
WHERE E.DEPT_ID IN
(
    SELECT D.DEPT_ID
    FROM DEPT D
    WHERE D.DEPT_ID = 999
);
```

### Inner Query

```sql
SELECT D.DEPT_ID
FROM DEPT D
WHERE D.DEPT_ID = 999;
```

Output: No rows.

The established DEPT table does not contain department ID 999.

### Outer SELECT

The outer SELECT looks for employees whose department ID appears in the inner result.

Because the inner result is empty, the outer SELECT also returns no rows.

### INSERT Result

No records are inserted.

### Important Observation

This example demonstrates the INSERT INTO SELECT structure without changing the original practice data.

In an actual data-loading task, the condition would identify the intended source records.

## 5. INSERT INTO SELECT with EXISTS

EXISTS can be used inside the SELECT portion of an INSERT statement.

It checks whether a matching row exists.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT S.column1,
       S.column2
FROM source_table S
WHERE EXISTS
(
    SELECT 1
    FROM another_table A
    WHERE A.common_column = S.common_column
);
```

### Explanation

1. The outer SELECT reads source records.
2. The correlated subquery checks whether a matching record exists.
3. EXISTS returns TRUE when at least one matching row is found.
4. The SELECT returns the matching source records.
5. INSERT inserts the rows returned by SELECT.

### Example Using EMP and DEPT

The following statement demonstrates the pattern but intentionally returns no rows.

```sql
INSERT INTO EMP
(
    EMP_ID,
    F_NAME,
    L_NAME,
    EMAIL,
    PHONE_NUMBER,
    HIRE_DATE,
    JOB_ID,
    SALARY,
    COMMISSION_PCT,
    MANAGER_ID,
    DEPT_ID
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.EMAIL,
    E.PHONE_NUMBER,
    E.HIRE_DATE,
    E.JOB_ID,
    E.SALARY,
    E.COMMISSION_PCT,
    E.MANAGER_ID,
    E.DEPT_ID
FROM EMP E
WHERE E.EMP_ID = 999
AND EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
);
```

### Explanation

- `E.EMP_ID = 999` finds no employee in the established EMP records.
- Therefore, the outer SELECT returns no rows.
- No records are inserted.

### Important Observation

EXISTS does not insert anything by itself.

It only determines whether the outer SELECT includes a row.

## 6. INSERT INTO SELECT with NOT EXISTS

NOT EXISTS checks whether a matching row does not exist.

It can be used to select records that do not have a matching record in another table.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT S.column1,
       S.column2
FROM source_table S
WHERE NOT EXISTS
(
    SELECT 1
    FROM another_table A
    WHERE A.common_column = S.common_column
);
```

### Explanation

1. The outer SELECT examines source records.
2. The correlated subquery searches for matching records.
3. If no matching record exists, NOT EXISTS returns TRUE.
4. The source record becomes part of the SELECT result.
5. INSERT inserts the selected record.

### Example Using EMP and DEPT

The following statement demonstrates the syntax using an employee ID that does not exist.

```sql
INSERT INTO EMP
(
    EMP_ID,
    F_NAME,
    L_NAME,
    EMAIL,
    PHONE_NUMBER,
    HIRE_DATE,
    JOB_ID,
    SALARY,
    COMMISSION_PCT,
    MANAGER_ID,
    DEPT_ID
)
SELECT
    E.EMP_ID,
    E.F_NAME,
    E.L_NAME,
    E.EMAIL,
    E.PHONE_NUMBER,
    E.HIRE_DATE,
    E.JOB_ID,
    E.SALARY,
    E.COMMISSION_PCT,
    E.MANAGER_ID,
    E.DEPT_ID
FROM EMP E
WHERE E.EMP_ID = 999
AND NOT EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
);
```

### Explanation

The outer query finds no employee with ID 999.

Therefore, no row reaches the INSERT operation.

### Important Observation

In real data-loading operations, NOT EXISTS is often used to avoid inserting records that already have a matching key.

The target table's unique constraints should still be maintained because NOT EXISTS alone does not guarantee that every possible duplicate is prevented.

## 7. INSERT INTO SELECT with GROUP BY

A SELECT statement containing GROUP BY can provide grouped results to an INSERT statement.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       COUNT(*)
FROM source_table
GROUP BY column1;
```

### Explanation

1. GROUP BY divides source records into groups.
2. Aggregate functions calculate values for each group.
3. SELECT returns one row per group.
4. INSERT inserts the returned rows into the target table.

### Example: Department-Wise Employee Counts

First, inspect the grouped result:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

### Output

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

### Important Observation

The SELECT statement returns six grouped rows.

An INSERT INTO SELECT statement using this result would insert six records into a suitable target table.

The established EMP, DEPT and J_GRADE schemas do not contain a department-count summary table. Therefore, this document does not invent another table or insert these results into an unrelated existing table.

The example demonstrates how grouped SELECT results can be used as INSERT input.

## 8. INSERT INTO SELECT with HAVING

HAVING filters grouped results.

It can be used to insert only groups that satisfy an aggregate condition.

### Requirement

Select departments having more than three employees.

### Query

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
ORDER BY DEPT_ID;
```

### Output

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

### General INSERT Structure

```sql
INSERT INTO target_table (column1, column2)
SELECT DEPT_ID,
       COUNT(*)
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

### Explanation

1. EMP records are grouped by department.
2. COUNT(*) calculates the employee count for each department.
3. HAVING filters groups with more than three employees.
4. The SELECT returns departments 22, 23 and 110.
5. INSERT would insert those three result rows into the specified target table.

**Important:** The target table must contain compatible columns and must be an appropriate destination for these summary records.

## 9. INSERT INTO SELECT with JOIN

A SELECT statement containing a JOIN can provide data for INSERT.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT S.column1,
       A.column2
FROM source_table S
JOIN another_table A
ON S.common_column = A.common_column;
```

### Example: Inspect Employee and Department Information

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       D.DEPT_NAME
FROM EMP E
INNER JOIN DEPT D
ON E.DEPT_ID = D.DEPT_ID
ORDER BY E.EMP_ID;
```

### Explanation

1. EMP contains employee information.
2. DEPT contains department information.
3. INNER JOIN matches rows using DEPT_ID.
4. SELECT returns employee and department details.

### Important Observation

The SELECT result can be used as the source of an INSERT INTO SELECT statement when the target table has compatible columns.

Do not insert this result into EMP or DEPT as a replacement for their original data. Their existing schemas do not contain the combined result structure.

## 10. INSERT INTO SELECT with a Scalar Subquery

A scalar subquery can appear inside the SELECT list of an INSERT statement.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT
    expression,
    (
        SELECT aggregate_function(column_name)
        FROM source_table
        WHERE condition
    )
FROM another_table
WHERE condition;
```

### Explanation

- The outer SELECT identifies the source rows.
- The scalar subquery calculates a single value.
- The calculated value becomes one of the selected columns.
- INSERT inserts the resulting rows.

### Example: Calculate the Overall Employee Average

First, inspect the scalar subquery:

```sql
SELECT AVG(SALARY)
FROM EMP;
```

### Output

| AVG(SALARY) |
|---:|
| 35552.6316 |

The scalar subquery returns one value.

It can be used as an expression in a SELECT statement.

```sql
SELECT DEPT_ID,
       (
           SELECT AVG(SALARY)
           FROM EMP
       ) AS OVERALL_AVG_SALARY
FROM DEPT
ORDER BY DEPT_ID;
```

### Output

| DEPT_ID | OVERALL_AVG_SALARY |
|---:|---:|
| 20 | 35552.6316 |
| 21 | 35552.6316 |
| 22 | 35552.6316 |
| 23 | 35552.6316 |
| 24 | 35552.6316 |
| 25 | 35552.6316 |
| 26 | 35552.6316 |
| 110 | 35552.6316 |
| 190 | 35552.6316 |

### Explanation

1. The outer query reads department IDs.
2. The scalar subquery calculates the overall employee average.
3. The same scalar result is displayed for each department.
4. The resulting SELECT can serve as the source for an INSERT into a suitable target structure.

## 11. INSERT INTO SELECT with a Correlated Subquery

A correlated subquery refers to a column from the outer query.

It can calculate a different value for each source row.

### Example: Department-Wise Average Salary

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (
           SELECT AVG(E.SALARY)
           FROM EMP E
           WHERE E.DEPT_ID = D.DEPT_ID
       ) AS AVG_SALARY
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Output

| DEPT_ID | DEPT_NAME | AVG_SALARY |
|---:|---|---:|
| 20 | Admin | NULL |
| 21 | Marketing | 34000 |
| 22 | Shipping | 45500 |
| 23 | IT | 25625 |
| 24 | Sales | 40000 |
| 25 | Executive | 18000 |
| 26 | Admin | NULL |
| 110 | Acc | 32000 |
| 190 | Contracting | NULL |

### Explanation

For each department:

1. The outer query selects one DEPT row.
2. The correlated subquery finds employees with the same DEPT_ID.
3. AVG calculates the department's average salary.
4. If there are no employees, AVG returns NULL.
5. The outer query returns the department and its calculated average.

### Important Observation

This SELECT result could be used as the input for an INSERT into a suitable table with compatible columns.

The established practice tables do not have a matching summary-table structure, so no additional table is created here.

## 12. INSERT INTO SELECT with ORDER BY

ORDER BY can be used in the SELECT portion of an INSERT statement.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
ORDER BY column1;
```

### Example: Inspect Employees in Salary Order

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
ORDER BY SALARY DESC,
         EMP_ID ASC;
```

### Explanation

- SALARY DESC sorts employees from highest to lowest salary.
- EMP_ID ASC provides a consistent order for employees with equal salaries.

### Important Observation

When INSERT INTO SELECT uses ORDER BY, the source SELECT is sorted before its rows are inserted.

However, relational tables do not guarantee a permanent display order for stored records.

To display records in a particular order later, use ORDER BY in the SELECT statement that retrieves them.

## 13. INSERT INTO SELECT with LIMIT

LIMIT restricts how many source rows are selected for insertion.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
ORDER BY column1
LIMIT 5;
```

### Example: Inspect the Five Highest-Paid Employees

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
ORDER BY SALARY DESC,
         EMP_ID ASC
LIMIT 5;
```

### Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 7 | Shashi | 85000 |
| 3 | DEEP | 55000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 13 | Braven | 45500 |

### Explanation

1. ORDER BY sorts employees by salary.
2. EMP_ID ASC resolves ties.
3. LIMIT 5 selects five rows.
4. An INSERT INTO SELECT statement can insert those selected rows into a compatible target table.

### Important Observation

The target table must be designed to accept the selected records.

Do not insert these five rows back into the original EMP table because their primary-key values already exist.

## 14. INSERT INTO VALUES with a Scalar Subquery

A scalar subquery can be used as a value in an INSERT statement.

### General Syntax

```sql
INSERT INTO table_name (column1, column2)
VALUES
(
    value1,
    (
        SELECT aggregate_function(column_name)
        FROM another_table
        WHERE condition
    )
);
```

### Explanation

- VALUES specifies the row to insert.
- A scalar subquery supplies one value.
- The subquery must return one column and at most one row.

### Example: Scalar Subquery Returning the Overall Average

```sql
SELECT
(
    SELECT AVG(SALARY)
    FROM EMP
) AS OVERALL_AVG_SALARY;
```

Output:

| OVERALL_AVG_SALARY |
|---:|
| 35552.6316 |

The returned scalar value can be used in an INSERT VALUES expression when the target table has a suitable column.

### Important Rule

A scalar subquery must not return more than one row.

If it returns multiple rows, MySQL can report:

```text
ERROR 1242 (21000): Subquery returns more than 1 row
```

## 15. INSERT with a Subquery Returning NULL

A scalar subquery can return NULL.

This can happen when an aggregate query has no qualifying values.

### Example

```sql
SELECT
(
    SELECT AVG(SALARY)
    FROM EMP
    WHERE DEPT_ID = 20
) AS AVG_SALARY;
```

### Output

| AVG_SALARY |
|---|
| NULL |

There are no employees in department 20.

Therefore, AVG returns NULL.

If this scalar subquery is used as an INSERT value, the inserted value will be NULL unless another expression replaces it.

### Using IFNULL

```sql
SELECT IFNULL
(
    (
        SELECT AVG(SALARY)
        FROM EMP
        WHERE DEPT_ID = 20
    ),
    0
) AS AVG_SALARY;
```

### Output

| AVG_SALARY |
|---:|
| 0 |

### Important Observation

IFNULL changes the returned value for the INSERT expression.

It does not change the original EMP records.

The target column must allow NULL if NULL is inserted. Otherwise, the statement may fail or follow the column's default and strict-mode rules.

## 16. INSERT with a Subquery Using IN

IN can be used inside the SELECT portion of an INSERT.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
WHERE column_name IN
(
    SELECT column_name
    FROM another_table
    WHERE condition
);
```

### Explanation

The inner query returns a set of values.

The outer SELECT includes only records whose values match at least one value in that result.

INSERT then inserts the selected records.

### Important Rule

The number of columns returned by the SELECT must match the number of columns specified in the INSERT target column list.

## 17. INSERT with a Subquery Using ANY and ALL

ANY and ALL can be used in the SELECT portion of an INSERT.

They compare a source value with the values returned by a subquery.

### ANY Structure

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
WHERE numeric_column > ANY
(
    SELECT numeric_column
    FROM another_table
    WHERE condition
);
```

The outer SELECT includes rows when at least one comparison is TRUE.

### ALL Structure

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
WHERE numeric_column > ALL
(
    SELECT numeric_column
    FROM another_table
    WHERE condition
);
```

The outer SELECT includes rows only when every comparison is TRUE.

### Important Observation

ANY and ALL determine which source rows are selected.

They do not perform the insertion themselves.

The INSERT statement inserts the rows returned by the SELECT.

NULL values in the inner result can affect these comparisons through three-valued logic.

## 18. INSERT IGNORE with a Subquery

`INSERT IGNORE` can be used with INSERT INTO SELECT.

It tells MySQL to handle certain errors and duplicate-key conflicts as warnings rather than treating them as ordinary statement failures.

### General Syntax

```sql
INSERT IGNORE INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
WHERE condition;
```

### Important Behavior

- Duplicate-key rows may be skipped.
- Certain data conversion problems may produce warnings.
- Other constraint and data issues may be handled differently depending on the error and SQL mode.

### Important Observation

INSERT IGNORE should not be used as a replacement for understanding the target table's constraints.

Always inspect warnings and verify the inserted records.

## 19. INSERT ... ON DUPLICATE KEY UPDATE with a Subquery

MySQL supports `ON DUPLICATE KEY UPDATE`.

It can be used with INSERT statements to update an existing row when an insertion conflicts with a PRIMARY KEY or UNIQUE index.

### General Syntax

```sql
INSERT INTO target_table (column1, column2)
SELECT column1,
       column2
FROM source_table
WHERE condition
ON DUPLICATE KEY UPDATE
    column2 = VALUES(column2);
```

### Explanation

1. INSERT attempts to add the selected records.
2. MySQL checks primary-key and unique-key constraints.
3. If no duplicate-key conflict occurs, the row is inserted.
4. If a duplicate-key conflict occurs, the UPDATE clause is used.

### Important MySQL Version Note

In newer MySQL versions, the `VALUES(column_name)` function used in this clause is deprecated. Newer syntax can use row aliases.

The exact syntax should be checked against the MySQL version being used.

### Important Observation

This feature is useful for insert-or-update operations, often called an upsert.

It does not mean every type of error is automatically converted into an update.

## 20. INSERT with a Subquery and NULL Considerations

NULL values require special attention when inserting data through a subquery.

### Important Rules

1. A SELECT expression can return NULL.
2. A scalar subquery that returns no rows produces NULL.
3. AVG, SUM, MIN and MAX can return NULL when no qualifying non-NULL values exist.
4. COUNT returns zero when no rows qualify in an aggregate query without GROUP BY.
5. A target column must permit NULL if the inserted value is NULL.
6. NOT IN can behave unexpectedly if its subquery returns NULL.
7. Use IS NULL and IS NOT NULL to test NULL values.
8. Use IFNULL or COALESCE when a meaningful replacement value is required.

### Example: Check Department Average

```sql
SELECT D.DEPT_ID,
       (
           SELECT AVG(E.SALARY)
           FROM EMP E
           WHERE E.DEPT_ID = D.DEPT_ID
       ) AS AVG_SALARY
FROM DEPT D
WHERE D.DEPT_ID IN (20, 26, 190)
ORDER BY D.DEPT_ID;
```

### Output

| DEPT_ID | AVG_SALARY |
|---:|---|
| 20 | NULL |
| 26 | NULL |
| 190 | NULL |

All three departments have no employees.

The correlated scalar subquery returns NULL for each department.

## 21. Important Rules for INSERT with Subqueries

### Rule 1: Column Count Must Match

The target column list and SELECT result must contain the same number of columns.

Incorrect:

```sql
INSERT INTO EMP (EMP_ID, F_NAME)
SELECT EMP_ID
FROM EMP;
```

The INSERT expects two values, but SELECT returns one column.

### Rule 2: Column Types Must Be Compatible

The selected values must be compatible with the target column data types.

### Rule 3: Primary-Key and Unique Constraints Must Be Respected

Inserting an existing EMP_ID into EMP can cause a duplicate-key error.

### Rule 4: NOT NULL Constraints Must Be Respected

A required column cannot receive NULL unless its definition allows it or an appropriate default applies.

### Rule 5: Foreign-Key Constraints Must Be Respected

A value inserted into a foreign-key column must satisfy the referenced key constraint.

For example, an EMP.DEPT_ID value must refer to an existing DEPT.DEPT_ID when the foreign-key constraint is enforced.

### Rule 6: Scalar Subqueries Must Return at Most One Row

A scalar subquery returning multiple rows causes an error.

### Rule 7: SELECT Can Be Tested Before INSERT

Always execute the SELECT portion first to inspect which records and values will be inserted.

## 22. Safe Workflow Before INSERT

Follow these steps before using INSERT with a subquery.

### Step 1: Understand the Requirement

Identify the target table and the exact columns that must be inserted.

### Step 2: Check the Target Table Structure

Use:

```sql
DESC EMP;
```

This displays the columns, data types, NULL rules, keys and default information.

### Step 3: Write the SELECT Query First

Write the SELECT statement that will supply the inserted values.

### Step 4: Execute the SELECT Separately

Inspect the complete result.

### Step 5: Check Column Compatibility

Verify:

- Number of columns.
- Column order.
- Data types.
- NULL restrictions.
- Primary-key constraints.
- Unique constraints.
- Foreign-key constraints.

### Step 6: Execute INSERT

Run the INSERT only after confirming that the result is correct and the target table is appropriate.

### Step 7: Verify the Inserted Records

Use SELECT to inspect the affected records.

### Step 8: Use Transactions When Appropriate

For transactional tables, a transaction can help review and reverse uncommitted changes.

Example structure:

```sql
START TRANSACTION;

-- Execute the intended INSERT statement.

-- Inspect the result.

ROLLBACK;
```

Use COMMIT instead of ROLLBACK only when the insertion is correct and intended to be saved.

## 23. Common Mistakes

### Mistake 1: Mismatched Column Counts

Incorrect:

```sql
INSERT INTO EMP (EMP_ID, F_NAME)
SELECT EMP_ID
FROM EMP;
```

The INSERT specifies two target columns, but the SELECT returns one column.

### Mistake 2: Inserting Duplicate Primary Keys

Inserting an existing EMP_ID into EMP can violate the primary-key constraint.

Always verify the target key values.

### Mistake 3: Using a Multi-Row Subquery as a Scalar Value

Incorrect structure:

```sql
INSERT INTO some_target
VALUES
(
    (
        SELECT SALARY
        FROM EMP
    )
);
```

The inner query returns multiple rows, so it cannot be used as a scalar value.

Use an aggregate or a condition that returns at most one row when a scalar value is required.

### Mistake 4: Ignoring NULL Values

A scalar subquery may return NULL.

Check whether the target column allows NULL before inserting the value.

### Mistake 5: Assuming EXISTS Inserts Records

EXISTS only checks whether rows are returned.

INSERT performs the actual insertion.

### Mistake 6: Assuming ORDER BY Permanently Sorts Inserted Records

ORDER BY controls the source SELECT result.

It does not guarantee the permanent display order of records in the target table.

Use ORDER BY whenever retrieving records in a particular order.

### Mistake 7: Ignoring Foreign-Key Constraints

A selected value may not exist in the referenced table.

Verify foreign-key relationships before inserting.

### Mistake 8: Executing INSERT Before Testing SELECT

Always test the SELECT portion separately to confirm the records and values that will be inserted.

## 24. Performance and Practical Considerations

1. Select only the columns required by the INSERT.
2. Use WHERE conditions to avoid unnecessary source rows.
3. Use EXISTS or NOT EXISTS when checking for matching records.
4. Use GROUP BY and HAVING when inserting aggregate results.
5. Use indexes on columns used in filtering and matching.
6. Verify primary-key and unique-key constraints.
7. Verify foreign-key relationships.
8. Check NULL handling before insertion.
9. Avoid unnecessary nested subqueries.
10. Test the SELECT statement before executing INSERT.
11. Use transactions when appropriate.
12. Check warnings when using INSERT IGNORE.
13. Understand duplicate-key behavior when using ON DUPLICATE KEY UPDATE.

### EXPLAIN Example

Inspect the SELECT portion of an INSERT before executing the modification:

```sql
EXPLAIN
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'IT'
);
```

EXPLAIN helps inspect the query execution plan.

## 25. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

Do not invent additional practice tables or records.

### Basic Level

1. What is INSERT INTO SELECT?
2. What is the difference between SELECT and INSERT INTO SELECT?
3. Write the general syntax for INSERT INTO SELECT.
4. Can a subquery be used inside the SELECT portion of INSERT?
5. Explain INSERT INTO SELECT with a WHERE condition.
6. Explain INSERT INTO SELECT with EXISTS.
7. Explain INSERT INTO SELECT with NOT EXISTS.
8. Can GROUP BY be used with INSERT INTO SELECT?
9. Can HAVING be used with INSERT INTO SELECT?
10. Can ORDER BY be used with INSERT INTO SELECT?

### Intermediate Level

11. Explain INSERT INTO SELECT with a JOIN.
12. Explain INSERT INTO SELECT with a scalar subquery.
13. Explain INSERT INTO SELECT with a correlated subquery.
14. Explain how LIMIT can restrict the source rows.
15. Explain how IN filters rows before insertion.
16. Explain how ANY and ALL can filter rows before insertion.
17. What happens when a scalar subquery returns NULL?
18. How can IFNULL be used with a scalar subquery?
19. What happens when a SELECT returns no rows for an INSERT?
20. Why should the SELECT portion be tested before INSERT?

### Advanced Level

21. Explain INSERT IGNORE.
22. Explain ON DUPLICATE KEY UPDATE.
23. What is an upsert?
24. What happens when an INSERT attempts to add a duplicate primary key?
25. Why must the number of SELECT columns match the INSERT target column list?
26. How do foreign-key constraints affect INSERT INTO SELECT?
27. How can NOT EXISTS help prevent duplicate insertions?
28. Why is NOT EXISTS alone not a complete replacement for unique constraints?
29. Explain how NULL values can affect an inserted scalar subquery result.
30. Explain how a transaction can be used to review and roll back an insertion.

### Conceptual and Interview Questions

31. What is the difference between INSERT VALUES and INSERT SELECT?
32. Can INSERT SELECT use aggregate functions?
33. Can INSERT SELECT use GROUP BY and HAVING?
34. Can INSERT SELECT use correlated subqueries?
35. What is the difference between EXISTS and NOT EXISTS?
36. What is a scalar subquery?
37. What happens if a scalar subquery returns multiple rows?
38. What is the purpose of INSERT IGNORE?
39. What is the purpose of ON DUPLICATE KEY UPDATE?
40. What is the difference between a primary key and a unique key?
41. Why should target-table constraints be checked before INSERT?
42. Does ORDER BY guarantee permanent row order in a table?
43. Why is testing the SELECT portion important?
44. What is the purpose of EXPLAIN?
45. How do COMMIT and ROLLBACK apply to INSERT operations?

## 26. Summary

Subqueries can be used with INSERT to provide the values and rows that need to be added to a table.

Important concepts:

- INSERT INTO SELECT inserts rows returned by a SELECT statement.
- A SELECT statement can contain another subquery.
- IN can filter the source rows using a set of values.
- EXISTS and NOT EXISTS can check for matching records.
- GROUP BY and HAVING can provide aggregated results.
- JOIN can combine data from multiple tables before insertion.
- Scalar subqueries can provide individual values.
- Correlated subqueries can calculate values based on each outer row.
- ORDER BY and LIMIT can control which source rows are selected.
- INSERT IGNORE handles certain insertion conflicts and data issues as warnings.
- ON DUPLICATE KEY UPDATE supports insert-or-update behavior.
- NULL, primary-key, unique-key and foreign-key constraints must be considered.
- Always inspect the SELECT result before executing INSERT.

**Main concept:** INSERT with subqueries allows MySQL to select, calculate and filter source data before inserting it into a target table. The SELECT result must match the target table's structure and satisfy its constraints.
