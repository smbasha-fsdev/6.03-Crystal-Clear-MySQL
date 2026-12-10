# 12.14 Subqueries in the WHERE Clause

## 1. Introduction

The WHERE clause is used to filter records based on specified conditions.

A subquery can be written inside the WHERE clause to retrieve a value or set of values that the outer query uses for filtering.

In simple words:

- The inner query retrieves the required value or values.
- The outer query uses those results in its WHERE condition.
- Only records satisfying the condition are returned.

Subqueries in the WHERE clause are commonly used with:

1. Comparison operators
2. IN and NOT IN
3. ANY and SOME
4. ALL
5. EXISTS and NOT EXISTS
6. Scalar subqueries
7. Correlated subqueries
8. Nested subqueries

## 2. Basic Syntax

```sql
SELECT columns
FROM table_name
WHERE column_name operator
      (SELECT column_name
       FROM table_name
       WHERE condition);
```

The subquery is written inside parentheses.

The outer query uses the result of the inner query to filter records.

## 3. Subquery with the Equality Operator (=)

The equality operator checks whether a value is equal to the value returned by a scalar subquery.

### Requirement

Display employees working in the Shipping department.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Shipping');
```

### Step 1: Execute the Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Shipping';
```

Inner query output:

| DEPT_ID |
|---:|
| 22 |

### Step 2: Understand the Outer Query

The inner query returns department ID 22.

The outer query uses that value:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID = 22;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 7 | Shashi | 22 | 85000 |
| 8 | Andy | 22 | 28500 |
| 13 | Braven | 22 | 45500 |
| 17 | Pankaj | 22 | 39500 |
| 18 | Janardhan | 22 | 29500 |

### Important

The `=` operator with a scalar subquery requires the subquery to return one column and at most one row.

If the subquery returns multiple rows, MySQL raises an error.

## 4. Subquery with the Not Equal Operator (!=)

The `!=` operator checks whether a value is different from the scalar value returned by the subquery.

### Requirement

Display employees who do not belong to the Shipping department.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID !=
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Shipping')
ORDER BY EMP_ID;
```

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |

### Outer Query

The outer query becomes logically equivalent to:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID != 22
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 3 | DEEP | 24 | 55000 |
| 4 | Ashwin | 110 | 36000 |
| 5 | John | 25 | 18000 |
| 9 | Daniel | 23 | 12000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 12 | Madavan | 23 | 25000 |
| 14 | Mamatha | 23 | 46000 |
| 15 | Savitha | 24 | 12000 |
| 16 | Mrudul | 23 | 19500 |
| 19 | Sardhar | 110 | 29500 |
| 20 | Jinnath | 110 | 9500 |

Employees belonging to department 22 are excluded.

### Important

`!=` and `<>` both represent the not-equal comparison in MySQL.

If the subquery returns NULL, the comparison does not evaluate to TRUE for ordinary non-NULL values.

## 5. Subquery with Greater Than (>)

The greater-than operator compares an outer value with the scalar value returned by the inner query.

### Requirement

Display employees earning more than the overall average salary.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP)
ORDER BY EMP_ID;
```

### Step 1: Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP;
```

The total salary is 675500.

The employee count is 19.

Average salary:

```text
675500 / 19 = 35552.6316
```

Inner query output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Step 2: Outer Query

The outer query compares every employee's salary with 35552.6316.

### Final Output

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

Only employees whose salaries are strictly greater than the overall average are returned.

## 6. Subquery with Less Than (<)

The less-than operator compares an outer value with a scalar subquery result.

### Requirement

Display employees earning less than the overall average salary.

### Query

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY <
      (SELECT AVG(SALARY)
       FROM EMP)
ORDER BY EMP_ID;
```

### Inner Query Output

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Outer Query

The outer query retrieves employees whose salaries are below 35552.6316.

### Final Output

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

### Important

An employee earning exactly the average salary would not be returned by either `>` or `<`.

## 7. Subquery with Greater Than or Equal To (>=)

The `>=` operator includes values equal to the scalar subquery result as well as greater values.

### Requirement

Display employees earning at least as much as the average salary of department 22.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY >=
      (SELECT AVG(SALARY)
       FROM EMP
       WHERE DEPT_ID = 22)
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 22;
```

Department 22 has six employees with a total salary of 273000.

Average salary:

```text
273000 / 6 = 45500
```

Inner query output:

| AVG(SALARY) |
|---:|
| 45500 |

### Outer Query

The outer query compares all employees with 45500.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |

Braven is included because his salary equals 45500.

## 8. Subquery with Less Than or Equal To (<=)

The `<=` operator includes values equal to or below the scalar subquery result.

### Requirement

Display employees earning at most the average salary of department 22.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY <=
      (SELECT AVG(SALARY)
       FROM EMP
       WHERE DEPT_ID = 22)
ORDER BY EMP_ID;
```

### Inner Query Output

| AVG(SALARY) |
|---:|
| 45500 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 2 | Prabhakaran | 22 | 45000 |
| 4 | Ashwin | 110 | 36000 |
| 5 | John | 25 | 18000 |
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

Braven is included because his salary equals the department average.

## 9. Subquery with IN

IN is used when a subquery can return multiple values.

### Requirement

Display employees working in departments named Admin.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Admin')
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Admin';
```

### Inner Query Output

| DEPT_ID |
|---:|
| 20 |
| 26 |

### Outer Query

The outer query checks whether each employee's department ID matches either 20 or 26.

Logically:

```sql
WHERE DEPT_ID IN (20, 26)
```

### Final Output

No rows are returned.

### Explanation

Departments 20 and 26 do not have matching employees in the EMP table.

This is a valid query even though the final result is empty.

## 10. Subquery with NOT IN

NOT IN returns outer rows whose values do not match any value returned by the subquery.

### Requirement

Display departments that do not have employees.

### Query

```sql
SELECT DEPT_ID, DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
      (SELECT DEPT_ID
       FROM EMP)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP;
```

The inner query returns the department IDs used by employees.

### Outer Query

The outer query excludes all department IDs present in EMP.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Important NULL Consideration

NOT IN can behave unexpectedly if its subquery returns NULL.

For example:

```sql
SELECT 1
WHERE 10 NOT IN (20, NULL);
```

The comparison does not evaluate to TRUE. It evaluates to UNKNOWN.

For finding unmatched records, NOT EXISTS is often a safer choice when NULL values may be present.

## 11. Subquery with ANY

ANY checks whether the comparison is TRUE for at least one value returned by the subquery.

### Requirement

Display employees earning more than at least one employee in department 23.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > ANY
      (SELECT SALARY
       FROM EMP
       WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Inner Query

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

Inner query output:

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Understand ANY

The condition is:

```sql
SALARY > ANY (12000, 25000, 46000, 19500)
```

For a greater-than comparison, being greater than ANY value means being greater than at least one returned value.

Here, the smallest returned salary is 12000.

Therefore, the condition is equivalent to:

```sql
SALARY > 12000
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 1 | Akash | 21 | 34000 |
| 2 | Prabhakaran | 22 | 45000 |
| 3 | DEEP | 24 | 55000 |
| 4 | Ashwin | 110 | 36000 |
| 5 | John | 25 | 18000 |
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

Savitha and Jinnath are excluded because their salaries are 12000 and 9500.

## 12. Subquery with SOME

SOME is a synonym for ANY in MySQL.

Both have the same meaning.

### Requirement

Display employees earning more than at least one employee in department 23.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > SOME
      (SELECT SALARY
       FROM EMP
       WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Explanation

The inner query returns:

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

The outer query checks whether each employee's salary is greater than at least one of these values.

### Final Output

The output is the same as the ANY example.

### Important

```sql
> ANY
```

and

```sql
> SOME
```

have the same meaning in MySQL.

## 13. Subquery with ALL

ALL checks whether the comparison is TRUE for every value returned by the subquery.

### Requirement

Display employees earning more than every employee in department 23.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY > ALL
      (SELECT SALARY
       FROM EMP
       WHERE DEPT_ID = 23)
ORDER BY EMP_ID;
```

### Inner Query

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Understand ALL

The condition is:

```sql
SALARY > ALL (12000, 25000, 46000, 19500)
```

For a greater-than comparison, the salary must be greater than every returned value.

The maximum salary in department 23 is 46000.

Therefore, the condition is equivalent to:

```sql
SALARY > 46000
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |

Mamatha earns exactly 46000, so she is excluded because the operator is `>` rather than `>=`.

## 14. Subquery with EXISTS

EXISTS checks whether the subquery returns at least one row.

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

### Inner Query

```sql
SELECT 1
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

The inner query checks whether employees exist for the current department.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

### Important

The inner query is correlated because it refers to `D.DEPT_ID` from the outer query.

EXISTS does not need to return a particular column value. It checks whether at least one row exists.

## 15. Subquery with NOT EXISTS

NOT EXISTS checks whether the subquery returns no rows.

### Requirement

Display departments that do not have employees.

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

For every department:

- If matching employees exist, NOT EXISTS is FALSE.
- If no matching employees exist, NOT EXISTS is TRUE.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

## 16. Correlated Subquery in the WHERE Clause

A correlated subquery can refer to a column from the outer query.

### Requirement

Display employees earning more than the average salary of their own department.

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

### Inner Query

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E1.DEPT_ID;
```

The inner query uses the department ID of the current outer employee.

### Department Average Values

| DEPT_ID | Average Salary |
|---:|---:|
| 21 | 34000 |
| 22 | 45500 |
| 23 | 25625 |
| 24 | 40000 |
| 25 | 18000 |
| 110 | 32000 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 3 | DEEP | 24 | 55000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 11 | Meghana | 24 | 53000 |
| 14 | Mamatha | 23 | 46000 |

## 17. Nested Subquery in the WHERE Clause

A subquery can contain another subquery.

### Requirement

Display employees working in departments whose employee count is greater than the employee count of department 21.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM EMP
       GROUP BY DEPT_ID
       HAVING COUNT(*) >
              (SELECT COUNT(*)
               FROM EMP
               WHERE DEPT_ID = 21))
ORDER BY EMP_ID;
```

### Innermost Query

```sql
SELECT COUNT(*)
FROM EMP
WHERE DEPT_ID = 21;
```

Output:

| COUNT(*) |
|---:|
| 1 |

### Middle Query

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 1;
```

Output:

| DEPT_ID | COUNT(*) |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

### Outer Query

The outer query retrieves employees belonging to departments 22, 23, 24 and 110.

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 3 | DEEP | 24 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 9 | Daniel | 23 |
| 10 | Adam | 110 |
| 11 | Meghana | 24 |
| 12 | Madavan | 23 |
| 13 | Braven | 22 |
| 14 | Mamatha | 23 |
| 15 | Savitha | 24 |
| 16 | Mrudul | 23 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

## 18. Combining Multiple Conditions with Subqueries

A WHERE clause can contain more than one subquery condition.

### Requirement

Display employees earning more than the overall average salary and belonging to departments with more than three employees.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE SALARY >
      (SELECT AVG(SALARY)
       FROM EMP)
AND DEPT_ID IN
    (SELECT DEPT_ID
     FROM EMP
     GROUP BY DEPT_ID
     HAVING COUNT(*) > 3)
ORDER BY EMP_ID;
```

### First Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Result:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Second Subquery

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

Result:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Outer Query

The employee must satisfy both conditions:

1. Salary must be greater than 35552.6316.
2. Department ID must be 22, 23 or 110.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 2 | Prabhakaran | 22 | 45000 |
| 4 | Ashwin | 110 | 36000 |
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 13 | Braven | 22 | 45500 |
| 14 | Mamatha | 23 | 46000 |
| 17 | Pankaj | 22 | 39500 |

## 19. Important Rules for Subqueries in WHERE

1. A subquery must be enclosed in parentheses.
2. A scalar comparison requires one column and at most one returned row.
3. Use IN when the subquery can return multiple values.
4. Use NOT IN carefully when NULL values are possible.
5. ANY checks whether a comparison is true for at least one value.
6. SOME has the same meaning as ANY.
7. ALL checks whether a comparison is true for every value.
8. EXISTS checks whether at least one row exists.
9. NOT EXISTS checks whether no matching row exists.
10. Correlated subqueries can refer to outer-query columns.
11. Multiple subqueries can appear in one WHERE clause.
12. Nested subqueries can be used inside WHERE conditions.

## 20. Common Mistakes

### Mistake 1: Using Equality with Multiple Rows

Incorrect:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Admin');
```

The inner query returns department IDs 20 and 26.

Correct:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Admin');
```

### Mistake 2: Returning Multiple Columns in a Scalar Comparison

Incorrect:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID, DEPT_NAME
       FROM DEPT
       WHERE DEPT_ID = 22);
```

Correct:

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE DEPT_ID =
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_ID = 22);
```

### Mistake 3: Confusing ANY and ALL

- ANY requires at least one successful comparison.
- ALL requires every comparison to succeed.

### Mistake 4: Assuming EXISTS Checks a Particular Value

EXISTS checks whether rows are returned.

The selected expression inside EXISTS is not used as the value for comparison.

### Mistake 5: Ignoring NULL with NOT IN

A NULL in the subquery result can cause NOT IN comparisons to evaluate to UNKNOWN.

Consider NOT EXISTS when checking for unmatched rows.

### Mistake 6: Forgetting the Correlation Condition

A correlated subquery must refer to the appropriate outer-query column.

Without the relationship condition, it may not check the intended records.

## 21. Performance and EXPLAIN

Subqueries in WHERE can be efficient and readable, but performance depends on the query, data, indexes and MySQL optimizer.

Use EXPLAIN to inspect the execution plan.

Example:

```sql
EXPLAIN
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM DEPT
       WHERE DEPT_NAME = 'Shipping');
```

EXPLAIN helps examine:

- Tables accessed.
- Access methods.
- Possible indexes.
- Selected indexes.
- Estimated rows.
- Additional execution information.

Do not assume that a subquery is always slower than a JOIN. Compare equivalent query plans and actual performance when necessary.

## 22. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Display employees working in the Shipping department using `=`.
2. Display employees not working in the Shipping department using `!=`.
3. Display employees earning more than the overall average salary.
4. Display employees earning less than the overall average salary.
5. Display employees earning at least the average salary of department 22.
6. Display employees earning at most the average salary of department 22.
7. Display employees working in departments named Admin using IN.
8. Display departments without employees using NOT IN.

### Intermediate Level

9. Display employees earning more than ANY employee in department 23.
10. Display employees earning more than ALL employees in department 23.
11. Display departments having employees using EXISTS.
12. Display departments without employees using NOT EXISTS.
13. Display employees earning more than their own department's average salary.
14. Display employees belonging to departments having more than three employees.
15. Display employees satisfying two independent subquery conditions in the same WHERE clause.
16. Write a nested subquery inside the WHERE clause to compare department employee counts.

### Concept and Interview Questions

17. What is a subquery in the WHERE clause?
18. Which operators can be used with subqueries?
19. When should `=` be used with a subquery?
20. When should IN be used?
21. What is the difference between ANY and ALL?
22. What is the difference between EXISTS and IN?
23. How does NULL affect NOT IN?
24. What is a correlated subquery in the WHERE clause?
25. Can multiple subqueries be used in one WHERE clause?
26. Can nested subqueries be used in WHERE?
27. What happens if a scalar subquery returns multiple rows?
28. How can EXPLAIN help analyze a query containing a subquery?

## 23. Summary

Subqueries in the WHERE clause help filter records using results obtained from another query.

Important concepts:

- Scalar comparisons using `=`, `!=`, `>`, `<`, `>=` and `<=`.
- Multi-row comparisons using IN and NOT IN.
- ANY and SOME for at-least-one comparisons.
- ALL for every-value comparisons.
- EXISTS and NOT EXISTS for checking row existence.
- Correlated subqueries for row-dependent filtering.
- Nested subqueries for multi-level filtering.
- Multiple subqueries in one WHERE clause.
- NULL handling and common errors.
- Execution-plan analysis using EXPLAIN.

**Main concept:** A subquery in the WHERE clause supplies a value or set of values that the outer query uses to decide which records should be returned.
