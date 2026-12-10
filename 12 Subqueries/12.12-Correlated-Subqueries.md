# 12.12 Correlated Subqueries

## 1. Introduction

A subquery is a query written inside another SQL query.

Based on its relationship with the outer query, subqueries are classified into two important types:

1. Non-correlated subquery
2. Correlated subquery

A **correlated subquery** is a subquery that depends on the outer query.

The inner query refers to one or more columns from the outer query.

Because of this dependency, the inner query cannot be understood independently in the same way as a non-correlated subquery.

In simple words:

- The outer query provides a value to the inner query.
- The inner query uses that value to perform its calculation or filtering.
- The inner query's result depends on the current outer row.
- The outer query uses the result to decide whether that row should be included.

### Simple Example

Display employees earning more than the average salary of their own department.

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

Here:

- `E1` represents the outer query's EMP table reference.
- `E2` represents the inner query's EMP table reference.
- `E1.DEPT_ID` is an outer-query column.
- The inner query uses that department ID to calculate the average salary for the current employee's department.

Therefore, this is a correlated subquery.

## 2. Syntax of a Correlated Subquery

```sql
SELECT outer_columns
FROM outer_table outer_alias
WHERE outer_condition
      (SELECT inner_columns
       FROM inner_table inner_alias
       WHERE inner_alias.column = outer_alias.column);
```

The important part is the reference to an outer-query column inside the inner query.

For example:

```sql
WHERE E2.DEPT_ID = E1.DEPT_ID
```

`E1.DEPT_ID` belongs to the outer query, while `E2.DEPT_ID` belongs to the inner query.

This relationship makes the subquery correlated.

## 3. Why Are Aliases Important in Correlated Subqueries?

When the same table is used in both the outer and inner queries, aliases help distinguish the two references.

Consider:

```sql
SELECT E1.EMP_ID, E1.F_NAME
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

The EMP table is referenced twice.

| Alias | Represents | Purpose |
|---|---|---|
| E1 | Outer query's EMP reference | Identifies the employee being checked |
| E2 | Inner query's EMP reference | Finds employees in the same department |

The condition:

```sql
E2.DEPT_ID = E1.DEPT_ID
```

connects the inner query with the current outer employee.

Without understanding these aliases, correlated subqueries can be difficult to read.

Aliases are not mandatory in every correlated subquery, but they are especially useful when the same table is referenced more than once.

## 4. How Does a Correlated Subquery Work?

Consider the following requirement:

**Display employees earning more than the average salary of their own department.**

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID)
ORDER BY E1.EMP_ID;
```

### Step 1: Understand the Outer Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1;
```

The outer query considers employee records from EMP.

For each employee, it supplies the current employee's department ID to the inner query.

### Step 2: Understand the Inner Query

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query calculates the average salary of employees belonging to the department of the current outer employee.

The important condition is:

```sql
E2.DEPT_ID = E1.DEPT_ID
```

`E1.DEPT_ID` comes from the outer query.

Therefore, the inner query depends on the outer query.

### Step 3: Understand the Department-Wise Calculation

The department averages are:

| DEPT_ID | Employee Count | Average Salary |
|---:|---:|---:|
| 21 | 1 | 34000 |
| 22 | 6 | 45500 |
| 23 | 4 | 25625 |
| 24 | 3 | 40000 |
| 25 | 1 | 18000 |
| 110 | 4 | 32000 |

For each outer employee, the inner query calculates or obtains the average salary for that employee's department.

### Step 4: Understand the Comparison

For example:

- Akash belongs to department 21. His salary is 34000 and his department average is 34000. He does not satisfy `>`.
- Shashi belongs to department 22. His salary is 85000 and his department average is 45500. He satisfies `>`.
- Mamatha belongs to department 23. Her salary is 46000 and her department average is 25625. She satisfies `>`.
- DEEP belongs to department 24. His salary is 55000 and his department average is 40000. He satisfies `>`.
- Adam belongs to department 110. His salary is 53000 and his department average is 32000. He satisfies `>`.

### Step 5: Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Explanation

Only five employees earn more than their respective department averages.

The comparison is department-specific, not based on the overall average salary.

## 5. Correlated Subquery vs Non-Correlated Subquery

Understanding this difference is essential.

### Non-Correlated Example

Display employees earning more than the overall average salary.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP);
```

The inner query calculates one overall average.

It does not refer to any outer-query column.

Therefore, it is non-correlated.

### Correlated Example

Display employees earning more than their own department's average salary.

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.SALARY, E1.DEPT_ID
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

The inner query refers to `E1.DEPT_ID`, which belongs to the outer query.

Therefore, it is correlated.

### Main Difference

| Feature | Non-Correlated | Correlated |
|---|---|---|
| Dependency | Independent of outer query | Depends on outer query |
| Outer-column reference inside inner query | No | Yes |
| Inner query result | Can be determined independently | Depends on the current outer row or group |
| Typical use | Overall average salary | Department-wise average salary |
| Example | Compare salary with overall average | Compare salary with employee's department average |

## 6. Correlated Subquery Using EXISTS

EXISTS can be used with correlated subqueries.

This is useful when we want to check whether a related record exists for the current outer row.

### Requirement

Display departments that have at least one employee.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID)
ORDER BY D.DEPT_ID;
```

### Step 1: Outer Query

The outer query reads department records from DEPT.

### Step 2: Inner Query

```sql
SELECT 1
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

For each department, the inner query checks whether an employee exists with the same department ID.

The reference `D.DEPT_ID` belongs to the outer query.

Therefore, the subquery is correlated.

### Step 3: EXISTS Evaluation

If the inner query returns at least one row, EXISTS is TRUE.

If the inner query returns no rows, EXISTS is FALSE.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

Departments 20, 26 and 190 are excluded because they have no matching employees.

## 7. Correlated Subquery Using NOT EXISTS

NOT EXISTS checks whether no matching row exists for the current outer row.

### Requirement

Display departments that do not have any employees.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID)
ORDER BY D.DEPT_ID;
```

### Explanation

For every department, the inner query searches for matching employee records.

- If a matching employee exists, NOT EXISTS is FALSE.
- If no matching employee exists, NOT EXISTS is TRUE.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Important

This is a common use of correlated NOT EXISTS.

It is useful for finding records in one table that have no matching records in another table.

## 8. Finding Employees Earning More Than Their Department's Minimum Salary

### Requirement

Display employees earning more than the minimum salary in their own department.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY >
      (SELECT MIN(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID)
ORDER BY E1.EMP_ID;
```

### Inner Query

```sql
SELECT MIN(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query calculates the minimum salary for the department of the current outer employee.

### Department Minimum Salaries

| DEPT_ID | Minimum Salary |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 3 | DEEP | 24 | 55000 |
| 4 | Ashwin | 110 | 36000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 12 | Madavan | 23 | 25000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |
| 16 | Mrudul | 23 | 19500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 19 | Sardhar | 110 | 29500 |

### Explanation

Employees earning exactly their department's minimum salary are excluded.

For example:

- Akash earns 34000, which is the minimum salary in department 21.
- John earns 18000, which is the minimum salary in department 25.
- Savitha earns 12000, which is the minimum salary in department 24.
- Jinnath earns 9500, which is the minimum salary in department 110.

The condition uses `>` rather than `>=`, so these employees are not returned.

## 9. Finding Employees Earning Less Than Their Department's Maximum Salary

### Requirement

Display employees whose salary is less than the maximum salary in their own department.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY <
      (SELECT MAX(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID)
ORDER BY E1.EMP_ID;
```

### Inner Query

```sql
SELECT MAX(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query finds the maximum salary for the current employee's department.

### Department Maximum Salaries

| DEPT_ID | Maximum Salary |
|---:|---:|
| 21 | 34000 |
| 22 | 85000 |
| 23 | 46000 |
| 24 | 55000 |
| 25 | 18000 |
| 110 | 53000 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 8 | Andy | 22 | 28500 |
| 9 | Daniel | 23 | 12000 |
| 12 | Madavan | 23 | 25000 |
| 13 | Braven | 22 | 45500 |
| 15 | Savitha | 24 | 12000 |
| 16 | Mrudul | 23 | 19500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

Employees earning the maximum salary in their respective departments are excluded.

## 10. Finding the Highest-Paid Employee in Each Department

A correlated subquery can find the maximum salary in each department.

### Requirement

Display the employee or employees earning the highest salary in their respective departments.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY =
      (SELECT MAX(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID)
ORDER BY E1.DEPT_ID, E1.EMP_ID;
```

### Step 1: Inner Query

```sql
SELECT MAX(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

For every outer employee, the inner query calculates the maximum salary in that employee's department.

### Step 2: Comparison

The outer query checks whether the current employee's salary equals that department's maximum salary.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 7 | Shashi | 22 | 85000 |
| 14 | Mamatha | 23 | 46000 |
| 3 | DEEP | 24 | 55000 |
| 5 | John | 25 | 18000 |
| 10 | Adam | 110 | 53000 |

### Explanation

The query returns one highest-paid employee from each department represented in EMP.

If two or more employees share the highest salary in a department, all tied employees are returned.

Departments without employees do not appear because there is no employee row to return.

## 11. Finding the Lowest-Paid Employee in Each Department

The same logic can be applied using `MIN()`.

### Requirement

Display the employee or employees earning the lowest salary in their respective departments.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY =
      (SELECT MIN(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID)
ORDER BY E1.DEPT_ID, E1.EMP_ID;
```

### Inner Query

```sql
SELECT MIN(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query calculates the minimum salary for each current outer employee's department.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 8 | Andy | 22 | 28500 |
| 9 | Daniel | 23 | 12000 |
| 15 | Savitha | 24 | 12000 |
| 5 | John | 25 | 18000 |
| 20 | Jinnath | 110 | 9500 |

## 12. Finding Employees Having the Same Salary as Another Employee in Their Department

A correlated subquery can compare the current employee's salary with other employees in the same department.

### Requirement

Display employees who have at least one other employee earning the same salary in their department.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE EXISTS
      (SELECT 1
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID
       AND E2.SALARY = E1.SALARY
       AND E2.EMP_ID <> E1.EMP_ID)
ORDER BY E1.EMP_ID;
```

### Explanation

The inner query checks three conditions:

1. Both employees belong to the same department.
2. Both employees have the same salary.
3. Their employee IDs must be different.

The third condition prevents the current employee from matching themselves.

### Final Output

No rows are returned.

### Why?

In the original EMP records, there are employees with equal salaries, but none of those equal-salary pairs belong to the same department.

Therefore, no employee satisfies all three conditions.

This is an example of why we must verify the actual records instead of assuming that a query will return matching rows.

## 13. Correlated Subquery with COUNT()

Correlated subqueries can use aggregate functions such as COUNT.

### Requirement

Display departments having more than three employees.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE
      (SELECT COUNT(*)
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID) > 3
ORDER BY D.DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT COUNT(*)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

The inner query counts employees belonging to the current outer department.

### Step 2: Department-Wise Count

| DEPT_ID | Employee Count |
|---:|---:|
| 20 | 0 |
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 26 | 0 |
| 110 | 4 |
| 190 | 0 |

### Step 3: Comparison

The outer query checks:

```sql
COUNT(*) > 3
```

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 23 | IT |
| 110 | Acc |

### Important

The inner query is correlated because it uses `D.DEPT_ID` from the outer query.

## 14. Correlated Subquery in the SELECT List

A correlated subquery can also be used in the SELECT list.

This is useful when we want to display a calculated value for each outer row.

### Requirement

Display each department along with its employee count.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       (SELECT COUNT(*)
        FROM EMP E
        WHERE E.DEPT_ID = D.DEPT_ID) AS EMP_COUNT
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Explanation

The outer query reads department records.

For each department, the inner query counts the employees belonging to that department.

The result of the inner query is displayed as `EMP_COUNT`.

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

### Important

A scalar subquery in the SELECT list must return one column and at most one row for each outer row.

Here, `COUNT(*)` returns exactly one row for each department, including departments with no matching employees. Their count is zero.

## 15. Correlated Subquery with a Department-Wise Condition

A correlated subquery can combine multiple conditions.

### Requirement

Display employees whose salary is greater than 40000 and greater than their own department's average salary.

### Query

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY > 40000
AND E1.SALARY >
    (SELECT AVG(E2.SALARY)
     FROM EMP E2
     WHERE E2.DEPT_ID = E1.DEPT_ID)
ORDER BY E1.EMP_ID;
```

### Explanation

The outer query applies two conditions:

1. Salary must be greater than 40000.
2. Salary must also be greater than the average salary of the employee's own department.

The second condition uses a correlated subquery.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

All five employees satisfy both conditions.

## 16. Correlated Subquery with a Different Table

The outer and inner queries do not need to use the same table.

A correlated subquery can reference another table in the inner query.

### Requirement

Display departments that have at least one employee earning more than 50000.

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

- The outer query reads DEPT.
- The inner query reads EMP.
- The inner query uses `D.DEPT_ID` from the outer query.
- It checks whether an employee in that department earns more than 50000.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 24 | Sales |
| 110 | Acc |

### Important

A correlated subquery can refer to a column from the outer query even when the inner and outer queries use different tables.

## 17. Correlated Subquery with GROUP BY and HAVING

Correlated subqueries can also be used with grouped calculations.

### Requirement

Display departments whose employee count is greater than the number of employees in department 21.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE
      (SELECT COUNT(*)
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID)
      >
      (SELECT COUNT(*)
       FROM EMP
       WHERE DEPT_ID = 21)
ORDER BY D.DEPT_ID;
```

### Understand the First Subquery

```sql
SELECT COUNT(*)
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

This is correlated because it refers to the current outer department.

### Understand the Second Subquery

```sql
SELECT COUNT(*)
FROM EMP
WHERE DEPT_ID = 21;
```

This is non-correlated because it does not refer to the outer query.

It independently calculates the employee count in department 21.

### Inner Query Result

The second subquery returns:

| COUNT(*) |
|---:|
| 1 |

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 110 | Acc |

### Important Observation

A single SQL statement can contain both correlated and non-correlated subqueries.

The classification applies to each subquery individually.

## 18. Correlated Subquery with NULL Values

Correlated subqueries can also encounter NULL values.

For example, consider the following condition:

```sql
E2.MANAGER_ID = E1.MANAGER_ID
```

If either side is NULL, the equality comparison does not evaluate to TRUE.

It evaluates to UNKNOWN.

If the requirement is to find matching NULL values, ordinary equality is not sufficient.

MySQL provides the NULL-safe equality operator:

```sql
<=>
```

### Example

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.MANAGER_ID
FROM EMP E1
WHERE EXISTS
      (SELECT 1
       FROM EMP E2
       WHERE E2.MANAGER_ID <=> E1.MANAGER_ID
       AND E2.EMP_ID <> E1.EMP_ID);
```

### Explanation

The `<=>` operator performs NULL-safe equality comparison.

- Two equal non-NULL values match.
- Two NULL values also match.
- NULL and a non-NULL value do not match.

The employee ID condition prevents the current employee from matching themselves.

This query checks whether another employee has the same manager ID, including the case where both manager IDs are NULL.

## 19. Logical Evaluation and Actual Execution

To understand correlated subqueries, it is useful to think about their logical relationship with the outer query.

Consider:

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.SALARY
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

Conceptually:

1. The outer query considers an employee.
2. The current employee's department ID is used by the inner query.
3. The inner query calculates the department's average salary.
4. The outer query compares the employee's salary with that average.
5. The condition determines whether the employee is included.
6. The process is logically applied to the other outer rows.

### Important Performance Note

This is a logical way to understand a correlated subquery.

It does not mean MySQL must physically execute the inner query separately for every outer row.

The MySQL optimizer may transform or optimize correlated subqueries depending on the query structure, indexes and execution plan.

Use `EXPLAIN` to inspect how MySQL plans to execute a query.

## 20. Common Mistakes in Correlated Subqueries

### Mistake 1: Forgetting the Outer-Query Reference

Consider:

```sql
SELECT E1.EMP_ID, E1.F_NAME
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2);
```

This is not correlated.

The inner query does not refer to `E1`.

It calculates the overall average salary.

### Mistake 2: Using the Wrong Alias

Incorrect:

```sql
SELECT E1.EMP_ID, E1.F_NAME
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E1.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

The inner aggregate should use the inner table reference `E2`, not the outer reference `E1`.

Correct:

```sql
SELECT E1.EMP_ID, E1.F_NAME
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

### Mistake 3: Forgetting the Relationship Condition

Incorrect:

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E);
```

This inner query does not connect EMP to the current department.

If EMP contains at least one row, EXISTS is TRUE for every department.

Correct:

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID);
```

### Mistake 4: Confusing Overall Average with Department Average

Overall average:

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Department average:

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The second query uses the outer employee's department ID.

They answer different questions.

### Mistake 5: Assuming Every Correlated Subquery Must Use EXISTS

Correlated subqueries can be used with:

- Scalar comparison operators.
- EXISTS.
- NOT EXISTS.
- Other suitable subquery expressions.

Choose the construct based on the requirement.

### Mistake 6: Assuming a Correlated Subquery Always Runs Once Per Row

The logical dependency is important, but the physical execution plan is chosen by MySQL's optimizer.

Do not confuse the logical explanation with the actual execution strategy.

## 21. Correlated Subquery vs JOIN

Some correlated subqueries can be rewritten using JOINs.

However, the two approaches express different query structures.

### Using a Correlated Subquery

Display employees earning more than their department's average salary.

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.SALARY
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID)
ORDER BY E1.EMP_ID;
```

### Using a JOIN with a Derived Table

```sql
SELECT E.EMP_ID, E.F_NAME, E.DEPT_ID, E.SALARY
FROM EMP E
INNER JOIN
     (SELECT DEPT_ID, AVG(SALARY) AS AVG_SALARY
      FROM EMP
      GROUP BY DEPT_ID) D
ON E.DEPT_ID = D.DEPT_ID
WHERE E.SALARY > D.AVG_SALARY
ORDER BY E.EMP_ID;
```

### Explanation

The derived table calculates the average salary for each department.

The outer query joins employees with those department averages.

Then it compares each employee's salary with the corresponding average.

Both queries return the same five employees:

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

### Main Difference

| Correlated Subquery | JOIN with Derived Table |
|---|---|
| Inner query refers to an outer-query column. | A derived table calculates results independently. |
| Expresses a row-dependent condition. | Combines the outer rows with calculated results. |
| Useful for existence and comparison checks. | Useful when combining columns from multiple result sets. |

Neither approach is automatically faster in every situation. Compare execution plans when performance matters.

## 22. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display employees earning more than their department's average salary.
2. Display employees earning less than their department's average salary.
3. Display employees earning the maximum salary in each department.
4. Display employees earning the minimum salary in each department.
5. Display departments having at least one employee.
6. Display departments that do not have any employees.
7. Display employees earning more than their department's minimum salary.
8. Display employees earning less than their department's maximum salary.

### Intermediate Level

9. Display departments having more than three employees using a correlated COUNT subquery.
10. Display departments with their employee counts using a correlated subquery in the SELECT list.
11. Display employees whose salary is greater than 40000 and greater than their department's average.
12. Display employees having another employee with the same salary in their department.
13. Display departments having an employee earning more than 50000.
14. Display departments having no employee earning more than 50000.
15. Compare a correlated department-average query with a JOIN using a derived table.
16. Write a query containing one correlated and one non-correlated subquery.

### Interview and Concept Questions

17. What is a correlated subquery?
18. How is a correlated subquery different from a non-correlated subquery?
19. Why are aliases useful in correlated subqueries?
20. What is an outer-query reference?
21. Can a correlated subquery use EXISTS?
22. Can a correlated subquery use NOT EXISTS?
23. Can aggregate functions be used in correlated subqueries?
24. Can a correlated subquery be used in the SELECT list?
25. Can a correlated subquery use a different table from the outer query?
26. Can one SQL statement contain both correlated and non-correlated subqueries?
27. Does MySQL physically execute every correlated subquery once for each outer row?
28. How can EXPLAIN help analyze a correlated subquery?
29. Can a correlated subquery be rewritten using a JOIN?
30. What happens when a correlated comparison involves NULL?

## 23. Summary

### Correlated Subquery

- Depends on the outer query.
- Refers to one or more outer-query columns.
- Uses outer-row values inside the inner query.
- Can use aggregate functions such as AVG, MAX, MIN and COUNT.
- Can be used with comparison operators.
- Can be used with EXISTS and NOT EXISTS.
- Can be used in the SELECT list and WHERE clause.
- Can involve the same table or different tables.
- Often uses aliases to distinguish outer and inner table references.

### Important Points to Remember

1. An outer-column reference inside the inner query makes the subquery correlated.
2. The inner query depends on the current outer row or group.
3. Aliases make correlated queries easier to understand.
4. Correlated subqueries can calculate department-wise values.
5. EXISTS and NOT EXISTS are commonly used with correlated subqueries.
6. A correlated subquery can use aggregate functions.
7. A correlated subquery can be written in the SELECT list.
8. A query can contain both correlated and non-correlated subqueries.
9. NULL comparisons require special attention.
10. MySQL's optimizer determines the actual execution strategy.
11. Some correlated subqueries can be rewritten using JOINs or derived tables.

**Main concept:** A correlated subquery depends on the outer query because it uses one or more values supplied by the current outer row. This allows SQL to perform row-dependent calculations and existence checks.
