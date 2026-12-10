# 12.23 Subqueries with UPDATE and DELETE in MySQL

## 1. Introduction

Subqueries are not limited to retrieving data using SELECT statements.

They can also be used with data manipulation statements such as:

- UPDATE
- DELETE

A subquery can help identify which records should be modified or deleted.

For example:

- Increase the salary of employees earning below the department average.
- Update employees belonging to a particular department.
- Change employee details based on another employee's salary.
- Delete records that do not have matching records in another table.
- Delete records based on a condition calculated by a subquery.

Before using subqueries with UPDATE and DELETE, understand that these statements modify existing table data.

**Important safety rule:** The examples in this document are intended for learning. Do not execute UPDATE or DELETE examples against your original practice tables unless you intentionally want to change their data. Run the corresponding SELECT statement first to inspect the affected rows.

All examples use only the established `EMP`, `DEPT` and `J_GRADE` tables and their original columns and records.

## 2. Understanding UPDATE with a Subquery

UPDATE modifies existing records in a table.

A subquery can be used to determine which records should be updated or to calculate the new value.

### General Syntax

```sql
UPDATE table_name
SET column_name = value
WHERE column_name operator
(
    SELECT column_name
    FROM another_table
    WHERE condition
);
```

The subquery runs as part of the UPDATE statement and provides a value or set of values used by the outer statement.

### Basic Structure

```sql
UPDATE EMP
SET SALARY = 40000
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'IT'
);
```

This illustrates the general idea of selecting a department ID from DEPT and using it to identify EMP records.

However, the actual DEPT table contains more than one department named IT? No. It contains one department named IT, so this particular subquery returns one department ID.

The example would update every employee in department 23 to 40000 if executed.

For learning, inspect the affected records first:

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID,
       SALARY
FROM EMP
WHERE DEPT_ID =
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'IT'
);
```

### Expected Rows Before UPDATE

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 16 | Mrudul | 23 | 19500 |

## 3. UPDATE Using a Scalar Subquery

A scalar subquery returns one column and at most one row.

Its result can be assigned to a column using UPDATE.

### Requirement

Update employee 9's salary to the average salary of department 23.

### First: Inspect the Value

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 23;
```

### Inner Query Output

| AVG(SALARY) |
|---:|
| 25625 |

### Second: Inspect the Target Employee

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE EMP_ID = 9;
```

### Current Record

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 9 | Daniel | 12000 |

### UPDATE Statement

```sql
UPDATE EMP
SET SALARY =
(
    SELECT AVG(SALARY)
    FROM EMP
    WHERE DEPT_ID = 23
)
WHERE EMP_ID = 9;
```

### Explanation

1. The inner query calculates the average salary of department 23.
2. The inner query returns 25625.
3. The outer UPDATE identifies employee 9.
4. The SALARY value of employee 9 is replaced with 25625.

### Expected Record After UPDATE

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 9 | Daniel | 25625 |

**Important:** Do not execute this example on the original practice table if you want to preserve its initial data.

## 4. UPDATE Using an IN Subquery

IN is useful when the subquery returns multiple values.

### Requirement

Set the salary of employees belonging to departments that have more than three employees to 40000.

### First: Find the Departments

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Second: Inspect the Employees

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID,
       SALARY
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
)
ORDER BY EMP_ID;
```

This returns employees belonging to departments 22, 23 and 110.

There are 14 affected employees.

### UPDATE Statement

```sql
UPDATE EMP
SET SALARY = 40000
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
);
```

### Explanation

1. The inner query groups EMP records by DEPT_ID.
2. HAVING filters departments with more than three employees.
3. The inner query returns department IDs 22, 23 and 110.
4. IN checks whether each employee's DEPT_ID belongs to that result.
5. The outer UPDATE changes the salaries of matching employees.

**Important:** This is a learning example. It overwrites the original salaries of 14 employees if executed.

## 5. UPDATE Using EXISTS

EXISTS checks whether a subquery returns at least one row.

It can be used in UPDATE to modify records that have matching records in another table.

### Requirement

Set the salary of employees who belong to an existing department to 40000.

### First: Inspect Matching Employees

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

All 19 employees have matching departments.

### UPDATE Statement

```sql
UPDATE EMP E
SET E.SALARY = 40000
WHERE EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
);
```

### Explanation

1. MySQL examines employee records.
2. The correlated subquery checks whether the employee's department exists in DEPT.
3. If a matching department exists, EXISTS returns TRUE.
4. The UPDATE changes that employee's salary.

**Important:** This example affects all 19 employees. It is intended to demonstrate the syntax, not to be executed against the original practice data.

## 6. UPDATE Using NOT EXISTS

NOT EXISTS identifies records for which no matching row exists.

### Requirement

Set the salary of employees whose department does not exist in DEPT to 40000.

### First: Inspect Target Records

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE NOT EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
);
```

### Result

No rows.

All 19 employees have matching department records.

### UPDATE Statement

```sql
UPDATE EMP E
SET E.SALARY = 40000
WHERE NOT EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
);
```

### Explanation

The subquery checks whether a matching department exists.

If no matching department is found, NOT EXISTS becomes TRUE and the employee is selected for updating.

For the established records, no employees satisfy this condition.

Therefore, this UPDATE affects zero rows.

## 7. UPDATE Using a Correlated Subquery

A correlated subquery refers to a column from the outer UPDATE statement.

It can calculate a different value for each row being updated.

### Requirement

Update employees earning less than their own department's average salary to their department's average salary.

### First: Inspect the Employees

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY <
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

### Target Employees

| EMP_ID | F_NAME | DEPT_ID | CURRENT SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 8 | Andy | 22 | 28500 |
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 16 | Mrudul | 23 | 19500 |
| 15 | Savitha | 24 | 12000 |
| 5 | John | 25 | 18000 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

### UPDATE Statement

```sql
UPDATE EMP E
SET E.SALARY =
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
)
WHERE E.SALARY <
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
);
```

### Explanation

For each employee:

1. The inner query calculates the average salary for that employee's department.
2. The WHERE condition checks whether the employee earns less than that average.
3. If the condition is TRUE, the UPDATE assigns the department average to the employee's salary.

### Important MySQL Consideration

MySQL can reject some UPDATE statements that select from the same target table in a subquery.

This is commonly known as error 1093:

```text
You can't specify target table 'EMP' for update in FROM clause
```

The exact behavior depends on the statement structure and MySQL version.

For a safer approach, use a derived table or another supported rewrite when the target table is also being read by the subquery.

## 8. UPDATE Using a Derived Table

A derived table is a subquery used in the FROM clause.

It can calculate values first and then provide them to an UPDATE statement.

### Requirement

Update employees earning less than their department average to the corresponding department average.

### First: Inspect the Department Averages

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

### Department Average Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### UPDATE Statement Using a Derived Table

```sql
UPDATE EMP E
JOIN
(
    SELECT DEPT_ID,
           AVG(SALARY) AS AVG_SALARY
    FROM EMP
    GROUP BY DEPT_ID
) AS D
ON E.DEPT_ID = D.DEPT_ID
SET E.SALARY = D.AVG_SALARY
WHERE E.SALARY < D.AVG_SALARY;
```

### Explanation

1. The derived table calculates the average salary for every department.
2. The UPDATE joins EMP with the derived result using DEPT_ID.
3. The WHERE condition identifies employees earning below their department average.
4. SET assigns the corresponding department average to each matching employee.

This form makes the department averages available as a separate derived result.

**Important:** This is an alternative UPDATE pattern. It changes the original salary values if executed.

## 9. UPDATE Using a Subquery with MAX

### Requirement

Set employee 9's salary equal to the highest salary in department 23.

### First: Find the Maximum Salary

```sql
SELECT MAX(SALARY)
FROM EMP
WHERE DEPT_ID = 23;
```

### Output

| MAX(SALARY) |
|---:|
| 46000 |

### UPDATE Statement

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

### Explanation

The inner query calculates the highest salary in department 23.

The outer UPDATE assigns that value to employee 9.

Expected salary after the update: 46000.

## 10. Understanding DELETE with a Subquery

DELETE removes existing rows from a table.

A subquery can identify which rows should be deleted.

### General Syntax

```sql
DELETE FROM table_name
WHERE column_name operator
(
    SELECT column_name
    FROM another_table
    WHERE condition
);
```

### Important Difference Between UPDATE and DELETE

| UPDATE | DELETE |
|---|---|
| Modifies existing rows | Removes existing rows |
| Uses SET to assign values | Does not use SET |
| Keeps the selected rows | Removes the selected rows |
| Can change one or more columns | Removes complete rows |

**Safety reminder:** Always execute the corresponding SELECT first to verify exactly which records would be deleted.

## 11. DELETE Using IN Subquery

### Requirement

Delete employees belonging to department 25.

### First: Inspect the Target Records

```sql
SELECT EMP_ID,
       F_NAME,
       L_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Executive'
);
```

### Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Executive';
```

Output:

| DEPT_ID |
|---:|
| 25 |

### Outer Query Output

| EMP_ID | F_NAME | L_NAME | DEPT_ID |
|---:|---|---|---:|
| 5 | John | Williams | 25 |

### DELETE Statement

```sql
DELETE FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Executive'
);
```

### Explanation

1. The inner query returns department ID 25.
2. IN checks which employees belong to department 25.
3. The DELETE removes the matching employee records.

This would delete employee 5 if executed.

## 12. DELETE Using EXISTS

### Requirement

Delete employees who belong to an existing department.

### First: Inspect the Target Records

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID
FROM EMP E
WHERE EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
);
```

All 19 employees have matching department records.

### DELETE Statement

```sql
DELETE FROM EMP
WHERE EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = EMP.DEPT_ID
);
```

### Explanation

The correlated subquery checks whether a matching department exists for each employee.

If a matching department exists, EXISTS returns TRUE.

The DELETE removes the corresponding employee row.

**Warning:** This example would delete all 19 employee records. Do not execute it on the original practice table.

## 13. DELETE Using NOT EXISTS

### Requirement

Delete employees who do not have a matching department.

### First: Inspect the Target Records

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID
FROM EMP E
WHERE NOT EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = E.DEPT_ID
);
```

### Result

No rows.

All employees have matching departments.

### DELETE Statement

```sql
DELETE FROM EMP
WHERE NOT EXISTS
(
    SELECT 1
    FROM DEPT D
    WHERE D.DEPT_ID = EMP.DEPT_ID
);
```

### Explanation

The subquery checks for a matching department.

If no matching department exists, NOT EXISTS returns TRUE.

The corresponding employee row is deleted.

For the established records, no rows are deleted.

## 14. DELETE Using a Scalar Subquery

### Requirement

Delete the employee whose salary equals the lowest salary in EMP.

### First: Find the Lowest Salary

```sql
SELECT MIN(SALARY)
FROM EMP;
```

### Output

| MIN(SALARY) |
|---:|
| 9500 |

### Second: Inspect the Target Employee

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY =
(
    SELECT MIN(SALARY)
    FROM EMP
);
```

### Target Record

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 20 | Jinnath | 9500 |

### DELETE Statement

```sql
DELETE FROM EMP
WHERE SALARY =
(
    SELECT MIN(SALARY)
    FROM
    (
        SELECT SALARY
        FROM EMP
    ) AS EMP_SALARIES
);
```

### Explanation

1. The innermost query retrieves salaries from EMP.
2. The derived table provides those salaries to the aggregate query.
3. MIN calculates the lowest salary.
4. The outer DELETE removes the employee whose salary matches that value.

The derived table also avoids the common same-target-table subquery restriction.

**Important:** If multiple employees share the lowest salary, this statement deletes all matching employees.

## 15. DELETE Using a Derived Table

A derived table can help identify records for deletion.

### Requirement

Delete employees whose salary is below the overall average salary.

### First: Calculate the Overall Average

```sql
SELECT AVG(SALARY)
FROM EMP;
```

### Output

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Second: Inspect the Employees

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY <
(
    SELECT AVG(SALARY)
    FROM
    (
        SELECT SALARY
        FROM EMP
    ) AS ALL_SALARIES
)
ORDER BY EMP_ID;
```

### Target Employees

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 5 | John | 18000 |
| 8 | Andy | 28500 |
| 9 | Daniel | 12000 |
| 12 | Madavan | 25000 |
| 15 | Savitha | 12000 |
| 16 | Mrudul | 19500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |
| 20 | Jinnath | 9500 |

### DELETE Statement

```sql
DELETE FROM EMP
WHERE EMP_ID IN
(
    SELECT EMP_ID
    FROM
    (
        SELECT EMP_ID,
               SALARY
        FROM EMP
    ) AS EMP_DETAILS
    WHERE SALARY <
    (
        SELECT AVG(SALARY)
        FROM
        (
            SELECT SALARY
            FROM EMP
        ) AS ALL_SALARIES
    )
);
```

### Explanation

1. The innermost derived table provides employee IDs and salaries.
2. The average salary subquery calculates the overall average.
3. The derived query identifies employees earning below that average.
4. The outer DELETE removes employees whose IDs appear in the result.

**Important:** This example would delete 10 employees if executed against the original data.

## 16. DELETE Using a Correlated Subquery

### Requirement

Delete employees earning less than their own department's average salary.

### First: Inspect the Target Records

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.SALARY <
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
)
ORDER BY E.EMP_ID;
```

The query identifies employees earning below their department average.

### DELETE Statement

```sql
DELETE FROM EMP
WHERE EMP_ID IN
(
    SELECT EMP_ID
    FROM
    (
        SELECT E.EMP_ID
        FROM EMP E
        WHERE E.SALARY <
        (
            SELECT AVG(E2.SALARY)
            FROM EMP E2
            WHERE E2.DEPT_ID = E.DEPT_ID
        )
    ) AS BELOW_DEPARTMENT_AVERAGE
);
```

### Explanation

1. The innermost correlated query calculates each employee's department average.
2. The middle query identifies employees earning below that average.
3. The derived table provides the employee IDs.
4. The outer DELETE removes those employee records.

The derived table is used to avoid the common restriction against selecting directly from the target table in a DELETE subquery.

## 17. DELETE Using NOT IN and NULL Considerations

NOT IN can be dangerous when its subquery returns NULL.

### Example

```sql
DELETE FROM EMP
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM DEPT
);
```

This statement deletes employees whose department IDs do not appear in DEPT.

However, if the inner query returns NULL, NOT IN can evaluate to UNKNOWN for otherwise unmatched values.

### Safer Version

```sql
DELETE FROM EMP
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_ID IS NOT NULL
);
```

### Alternative Using NOT EXISTS

```sql
DELETE FROM EMP
WHERE NOT EXISTS
(
    SELECT 1
    FROM DEPT
    WHERE DEPT.DEPT_ID = EMP.DEPT_ID
);
```

NOT EXISTS is often easier to reason about when checking for missing matching rows.

For the established records, both corrected approaches identify no employees because all employee department IDs have matching DEPT records.

## 18. Understanding MySQL Error 1093

MySQL can reject an UPDATE or DELETE statement when its subquery directly reads from the same table being modified.

Example pattern:

```sql
UPDATE EMP
SET SALARY = 40000
WHERE SALARY <
(
    SELECT AVG(SALARY)
    FROM EMP
);
```

Or:

```sql
DELETE FROM EMP
WHERE SALARY <
(
    SELECT AVG(SALARY)
    FROM EMP
);
```

Depending on the query structure, MySQL may report:

```text
ERROR 1093 (HY000):
You can't specify target table 'EMP'
for update in FROM clause
```

### Why Does This Happen?

The statement attempts to modify EMP while also reading EMP in a subquery.

MySQL restricts certain forms of this operation to avoid conflicts in how the statement reads and modifies the target table.

### Common Solution: Use a Derived Table

For example:

```sql
DELETE FROM EMP
WHERE EMP_ID IN
(
    SELECT EMP_ID
    FROM
    (
        SELECT EMP_ID
        FROM EMP
        WHERE SALARY < 35552.6316
    ) AS EMP_TO_DELETE
);
```

The derived table provides the IDs through an additional query layer.

### Important Observation

The exact behavior depends on the statement and query structure. A derived table is a common workaround, but complex statements should still be tested against the actual MySQL version and schema.

## 19. Using Transactions for Safer UPDATE and DELETE Operations

Transactions help control changes made by UPDATE and DELETE.

A transaction can be committed or rolled back.

### Important Commands

| Command | Purpose |
|---|---|
| START TRANSACTION | Begins a transaction |
| COMMIT | Permanently saves transaction changes |
| ROLLBACK | Reverses uncommitted transaction changes |

### Example: UPDATE with ROLLBACK

The following is an illustrative transaction. Do not execute it on the original practice table unless you intend to modify data temporarily.

```sql
START TRANSACTION;

UPDATE EMP
SET SALARY = 40000
WHERE EMP_ID = 9;

SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE EMP_ID = 9;

ROLLBACK;
```

### Execution Explanation

1. START TRANSACTION begins the transaction.
2. UPDATE changes employee 9's salary inside the transaction.
3. SELECT allows you to inspect the temporary result.
4. ROLLBACK reverses the uncommitted update.

After ROLLBACK, the original salary is restored, assuming the table uses a transactional storage engine such as InnoDB and no intervening COMMIT occurred.

### Example: DELETE with ROLLBACK

```sql
START TRANSACTION;

DELETE FROM EMP
WHERE EMP_ID = 20;

SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE EMP_ID = 20;

ROLLBACK;
```

### Execution Explanation

1. START TRANSACTION begins the transaction.
2. DELETE removes employee 20 within the transaction.
3. SELECT shows that the row is no longer visible in the transaction.
4. ROLLBACK reverses the deletion.

Employee 20 is restored after rollback.

### Important Transaction Rules

- ROLLBACK reverses uncommitted transactional changes.
- COMMIT saves changes permanently.
- DDL statements such as CREATE TABLE and ALTER TABLE can cause implicit commits in MySQL.
- Transactions require a transactional storage engine for rollback behavior.
- Do not assume ROLLBACK can reverse a transaction after COMMIT.

## 20. Safe Workflow Before Running UPDATE or DELETE

Follow this sequence whenever using subqueries with data modification statements.

### Step 1: Understand the Requirement

Identify exactly which rows must be changed or deleted.

### Step 2: Write the SELECT Query First

For UPDATE:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE EMP_ID = 9;
```

For DELETE:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE EMP_ID = 20;
```

### Step 3: Verify the Inner Query

Execute the subquery separately and inspect its output.

### Step 4: Verify the Final Target Rows

Run the complete WHERE condition as a SELECT statement.

### Step 5: Use a Transaction When Appropriate

Start a transaction before executing the modification.

### Step 6: Execute UPDATE or DELETE

Run the modification only after confirming the target rows.

### Step 7: Verify the Result

Run SELECT again to inspect the modified table.

### Step 8: COMMIT or ROLLBACK

- COMMIT if the changes are correct and intended.
- ROLLBACK if the changes should be reversed.

## 21. Common Mistakes

### Mistake 1: Running UPDATE Without Checking the WHERE Condition

Incorrect practice:

```sql
UPDATE EMP
SET SALARY = 40000;
```

This updates every employee because no WHERE condition is provided.

Better practice:

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE EMP_ID = 9;
```

Inspect the intended rows before executing the UPDATE.

### Mistake 2: Running DELETE Without Checking the Target Rows

Incorrect practice:

```sql
DELETE FROM EMP;
```

This deletes every row from EMP.

Always run the corresponding SELECT first.

### Mistake 3: Using = with a Multi-Row Subquery

A scalar comparison expects at most one row.

If a subquery returns multiple rows, MySQL can report error 1242.

Use IN when multiple values are intended.

### Mistake 4: Ignoring NULL with NOT IN

If the inner query returns NULL, NOT IN may produce UNKNOWN.

Filter NULL values or use NOT EXISTS.

### Mistake 5: Ignoring Error 1093

When the target table is read directly by a modification subquery, MySQL may reject the statement.

Use a suitable derived-table rewrite where necessary.

### Mistake 6: Assuming ROLLBACK Always Works

ROLLBACK cannot reverse changes after they have been committed.

It also depends on transactional storage-engine support.

### Mistake 7: Forgetting Foreign Key Constraints

Deleting a parent record can fail or affect related records depending on foreign-key rules.

Always understand the table relationships and referential constraints before deleting records.

## 22. Performance and Practical Considerations

1. Use WHERE conditions to limit affected rows.
2. Inspect the target rows using SELECT before UPDATE or DELETE.
3. Use EXISTS for checking whether matching records exist.
4. Use NOT EXISTS for checking whether matching records do not exist.
5. Use IN when the subquery returns multiple values.
6. Ensure scalar subqueries return at most one row.
7. Use derived tables when necessary to avoid same-target-table modification restrictions.
8. Consider indexes on columns used in filtering and joining.
9. Use EXPLAIN to inspect the SELECT portion of complex modification logic.
10. Use transactions when appropriate.
11. Check foreign-key constraints before deleting related records.
12. Do not use UPDATE or DELETE examples on original learning data unless intentionally changing it.

### EXPLAIN Example

Inspect the SELECT condition before using it in a DELETE:

```sql
EXPLAIN
SELECT EMP_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME = 'Executive'
);
```

This helps inspect how MySQL plans the selection query.

## 23. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

Do not execute destructive practice statements against the original tables unless you intentionally want to change the data.

### Basic Level

1. Write an UPDATE statement using a scalar subquery.
2. Update employee 9's salary to the average salary of department 23.
3. Update employees belonging to department 25.
4. Write an UPDATE statement using IN.
5. Write an UPDATE statement using EXISTS.
6. Write an UPDATE statement using NOT EXISTS.
7. Write a DELETE statement using IN.
8. Delete employees belonging to department 25.
9. Write a DELETE statement using EXISTS.
10. Write a DELETE statement using NOT EXISTS.

### Intermediate Level

11. Update employees earning below their department average.
12. Update employee 9's salary to the maximum salary in department 23.
13. Update employees belonging to departments having more than three employees.
14. Delete employees earning below the overall average salary.
15. Delete the employee earning the lowest salary.
16. Delete employees belonging to a department with no matching DEPT record.
17. Write a DELETE statement using a scalar subquery.
18. Write an UPDATE statement using a derived table.
19. Explain the difference between UPDATE with IN and UPDATE with EXISTS.
20. Explain the difference between DELETE with NOT IN and DELETE with NOT EXISTS.

### Advanced Level

21. Explain MySQL error 1093.
22. Rewrite a same-target-table UPDATE using a derived table.
23. Rewrite a same-target-table DELETE using a derived table.
24. Use a correlated subquery to identify employees earning below their department average.
25. Explain how NULL affects NOT IN in DELETE statements.
26. Demonstrate how to inspect affected rows before UPDATE.
27. Demonstrate how to inspect affected rows before DELETE.
28. Use START TRANSACTION and ROLLBACK with UPDATE.
29. Use START TRANSACTION and ROLLBACK with DELETE.
30. Explain why COMMIT prevents a later ROLLBACK from reversing committed changes.

### Conceptual and Interview Questions

31. Can a subquery be used with UPDATE?
32. Can a subquery be used with DELETE?
33. What is a scalar subquery?
34. What is a correlated subquery?
35. What is a derived table?
36. What is the difference between UPDATE and DELETE?
37. What is the purpose of EXISTS in UPDATE?
38. What is the purpose of NOT EXISTS in DELETE?
39. What is MySQL error 1093?
40. How can error 1093 be avoided?
41. Why should SELECT be executed before UPDATE or DELETE?
42. What is a transaction?
43. What is the difference between COMMIT and ROLLBACK?
44. Does ROLLBACK work after COMMIT?
45. Why are foreign-key constraints important when deleting rows?

## 24. Summary

Subqueries can be used with UPDATE and DELETE to identify the records that need modification or removal.

Important concepts:

- UPDATE modifies existing records.
- DELETE removes existing records.
- Scalar subqueries can provide a single value for UPDATE or DELETE.
- IN supports subqueries that return multiple values.
- EXISTS checks whether matching records exist.
- NOT EXISTS checks whether matching records do not exist.
- Correlated subqueries can calculate values based on the current outer row.
- Derived tables can provide calculated results to modification statements.
- MySQL may report error 1093 when the target table is read directly by a modification subquery.
- NOT IN can be affected by NULL values.
- Transactions provide a way to commit or roll back uncommitted changes.
- Always inspect target records before executing UPDATE or DELETE.

**Main concept:** Subqueries help UPDATE and DELETE identify the correct records, but data modification requires extra care. Always verify the affected rows before executing a modification statement.
