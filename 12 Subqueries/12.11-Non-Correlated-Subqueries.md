# 12.11 Non-Correlated Subqueries

## 1. Introduction

A subquery is a query written inside another SQL query.

Based on its relationship with the outer query, a subquery can be classified into two important types:

1. **Non-correlated subquery**
2. **Correlated subquery**

A **non-correlated subquery** is a subquery that does not depend on the outer query.

The inner query can be understood and executed independently because it does not refer to columns from the outer query.

In simple words:

- The inner query does not need information from the outer query.
- It can produce its result independently.
- The outer query uses the result returned by the inner query.

### Simple Example

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP);
```

Here:

- The inner query calculates the overall average salary.
- The outer query compares every employee's salary with that average.
- The inner query does not refer to any column from the outer query.

Therefore, this is a non-correlated subquery.

## 2. Syntax of a Non-Correlated Subquery

A non-correlated subquery can be written in different clauses depending on the requirement.

### General Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name operator
      (SELECT column_name
       FROM another_table
       WHERE condition);
```

The inner query is independent of the outer query.

The outer query uses the inner query's result to filter or calculate its final result.

## 3. Understanding How a Non-Correlated Subquery Works

Consider the following query:

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP)
ORDER BY EMP_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

The inner query calculates the average salary of all employees.

### Inner Query Output

| AVG(SALARY) |
|---:|
| 35552.6316 |

The inner query returns one row and one column.

### Step 2: Understand the Outer Query

The outer query receives the average salary value.

Conceptually, the comparison becomes:

```sql
SALARY > 35552.6316
```

It checks every employee's salary against the calculated average.

### Step 3: Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 17 | Pankaj | 39500 |

### Explanation

The overall average salary is approximately 35552.63.

Only employees earning more than this value are returned.

The inner query does not depend on the current employee being processed by the outer query.

Therefore, it is a non-correlated subquery.

## 4. Non-Correlated Single-Row Subquery

A non-correlated subquery can return one row and one column.

Such a subquery is commonly used with scalar comparison operators.

### Requirement

Display the employee or employees earning the highest salary.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY =
      (SELECT MAX(SALARY)
       FROM EMP);
```

### Step 1: Inner Query

```sql
SELECT MAX(SALARY)
FROM EMP;
```

### Inner Query Output

| MAX(SALARY) |
|---:|
| 85000 |

The inner query returns one value: 85000.

### Step 2: Outer Query

The outer query checks:

```sql
SALARY = 85000
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 7 | Shashi | 85000 |

### Explanation

The inner query independently calculates the maximum salary.

The outer query finds employees whose salary equals that value.

This is a non-correlated, single-row, single-column subquery.

## 5. Non-Correlated Multiple-Row Subquery Using IN

A non-correlated subquery can also return multiple rows.

### Requirement

Display employees who belong to departments named IT, Shipping or Acc.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc'))
ORDER BY EMP_ID;
```

### Step 1: Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc');
```

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

The inner query returns three rows and one column.

It does not refer to the outer EMP query.

### Step 2: Outer Query

The outer query checks whether each employee's department ID is present in the inner query result.

The condition is equivalent to:

```sql
DEPT_ID IN (22, 23, 110)
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 9 | Daniel | 23 |
| 10 | Adam | 110 |
| 12 | Madavan | 23 |
| 13 | Braven | 22 |
| 14 | Mamatha | 23 |
| 16 | Mrudul | 23 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

### Explanation

The inner query independently retrieves department IDs for the specified department names.

The outer query uses those department IDs to filter employees.

No outer-query column is referenced inside the inner query.

Therefore, this is a non-correlated, multiple-row subquery.

## 6. Non-Correlated Subquery Using NOT IN

`NOT IN` can be used when the requirement is to exclude values returned by an independent subquery.

### Requirement

Display departments that do not have any employees.

### Query

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
      (SELECT DEPT_ID
       FROM EMP)
ORDER BY DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT DEPT_ID
FROM EMP;
```

The inner query retrieves department IDs from the EMP table.

The distinct department IDs represented in its result are:

| DEPT_ID |
|---:|
| 21 |
| 22 |
| 23 |
| 24 |
| 25 |
| 110 |

### Step 2: Outer Query

The outer query excludes departments whose IDs appear in the inner query result.

Conceptually, the condition becomes:

```sql
DEPT_ID NOT IN (21, 22, 23, 24, 25, 110)
```

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Explanation

These three departments do not have matching employees.

The inner query does not depend on the outer DEPT query.

Therefore, it is a non-correlated subquery.

**NULL caution:** `NOT IN` can behave unexpectedly if its subquery result contains NULL. Check the possible NULL values before using it.

## 7. Non-Correlated Subquery Using ANY

A non-correlated subquery can be used with `ANY`.

`ANY` checks whether the comparison is TRUE for at least one value returned by the inner query.

### Requirement

Display employees earning more than at least one employee belonging to department 23.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ANY
      (SELECT SALARY
       FROM EMP
       WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Step 1: Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Step 2: Understand ANY

The condition is:

```sql
SALARY > ANY (12000, 25000, 46000, 19500)
```

This means the employee's salary must be greater than at least one of these values.

Because the smallest value is 12000, a salary greater than 12000 satisfies the condition.

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 5 | John | 18000 |
| 7 | Shashi | 85000 |
| 8 | Andy | 28500 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 12 | Madavan | 25000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 16 | Mrudul | 19500 |
| 17 | Pankaj | 39500 |
| 18 | Janardhan | 29500 |
| 19 | Sardhar | 29500 |

Jinnath (9500), Daniel (12000) and Savitha (12000) are excluded because their salaries are not greater than any of the inner query values.

## 8. Non-Correlated Subquery Using ALL

`ALL` checks whether the comparison is TRUE for every value returned by the inner query.

### Requirement

Display employees earning more than every employee belonging to department 23.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY > ALL
      (SELECT SALARY
       FROM EMP
       WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Step 1: Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

### Inner Query Output

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Step 2: Understand ALL

The condition is:

```sql
SALARY > ALL (12000, 25000, 46000, 19500)
```

The employee's salary must be greater than every value.

Therefore, the salary must be greater than the maximum value, 46000.

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 3 | DEEP | 55000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |

### Explanation

Only these four employees earn more than 46000.

The inner query is independent of the outer query, so this is a non-correlated subquery.

## 9. Non-Correlated Subquery Using EXISTS

EXISTS checks whether its inner query returns at least one row.

A non-correlated EXISTS subquery does not refer to the outer query.

### Requirement

Display employees if at least one employee earns more than 80000.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE EXISTS
      (SELECT 1
       FROM EMP
       WHERE SALARY > 80000)
ORDER BY EMP_ID;
```

### Step 1: Inner Query

```sql
SELECT 1
FROM EMP
WHERE SALARY > 80000;
```

### Inner Query Result

The inner query finds Shashi, whose salary is 85000.

Therefore, it returns at least one row.

### Step 2: Understand EXISTS

Because the inner query returns a row, EXISTS is TRUE.

The inner query does not refer to any outer employee's column.

Therefore, the same existence condition applies to every row being considered by the outer query.

### Final Output

All 19 employee records are returned.

### Important Observation

This query does not check whether each outer employee earns more than 80000.

It only checks whether at least one employee in the EMP table earns more than 80000.

Since that condition is TRUE, every outer employee satisfies EXISTS.

This is an important distinction between non-correlated and correlated EXISTS subqueries.

## 10. Non-Correlated Subquery Using NOT EXISTS

`NOT EXISTS` checks whether the inner query returns no rows.

### Requirement

Display employees if no employee earns more than 90000.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE NOT EXISTS
      (SELECT 1
       FROM EMP
       WHERE SALARY > 90000)
ORDER BY EMP_ID;
```

### Step 1: Inner Query

```sql
SELECT 1
FROM EMP
WHERE SALARY > 90000;
```

No employee earns more than 90000.

Therefore, the inner query returns no rows.

### Step 2: Understand NOT EXISTS

Because the inner query returns no rows:

```sql
NOT EXISTS = TRUE
```

The condition is TRUE for every outer employee.

### Final Output

All 19 employee records are returned.

### Important

If even one employee earned more than 90000, the inner query would return a row and NOT EXISTS would become FALSE for every outer employee.

## 11. Non-Correlated Subquery with GROUP BY and HAVING

A non-correlated subquery can be used inside a grouped query.

### Requirement

Display departments whose average salary is greater than the overall average salary of all employees.

### Query

```sql
SELECT DEPT_ID, AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
       (SELECT AVG(SALARY)
        FROM EMP)
ORDER BY DEPT_ID;
```

### Step 1: Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

### Inner Query Output

| AVG(SALARY) |
|---:|
| 35552.6316 |

The inner query calculates the overall average salary independently.

### Step 2: Outer Query

The outer query groups employees by department and calculates the average salary of each department.

The HAVING condition compares each department's average salary with the overall average.

Conceptually:

```sql
HAVING AVG(SALARY) > 35552.6316
```

### Department Average Results

| DEPT_ID | AVG(SALARY) |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Explanation

Only departments 22 and 24 have average salaries greater than the overall average salary.

The inner query does not depend on the current department group.

Therefore, it is non-correlated.

## 12. Non-Correlated Subquery in the FROM Clause

A non-correlated subquery can also be written in the FROM clause.

A subquery used in the FROM clause is called a **derived table**.

In MySQL, a derived table must have a table alias.

### Requirement

Display each department's employee count.

### Query

```sql
SELECT D.DEPT_ID, D.DEPT_NAME, X.EMP_COUNT
FROM DEPT D
INNER JOIN
     (SELECT DEPT_ID, COUNT(*) AS EMP_COUNT
      FROM EMP
      GROUP BY DEPT_ID) X
ON D.DEPT_ID = X.DEPT_ID
ORDER BY D.DEPT_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT DEPT_ID, COUNT(*) AS EMP_COUNT
FROM EMP
GROUP BY DEPT_ID;
```

The inner query groups employees by department ID and calculates the employee count for each department.

### Inner Query Output

| DEPT_ID | EMP_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 25 | 1 |
| 110 | 4 |

### Step 2: Understand the Alias

The derived table is given the alias:

```sql
X
```

The outer query can access its columns using:

- `X.DEPT_ID`
- `X.EMP_COUNT`

### Step 3: Understand the JOIN

The outer query joins the derived table with DEPT using the department ID.

This allows the department name to be displayed along with the employee count.

### Final Output

| DEPT_ID | DEPT_NAME | EMP_COUNT |
|---:|---|---:|
| 21 | Marketing | 1 |
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 25 | Executive | 1 |
| 110 | Acc | 4 |

### Important

The inner query calculates its grouped result independently of the outer query.

It does not refer to `D.DEPT_ID`.

Therefore, the derived table is non-correlated.

## 13. How to Identify a Non-Correlated Subquery

To identify whether a subquery is non-correlated, examine the inner query carefully.

### Example 1

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP);
```

The inner query does not refer to any outer query column.

**Result:** Non-correlated subquery.

### Example 2

```sql
SELECT D.DEPT_ID, D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
      (SELECT 1
       FROM EMP E
       WHERE E.DEPT_ID = D.DEPT_ID);
```

The inner query refers to:

```sql
D.DEPT_ID
```

This column belongs to the outer query.

**Result:** Correlated subquery, not a non-correlated subquery.

### Example 3

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE SALARY >
      (SELECT MAX(SALARY)
       FROM EMP);
```

The inner query independently calculates the maximum salary.

**Result:** Non-correlated subquery.

### Identification Rule

Ask this question:

**Does the inner query refer to a column from the outer query?**

- If NO, it is non-correlated.
- If YES, it is correlated.

## 14. Non-Correlated vs Correlated Subqueries

| Feature | Non-Correlated Subquery | Correlated Subquery |
|---|---|---|
| Dependency | Independent of outer query | Depends on outer query |
| Outer column reference | Does not refer to outer query columns | Refers to one or more outer query columns |
| Inner query result | Can be determined independently | Depends on the current outer row or group |
| Evaluation concept | Independent result; optimizer may transform execution | Conceptually evaluated with reference to outer rows |
| Common use | Compare against an overall average or maximum | Find matching records for each outer row |
| Example | Overall average salary | Employees earning more than their department's average |

### Non-Correlated Example

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP);
```

The inner query calculates the overall average salary.

### Correlated Example

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.SALARY
FROM EMP E1
WHERE E1.SALARY >
      (SELECT AVG(E2.SALARY)
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID);
```

The inner query uses `E1.DEPT_ID` from the outer query.

It calculates the average salary for the current employee's department.

Therefore, it is correlated.

## 15. Does a Non-Correlated Subquery Always Execute Only Once?

A non-correlated subquery does not depend on the outer query.

Its result can therefore be determined independently.

However, it is not correct to assume that MySQL must physically execute every non-correlated subquery exactly once.

MySQL's optimizer may transform a query, use a materialized result, or choose another execution strategy depending on the query structure and execution plan.

For learning purposes, understand the logical relationship:

- A non-correlated subquery is independent of the outer query.
- A correlated subquery depends on values from the outer query.
- The actual execution strategy is determined by MySQL's optimizer.

Use `EXPLAIN` to inspect the execution plan when studying query performance.

## 16. Common Mistakes

### Mistake 1: Assuming Every Subquery Is Correlated

Not every inner query depends on the outer query.

Example:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP);
```

This is non-correlated because the inner query does not refer to an outer column.

### Mistake 2: Assuming Non-Correlated Means Single-Row

A non-correlated subquery can return multiple rows.

Example:

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Shipping', 'Acc');
```

This query returns multiple rows but remains independent of the outer query.

### Mistake 3: Confusing IN with EXISTS

`IN` checks whether a value matches a value in the subquery result.

`EXISTS` checks whether the inner query returns at least one row.

Both can be used with non-correlated subqueries.

### Mistake 4: Assuming EXISTS Always Checks the Current Outer Row

Consider:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE EXISTS
      (SELECT 1
       FROM EMP
       WHERE SALARY > 80000);
```

This does not check the salary of each outer employee.

It checks whether any employee in the EMP table earns more than 80000.

To check the current employee's department or another outer-row value, the inner query needs an appropriate outer-column reference.

### Mistake 5: Forgetting the Scalar Subquery Rule

A scalar comparison such as:

```sql
SALARY > (subquery)
```

requires the subquery to return one column and at most one row.

If it returns multiple rows, MySQL reports an error.

Use `IN`, `ANY`, `ALL`, or another appropriate construct when multiple rows are expected.

### Mistake 6: Ignoring NULL with NOT IN

If the inner query returns NULL, `NOT IN` can produce UNKNOWN instead of TRUE for comparisons that might otherwise appear to match no value.

Check NULL behavior before using `NOT IN`.

## 17. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display employees earning more than the overall average salary.
2. Display the employee or employees earning the highest salary.
3. Display the employee or employees earning the lowest salary.
4. Display employees belonging to departments named IT, Shipping or Acc.
5. Display departments that do not have any employees.
6. Display employees earning more than every employee in department 23.
7. Display employees earning more than at least one employee in department 23.

### Intermediate Level

8. Display departments whose average salary is greater than the overall average salary.
9. Display departments having more than three employees using a non-correlated derived table.
10. Use a non-correlated EXISTS subquery to check whether any employee earns more than 80000.
11. Use a non-correlated NOT EXISTS subquery to check whether no employee earns more than 90000.
12. Display employees whose department IDs belong to departments with LOC_ID greater than 2300.
13. Rewrite a suitable non-correlated IN query using EXISTS and compare the results.

### Interview and Concept Questions

14. What is a non-correlated subquery?
15. How is a non-correlated subquery different from a correlated subquery?
16. Can a non-correlated subquery return multiple rows?
17. Can a non-correlated subquery return multiple columns?
18. Can a non-correlated subquery be used with IN?
19. Can a non-correlated subquery be used with EXISTS?
20. Can a non-correlated subquery be used with ANY and ALL?
21. Can a non-correlated subquery be used in the FROM clause?
22. What is a derived table?
23. Why does a derived table need an alias in MySQL?
24. Does a non-correlated subquery always execute physically only once?
25. How can we identify whether a subquery is correlated or non-correlated?

## 18. Summary

### Non-Correlated Subquery

- Does not depend on the outer query.
- Does not refer to outer-query columns.
- Can be understood independently.
- Can return one row or multiple rows.
- Can return one column or multiple columns.
- Can be used with comparison operators, IN, NOT IN, ANY, ALL, EXISTS and NOT EXISTS.
- Can be used in different query clauses, including WHERE, HAVING and FROM.
- A subquery in FROM is called a derived table and requires an alias in MySQL.

### Important Points to Remember

1. A non-correlated subquery is independent of the outer query.
2. Its inner query does not refer to outer-query columns.
3. It can return a single row or multiple rows.
4. It can return a single column or multiple columns.
5. The outer query uses its result according to the comparison operator.
6. A non-correlated EXISTS subquery checks an independent existence condition.
7. A derived table is a subquery used in the FROM clause.
8. MySQL's optimizer determines the actual execution strategy.
9. Do not confuse non-correlated subqueries with single-row subqueries.
10. The presence or absence of an outer-column reference determines whether a subquery is correlated.

**Main concept:** A non-correlated subquery works independently of the outer query. The outer query uses the result produced by the inner query without supplying values to it.
