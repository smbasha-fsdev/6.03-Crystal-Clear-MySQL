# 12.9 EXISTS and NOT EXISTS with Subqueries

## 1. Introduction

`EXISTS` and `NOT EXISTS` are operators used with subqueries in MySQL.

They are used to check whether the inner query returns at least one row.

Unlike `IN`, `ANY`, and `ALL`, `EXISTS` does not compare a particular column value from the outer query with values returned by the inner query.

Instead, it checks whether the inner query produces any rows.

- `EXISTS` returns TRUE when the subquery returns at least one row.
- `NOT EXISTS` returns TRUE when the subquery returns no rows.

In simple words:

- **EXISTS = At least one row exists.**
- **NOT EXISTS = No row exists.**

These operators are especially useful when checking whether related records exist in another table.

For example:

- Find departments that have employees.
- Find departments that do not have employees.
- Find employees whose department exists.
- Find employees who do not have a matching department.
- Find employees who have another employee earning a higher salary.

## 2. Syntax of EXISTS

```sql
SELECT column_names
FROM table_name
WHERE EXISTS
      (SELECT column_name
       FROM another_table
       WHERE condition);
```

The inner query is written inside parentheses after `EXISTS`.

If the inner query returns one or more rows, the EXISTS condition becomes TRUE.

If the inner query returns no rows, the EXISTS condition becomes FALSE.

## 3. Syntax of NOT EXISTS

```sql
SELECT column_names
FROM table_name
WHERE NOT EXISTS
      (SELECT column_name
       FROM another_table
       WHERE condition);
```

`NOT EXISTS` performs the opposite check.

- If the inner query returns at least one row, NOT EXISTS is FALSE.
- If the inner query returns no rows, NOT EXISTS is TRUE.

## 4. Understanding EXISTS with a Simple Example

Consider the following query:

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE EXISTS
      (SELECT EMP_ID
       FROM EMP
       WHERE EMP.DEPT_ID = DEPT.DEPT_ID);
```

### Understand the Requirement

Display departments that have at least one employee.

### Step 1: Outer Query

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT;
```

The outer query reads department records from the DEPT table.

### Step 2: Inner Query

```sql
SELECT EMP_ID
FROM EMP
WHERE EMP.DEPT_ID = DEPT.DEPT_ID;
```

The inner query checks whether an employee exists for the current department.

Notice that the inner query refers to:

```sql
DEPT.DEPT_ID
```

This column belongs to the outer query.

The inner query uses the current department's ID to check matching employee records.

This type of subquery is called a **correlated subquery** because it depends on a value from the outer query.

We will study correlated subqueries in detail separately.

### Step 3: Understand the EXISTS Check

For each department, MySQL checks whether the inner query finds at least one matching employee.

| DEPT_ID | DEPT_NAME | Matching Employees Exist? | EXISTS Result |
|---:|---|---|---|
| 20 | Admin | No | FALSE |
| 21 | Marketing | Yes | TRUE |
| 22 | Shipping | Yes | TRUE |
| 23 | IT | Yes | TRUE |
| 24 | Sales | Yes | TRUE |
| 25 | Executive | Yes | TRUE |
| 110 | Acc | Yes | TRUE |
| 190 | Contracting | No | FALSE |
| 26 | Admin | No | FALSE |

### Step 4: Final Query

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE EXISTS
      (SELECT EMP_ID
       FROM EMP
       WHERE EMP.DEPT_ID = DEPT.DEPT_ID)
ORDER BY DEPT_ID;
```

### Step 5: Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

### Explanation

The departments 20, 26 and 190 do not have matching employee records.

Therefore, the inner query returns no rows for those departments.

EXISTS evaluates to FALSE for those departments, so they are excluded.

The other six departments have at least one employee, so they are included.

## 5. Understanding NOT EXISTS with a Simple Example

Now use the opposite requirement.

**Requirement:** Display departments that do not have any employees.

### Query

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE NOT EXISTS
      (SELECT EMP_ID
       FROM EMP
       WHERE EMP.DEPT_ID = DEPT.DEPT_ID)
ORDER BY DEPT_ID;
```

### Understand the Inner Query

For every department, the inner query checks whether a matching employee exists.

### Evaluation

| DEPT_ID | DEPT_NAME | Matching Employees Exist? | NOT EXISTS Result |
|---:|---|---|---|
| 20 | Admin | No | TRUE |
| 21 | Marketing | Yes | FALSE |
| 22 | Shipping | Yes | FALSE |
| 23 | IT | Yes | FALSE |
| 24 | Sales | Yes | FALSE |
| 25 | Executive | Yes | FALSE |
| 110 | Acc | Yes | FALSE |
| 190 | Contracting | No | TRUE |
| 26 | Admin | No | TRUE |

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Explanation

Only departments with no matching employee records satisfy NOT EXISTS.

Notice that departments 20 and 26 have the same department name, Admin, but different department IDs.

Both are separate department records.

## 6. Does EXISTS Need to Return a Specific Column?

No.

EXISTS checks whether the subquery returns rows. It does not use the selected column values to determine whether a match exists.

For example, these queries have the same EXISTS behavior:

### Query 1

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE EXISTS
      (SELECT EMP_ID
       FROM EMP
       WHERE EMP.DEPT_ID = DEPT.DEPT_ID);
```

### Query 2

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE EXISTS
      (SELECT *
       FROM EMP
       WHERE EMP.DEPT_ID = DEPT.DEPT_ID);
```

### Query 3

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE EXISTS
      (SELECT 1
       FROM EMP
       WHERE EMP.DEPT_ID = DEPT.DEPT_ID);
```

All three queries check whether at least one matching row exists.

### Why Is SELECT 1 Used?

`SELECT 1` is a common convention in EXISTS subqueries.

It communicates that the query is checking for row existence, not retrieving column values.

The value `1` is not compared with the outer query.

The same principle applies to `SELECT *` and `SELECT EMP_ID` inside EXISTS.

## 7. EXISTS Does Not Count All Matching Rows

EXISTS only checks whether at least one row exists.

It does not return the number of matching records.

### Example

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE EXISTS
      (SELECT 1
       FROM EMP
       WHERE EMP.DEPT_ID = DEPT.DEPT_ID);
```

Department 22 has six employees.

Department 23 has four employees.

Department 24 has three employees.

However, EXISTS only checks whether at least one matching employee exists.

It does not display the employee count.

If we want to count employees, we need `COUNT()` with an appropriate grouping or correlated subquery.

## 8. Finding Employees Whose Department Exists

The EMP table contains the department ID of each employee.

We can use EXISTS to check whether the employee's department is present in DEPT.

### Requirement

Display employees whose department exists in the DEPT table.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP E
WHERE EXISTS
      (SELECT 1
       FROM DEPT D
       WHERE D.DEPT_ID = E.DEPT_ID)
ORDER BY E.EMP_ID;
```

### Explanation

The outer query reads employee records.

For each employee, the inner query checks whether a department with the same department ID exists in DEPT.

For example:

- Akash has DEPT_ID 21.
- The DEPT table contains DEPT_ID 21.
- Therefore, EXISTS is TRUE for Akash.

The same check is performed for every employee.

### Final Output

All 19 employee records are returned because every employee's department ID exists in the DEPT table.

## 9. Finding Employees Whose Department Does Not Exist

Now use NOT EXISTS.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP E
WHERE NOT EXISTS
      (SELECT 1
       FROM DEPT D
       WHERE D.DEPT_ID = E.DEPT_ID)
ORDER BY E.EMP_ID;
```

### Explanation

For each employee, MySQL checks whether a matching department exists.

If a matching department is found, NOT EXISTS becomes FALSE.

If no matching department is found, NOT EXISTS becomes TRUE.

### Final Output

No rows are returned because all 19 employees have department IDs present in DEPT.

## 10. Finding Employees Earning More Than at Least One Other Employee Using EXISTS

EXISTS can also be used with a comparison between two rows of the same table.

### Requirement

Display employees who earn more than at least one other employee.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.SALARY
FROM EMP E1
WHERE EXISTS
      (SELECT 1
       FROM EMP E2
       WHERE E2.SALARY < E1.SALARY)
ORDER BY E1.EMP_ID;
```

### Understand the Aliases

Here, the same EMP table is referenced twice.

- `E1` represents the employee being checked by the outer query.
- `E2` represents employees checked by the inner query.

The inner query searches for at least one employee whose salary is lower than the current outer employee's salary.

### Example Evaluation

Consider Shashi, whose salary is 85000.

The inner query checks whether any employee earns less than 85000.

Many employees satisfy that condition.

Therefore, EXISTS is TRUE for Shashi.

Now consider Jinnath, whose salary is 9500.

No employee earns less than 9500.

Therefore, EXISTS is FALSE for Jinnath.

### Final Output

All employees except Jinnath are returned.

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 5 | John | 18000 |
| 7 | Shashi | 85000 |
| 8 | Andy | 28500 |
| 9 | Daniel | 12000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 12 | Madavan | 25000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 15 | Savitha | 12000 |
| 16 | Mrudul | 19500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |

## 11. Finding Employees Who Earn More Than Every Other Employee

We can use NOT EXISTS to find employees for whom no employee earns a higher salary.

### Requirement

Display the employee or employees earning the highest salary.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.SALARY
FROM EMP E1
WHERE NOT EXISTS
      (SELECT 1
       FROM EMP E2
       WHERE E2.SALARY > E1.SALARY)
ORDER BY E1.EMP_ID;
```

### Explanation

The outer query checks each employee.

The inner query searches for an employee whose salary is greater than the current employee's salary.

- If a higher salary exists, EXISTS would be TRUE and NOT EXISTS would be FALSE.
- If no higher salary exists, NOT EXISTS is TRUE.

Therefore, only the employee or employees with the highest salary are returned.

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 7 | Shashi | 85000 |

### Important

This query also handles ties.

If multiple employees have the same highest salary, all of them are returned because no employee earns more than any of those tied employees.

## 12. EXISTS with Multiple Conditions

The inner query can contain multiple conditions using `AND`, `OR`, `LIKE`, `BETWEEN` and other SQL conditions.

### Example: Departments Having Employees Earning More Than 50000

**Requirement:** Display departments that have at least one employee earning more than 50000.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID
       AND E.SALARY > 50000)
ORDER BY D.DEPT_ID;
```

### Explanation

For each department, the inner query checks two conditions:

1. The employee's department ID must match the current department.
2. The employee's salary must be greater than 50000.

If at least one employee satisfies both conditions, the department is included.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 24 | Sales |
| 110 | Acc |

### Explanation of the Result

- Department 22 has Shashi earning 85000.
- Department 24 has DEEP earning 55000 and Meghana earning 53000.
- Department 110 has Adam earning 53000.

These departments have at least one employee earning more than 50000.

## 13. NOT EXISTS with Multiple Conditions

### Example: Departments Having No Employee Earning More Than 50000

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID
       AND E.SALARY > 50000)
ORDER BY D.DEPT_ID;
```

### Explanation

For each department, the inner query checks whether an employee earning more than 50000 exists.

If such an employee exists, NOT EXISTS is FALSE.

If no such employee exists, NOT EXISTS is TRUE.

Departments without any employee earning more than 50000 are returned.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 21 | Marketing |
| 23 | IT |
| 25 | Executive |
| 26 | Admin |
| 190 | Contracting |

Notice that departments without employees also satisfy NOT EXISTS because they do not have an employee earning more than 50000.

## 14. EXISTS with GROUP BY and HAVING

An EXISTS subquery can contain `GROUP BY` and `HAVING`.

### Requirement

Display departments having more than three employees.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT E.DEPT_ID
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID
       GROUP BY E.DEPT_ID
       HAVING COUNT(*) > 3)
ORDER BY D.DEPT_ID;
```

### Explanation

The inner query:

1. Finds employees belonging to the current department.
2. Groups those employees by department ID.
3. Counts employees in each group.
4. Uses HAVING to retain groups with more than three employees.

If the inner query returns a row, EXISTS becomes TRUE.

### Inner Query Results

| DEPT_ID | COUNT(*) |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 23 | IT |
| 110 | Acc |

## 15. EXISTS with NULL Values

EXISTS checks whether rows are returned. It does not directly test whether a selected column contains NULL.

### Example: Checking Whether a Department Has an Employee

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT E.MANAGER_ID
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID);
```

Even if `MANAGER_ID` contains NULL in a matching employee row, that row still exists.

Therefore, EXISTS can be TRUE.

### Important Difference

These two conditions are not the same:

```sql
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID)
```

This checks whether a matching employee row exists.

```sql
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID
       AND E.MANAGER_ID IS NOT NULL)
```

This checks whether a matching employee row exists with a non-NULL manager ID.

EXISTS checks the rows returned by the inner query, not whether the selected expression itself is non-NULL.

## 16. Difference Between EXISTS and IN

Both EXISTS and IN can be used to check matching records, but their logic is different.

### Query 1: Using IN

Display departments that have employees.

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE DEPT_ID IN (SELECT DEPT_ID
                  FROM EMP)
ORDER BY DEPT_ID;
```

### Query 2: Using EXISTS

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID)
ORDER BY D.DEPT_ID;
```

Both queries return:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

### Main Differences

| IN | EXISTS |
|---|---|
| Checks whether a value matches a value returned by a subquery. | Checks whether the subquery returns at least one row. |
| Commonly used for membership checking. | Commonly used for row-existence checking. |
| The selected values from the subquery are used for matching. | The selected values are not used for the existence test. |
| Can be used with a list of values or a subquery. | Requires a subquery. |
| Can be used with correlated or non-correlated subqueries. | Can be used with correlated or non-correlated subqueries. |

### Important

Do not assume EXISTS is always faster than IN, or that IN is always faster than EXISTS.

MySQL may optimize both queries differently depending on the query structure, indexes, table sizes and execution plan.

Choose the operator that expresses the requirement clearly, then inspect performance when necessary.

## 17. Difference Between EXISTS and JOIN

EXISTS and JOIN can sometimes solve similar problems, but they do not always produce the same number of rows.

### Example 1: Using JOIN

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
ORDER BY D.DEPT_ID, E.EMP_ID;
```

This query returns one row for each matching department-employee combination.

If a department has six employees, that department appears six times.

### Example 2: Using EXISTS

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID)
ORDER BY D.DEPT_ID;
```

This query returns each qualifying department once.

It only checks whether at least one matching employee exists.

### Main Difference

| JOIN | EXISTS |
|---|---|
| Combines matching rows from tables. | Checks whether matching rows exist. |
| Can return multiple rows for one department. | Returns each outer department row once. |
| Useful when columns from both tables are needed. | Useful when only existence is important. |

If we need columns from both tables, JOIN is generally more suitable.

If we only need to check whether matching records exist, EXISTS expresses that requirement directly.

## 18. EXISTS with an Empty Subquery

If the inner query returns no rows:

- EXISTS evaluates to FALSE.
- NOT EXISTS evaluates to TRUE.

### Example: EXISTS

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE EXISTS
      (SELECT 1
       FROM DEPT
       WHERE DEPT_ID = 999);
```

The inner query returns no rows.

Therefore, EXISTS is FALSE for every outer employee.

**Final Output:** No rows returned.

### Example: NOT EXISTS

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE NOT EXISTS
      (SELECT 1
       FROM DEPT
       WHERE DEPT_ID = 999)
ORDER BY EMP_ID;
```

The inner query returns no rows.

Therefore, NOT EXISTS is TRUE for every outer employee.

**Final Output:** All 19 employees are returned.

## 19. Common Mistakes with EXISTS and NOT EXISTS

### Mistake 1: Thinking EXISTS Checks the Selected Value

EXISTS checks whether a row exists.

It does not require the selected column to contain a non-NULL value.

### Mistake 2: Forgetting the Relationship Condition

Incorrect:

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E);
```

If EMP contains at least one row, the inner query is nonempty for every department.

Therefore, every department is returned.

Correct:

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID);
```

The relationship condition connects the inner query to the current department.

### Mistake 3: Confusing EXISTS with COUNT

EXISTS checks whether at least one row exists.

It does not count all matching rows.

Use `COUNT()` when the requirement asks for a number of rows.

### Mistake 4: Thinking NOT EXISTS Means NULL

NOT EXISTS does not mean a column contains NULL.

It means the inner query returns no rows.

### Mistake 5: Assuming EXISTS Always Returns One Row

EXISTS is a TRUE/FALSE condition.

It does not return a row count or the inner query's records.

### Mistake 6: Using an Unrelated Inner Query

If the inner query does not refer to the outer query, it may produce the same existence result for every outer row.

Understand whether the subquery should be correlated or non-correlated.

## 20. Practice Questions

Use only the existing EMP and DEPT tables and their original records.

### Basic Level

1. Display departments that have at least one employee.
2. Display departments that do not have any employees.
3. Display employees whose department exists in DEPT.
4. Display employees whose department does not exist in DEPT.
5. Display departments having at least one employee earning more than 50000.
6. Display departments having no employee earning more than 50000.

### Intermediate Level

7. Display employees earning more than at least one other employee using EXISTS.
8. Display employees earning less than at least one other employee using EXISTS.
9. Display employees earning the highest salary using NOT EXISTS.
10. Display employees earning the lowest salary using NOT EXISTS.
11. Display departments having more than three employees using EXISTS with GROUP BY and HAVING.
12. Display departments having no employee whose JOB_ID begins with A.
13. Display departments having at least one employee whose JOB_ID begins with S.
14. Display employees who have another employee earning the same salary.

### Understanding and Interview Questions

15. What is EXISTS in MySQL?
16. What is NOT EXISTS?
17. What is the difference between EXISTS and NOT EXISTS?
18. Does EXISTS check the selected column value?
19. Why is SELECT 1 commonly used inside EXISTS?
20. Does EXISTS count the matching records?
21. What happens when the inner query returns no rows?
22. What is a correlated subquery?
23. Can EXISTS be used with GROUP BY and HAVING?
24. What is the difference between EXISTS and IN?
25. What is the difference between EXISTS and JOIN?
26. Does EXISTS always perform faster than IN?
27. Can EXISTS work when the inner query returns NULL values?
28. Can NOT EXISTS be used to find unmatched records?

## 21. Summary

### EXISTS

- Checks whether the inner query returns at least one row.
- Returns TRUE when one or more rows exist.
- Returns FALSE when no rows exist.
- Does not compare the selected column value with the outer query.
- Commonly used with correlated subqueries.
- Can be used with GROUP BY, HAVING and other conditions.

### NOT EXISTS

- Checks whether the inner query returns no rows.
- Returns TRUE when no rows exist.
- Returns FALSE when one or more rows exist.
- Commonly used to find unmatched records.

### Important Points to Remember

1. EXISTS means at least one row exists.
2. NOT EXISTS means no matching row exists.
3. EXISTS checks row existence, not the selected column value.
4. SELECT 1 is a common convention inside EXISTS.
5. EXISTS does not count matching records.
6. EXISTS and IN can sometimes produce the same matching results.
7. EXISTS and JOIN can produce different row counts.
8. EXISTS can be used with correlated and non-correlated subqueries.
9. EXISTS can be combined with GROUP BY and HAVING.
10. EXISTS is useful for finding matching records.
11. NOT EXISTS is useful for finding unmatched records.
12. EXISTS evaluates to FALSE for an empty subquery.
13. NOT EXISTS evaluates to TRUE for an empty subquery.

**Main concept:** Use EXISTS when you need to check whether at least one matching row exists. Use NOT EXISTS when you need to check that no matching row exists.
