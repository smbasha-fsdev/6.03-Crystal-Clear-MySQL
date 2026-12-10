# 12.26 Multi-Level, Nested and Complex Subqueries in MySQL

## 1. Introduction

A subquery is a query written inside another SQL statement.

A nested subquery is a subquery written inside another subquery or inside an outer query.

When a query contains multiple levels of subqueries, it is called a nested or multi-level subquery.

A simple subquery contains one inner query and one outer query.

A multi-level subquery can contain:

- An outer query.
- A first-level subquery.
- A second-level subquery.
- A third-level subquery.
- Additional levels when the requirement needs them.

Complex subqueries combine different SQL features to solve requirements that involve multiple conditions, calculations, comparisons or relationships.

This topic explains how nested subqueries work, how results move between query levels, and how to understand complex query logic.

## 2. Understanding Nested Subqueries

Consider the following general structure:

```sql
SELECT column1,
       column2
FROM table_name
WHERE column1 =
(
    SELECT column1
    FROM another_table
    WHERE column2 =
    (
        SELECT column2
        FROM another_table
        WHERE condition
    )
);
```

This statement contains three query levels:

1. The outer query.
2. The middle subquery.
3. The innermost subquery.

The innermost subquery supplies a result to the middle subquery.

The middle subquery supplies a result to the outer query.

### Understanding the Structure

```text
OUTER QUERY
    |
    | Uses the result of the middle subquery
    |
    MIDDLE SUBQUERY
        |
        | Uses the result of the innermost subquery
        |
        INNERMOST SUBQUERY
```

### Important Observation

A nested subquery does not always return a single value.

Depending on its position and operator, it can return:

- A single value.
- A single row with multiple columns.
- Multiple rows.
- Multiple rows and multiple columns.

The outer query must use an appropriate operator for the returned result.

## 3. First-Level and Second-Level Subqueries

Before understanding complex nested queries, understand the difference between query levels.

### First-Level Subquery

A first-level subquery is directly inside the outer query.

Example:

```sql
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

The inner query calculates the overall average salary.

Output of the subquery:

| AVG(SALARY) |
|---:|
| 35552.6316 |

The outer query displays employees earning more than that value.

### Second-Level Subquery

A second-level subquery is written inside another subquery.

General structure:

```sql
SELECT column1
FROM table_name
WHERE column1 IN
(
    SELECT column1
    FROM another_table
    WHERE column2 =
    (
        SELECT column2
        FROM another_table
        WHERE condition
    )
);
```

The innermost query executes as part of the middle query's logic.

## 4. Three-Level Nested Subquery

### Requirement

Display employees who work in the same department as the employee whose EMP_ID is 7.

We will use three query levels to identify the required department and employees.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE EMP_ID IN
    (
        SELECT EMP_ID
        FROM EMP
        WHERE EMP_ID = 7
    )
)
ORDER BY EMP_ID;
```

### Level 3: Innermost Query

```sql
SELECT EMP_ID
FROM EMP
WHERE EMP_ID = 7;
```

Output:

| EMP_ID |
|---:|
| 7 |

The innermost query returns employee ID 7.

### Level 2: Middle Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE EMP_ID IN (7);
```

Output:

| DEPT_ID |
|---:|
| 22 |

The middle query identifies department 22.

### Level 1: Outer Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN (22)
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 13 | Braven | 22 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |

### Final Result

6 employees work in department 22.

### Important Observation

The innermost query identifies the employee.

The middle query identifies that employee's department.

The outer query retrieves all employees in that department.

## 5. Nested Subqueries with Aggregate Functions

Aggregate functions can be used at different levels of a nested query.

### Requirement

Display employees whose salary is greater than the average salary of department 22.

The average salary must be calculated through a nested subquery.

### Query

```sql
SELECT EMP_ID,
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
        WHERE DEPT_NAME = 'Shipping'
    )
)
ORDER BY EMP_ID;
```

### Level 2: Innermost Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'Shipping';
```

Output:

| DEPT_ID |
|---:|
| 22 |

### Level 1: Middle Subquery

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 22;
```

Output:

| AVG(SALARY) |
|---:|
| 45500 |

### Outer Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > 45500
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 3 | DEEP | 55000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 14 | Mamatha | 46000 |

Correction to the outer comparison: the condition is `SALARY > 45500`, so Mamatha's salary of 46000 qualifies.

### Final Result

5 employees earn more than the average salary of department 22.

### Important Observation

The query uses a subquery to identify a department and another subquery to calculate that department's average salary.

## 6. Nested Subqueries with IN

IN can be used at multiple levels.

### Requirement

Display employees who work in departments containing at least one employee earning more than 50000.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE EMP_ID IN
    (
        SELECT EMP_ID
        FROM EMP
        WHERE SALARY > 50000
    )
)
ORDER BY EMP_ID;
```

### Level 2: Innermost Query

```sql
SELECT EMP_ID
FROM EMP
WHERE SALARY > 50000;
```

Output:

| EMP_ID |
|---:|
| 3 |
| 7 |
| 10 |
| 11 |

### Level 1: Middle Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE EMP_ID IN (3, 7, 10, 11);
```

Output:

| DEPT_ID |
|---:|
| 24 |
| 22 |
| 110 |
| 24 |

The qualifying department IDs are 22, 24 and 110.

### Outer Query

```sql
SELECT EMP_ID,
       F_NAME,
       DEPT_ID
FROM EMP
WHERE DEPT_ID IN (22, 24, 110)
ORDER BY EMP_ID;
```

### Final Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 2 | Prabhakaran | 22 |
| 3 | DEEP | 24 |
| 4 | Ashwin | 110 |
| 7 | Shashi | 22 |
| 8 | Andy | 22 |
| 10 | Adam | 110 |
| 11 | Meghana | 24 |
| 13 | Braven | 22 |
| 15 | Savitha | 24 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

### Final Result

13 employees work in departments containing at least one employee earning more than 50000.

## 7. Nested Subqueries with NOT IN

NOT IN can be used with nested subqueries to exclude records.

### Requirement

Display departments that do not have any employees.

### Query

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE EMP_ID IN
    (
        SELECT EMP_ID
        FROM EMP
        WHERE SALARY > 0
    )
)
ORDER BY DEPT_ID;
```

### Level 2: Innermost Query

```sql
SELECT EMP_ID
FROM EMP
WHERE SALARY > 0;
```

All 19 established employees have positive salaries.

Therefore, the query returns all 19 employee IDs.

### Level 1: Middle Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE EMP_ID IN
(
    SELECT EMP_ID
    FROM EMP
    WHERE SALARY > 0
);
```

The department IDs represented are:

| DEPT_ID |
|---:|
| 21 |
| 22 |
| 23 |
| 24 |
| 25 |
| 110 |

### Outer Query

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN (21, 22, 23, 24, 25, 110)
ORDER BY DEPT_ID;
```

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Final Result

3 departments do not have employees.

### Important NULL Note

NOT IN can produce unexpected results if the inner query returns NULL.

In this example, EMP.DEPT_ID values are non-NULL for the established records, so the comparison works as expected.

## 8. Nested Subqueries with EXISTS

EXISTS can be nested inside another EXISTS.

### Requirement

Display departments that have employees and for which at least one employee earns more than the overall average salary.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
    AND EXISTS
    (
        SELECT 1
        FROM EMP E2
        WHERE E2.EMP_ID = E.EMP_ID
        AND E2.SALARY >
        (
            SELECT AVG(SALARY)
            FROM EMP
        )
    )
)
ORDER BY D.DEPT_ID;
```

### Level 3: Innermost Scalar Subquery

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Level 2: Inner EXISTS

```sql
SELECT 1
FROM EMP E2
WHERE E2.EMP_ID = E.EMP_ID
AND E2.SALARY > 35552.6316;
```

This checks whether the current employee earns more than the overall average.

### Level 1: Outer EXISTS

```sql
SELECT 1
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID
AND EXISTS (...);
```

It checks whether the current department contains at least one employee satisfying the salary condition.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 110 | Acc |

### Final Result

4 departments contain at least one employee earning more than the overall average salary.

## 9. Nested Subqueries with ANY

ANY compares a value with one or more values returned by a subquery.

It can be used inside a nested query.

### Requirement

Display employees whose salary is greater than at least one salary in the department whose name is IT.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ANY
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID =
    (
        SELECT DEPT_ID
        FROM DEPT
        WHERE DEPT_NAME = 'IT'
    )
)
ORDER BY EMP_ID;
```

### Level 2: Innermost Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'IT';
```

Output:

| DEPT_ID |
|---:|
| 23 |

### Level 1: Middle Subquery

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

Output:

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Understanding ANY

The condition is:

```sql
SALARY > ANY (12000, 25000, 46000, 19500)
```

The salary must be greater than at least one value.

Because the smallest value is 12000, this condition is equivalent to:

```sql
SALARY > 12000
```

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

### Final Result

16 employees earn more than at least one salary in department 23.

## 10. Nested Subqueries with ALL

ALL requires the comparison to be TRUE for every value returned by the subquery.

### Requirement

Display employees whose salary is greater than every salary in the department whose name is IT.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY > ALL
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID =
    (
        SELECT DEPT_ID
        FROM DEPT
        WHERE DEPT_NAME = 'IT'
    )
)
ORDER BY EMP_ID;
```

### Level 2: Innermost Query

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME = 'IT';
```

Output:

| DEPT_ID |
|---:|
| 23 |

### Level 1: Middle Subquery

```sql
SELECT SALARY
FROM EMP
WHERE DEPT_ID = 23;
```

Output:

| SALARY |
|---:|
| 12000 |
| 25000 |
| 46000 |
| 19500 |

### Understanding ALL

The condition is:

```sql
SALARY > ALL (12000, 25000, 46000, 19500)
```

The salary must be greater than every value.

The maximum salary in department 23 is 46000.

Therefore, the condition is equivalent to:

```sql
SALARY > 46000
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 3 | DEEP | 55000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |

### Final Result

4 employees earn more than every salary in department 23.

## 11. Nested Subqueries with Multiple Aggregate Levels

A nested query can use one aggregate result to filter another aggregate calculation.

### Requirement

Find departments whose average salary is greater than the average salary of departments whose employee count is greater than three.

### Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) >
(
    SELECT AVG(X.DEPT_AVG)
    FROM
    (
        SELECT AVG(SALARY) AS DEPT_AVG
        FROM EMP
        GROUP BY DEPT_ID
        HAVING COUNT(*) > 3
    ) X
)
ORDER BY DEPT_ID;
```

### Step 1: Innermost Derived Table

```sql
SELECT AVG(SALARY) AS DEPT_AVG
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

Output:

| DEPT_AVG |
|---:|
| 45500 |
| 25625 |
| 32000 |

These are the averages for departments 22, 23 and 110.

### Step 2: Middle Scalar Subquery

```sql
SELECT AVG(X.DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
) X;
```

Calculation:

\[
\frac{45500+25625+32000}{3}
=34375
\]

Output:

| AVG(X.DEPT_AVG) |
|---:|
| 34375 |

### Step 3: Outer Query

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVG_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 34375
ORDER BY DEPT_ID;
```

### Final Output

| DEPT_ID | AVG_SALARY |
|---:|---:|
| 22 | 45500 |
| 24 | 40000 |

### Final Result

2 departments have an average salary greater than 34375.

### Important Observation

The query calculates averages at two levels:

1. Department averages for departments having more than three employees.
2. The average of those department averages.

The outer query compares each department's average with that calculated value.

## 12. Nested Subqueries with a Derived Table

A derived table can be used inside another subquery.

### Requirement

Display employees whose salary is greater than the average of department averages.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY >
(
    SELECT AVG(X.DEPT_AVG)
    FROM
    (
        SELECT AVG(SALARY) AS DEPT_AVG
        FROM EMP
        GROUP BY DEPT_ID
    ) X
)
ORDER BY EMP_ID;
```

### Step 1: Derived Table

```sql
SELECT AVG(SALARY) AS DEPT_AVG
FROM EMP
GROUP BY DEPT_ID;
```

Output:

| DEPT_AVG |
|---:|
| 34000 |
| 45500 |
| 25625 |
| 40000 |
| 18000 |
| 32000 |

### Step 2: Average of Department Averages

```sql
SELECT AVG(X.DEPT_AVG)
FROM
(
    SELECT AVG(SALARY) AS DEPT_AVG
    FROM EMP
    GROUP BY DEPT_ID
) X;
```

Calculation:

\[
\frac{34000+45500+25625+40000+18000+32000}{6}
=32520.8333
\]

### Step 3: Outer Query

The outer condition becomes:

```sql
SALARY > 32520.8333
```

### Final Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000 |
| 2 | Prabhakaran | 45000 |
| 3 | DEEP | 55000 |
| 4 | Ashwin | 36000 |
| 7 | Shashi | 85000 |
| 10 | Adam | 53000 |
| 11 | Meghana | 53000 |
| 13 | Braven | 45500 |
| 14 | Mamatha | 46000 |
| 17 | Pankaj | 39500 |

### Final Result

10 employees earn more than the average of the six department averages.

### Important Difference

This calculation is not the same as the overall employee average.

- Overall employee average: 35552.6316
- Average of department averages: 32520.8333

The overall employee average gives every employee equal weight.

The average of department averages gives every department equal weight, regardless of its employee count.

## 13. Nested Subqueries with Multiple Conditions at Different Levels

A complex query can apply conditions at multiple levels.

### Requirement

Display employees who:

1. Work in departments containing more than three employees.
2. Earn more than the average salary of their department.
3. Earn more than the overall average salary.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.DEPT_ID,
       E.SALARY
FROM EMP E
WHERE E.DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    GROUP BY DEPT_ID
    HAVING COUNT(*) > 3
)
AND E.SALARY >
(
    SELECT AVG(E2.SALARY)
    FROM EMP E2
    WHERE E2.DEPT_ID = E.DEPT_ID
)
AND E.SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY E.EMP_ID;
```

### Subquery 1: Departments with More Than Three Employees

```sql
SELECT DEPT_ID
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

Output:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Subquery 2: Department Average

```sql
SELECT AVG(E2.SALARY)
FROM EMP E2
WHERE E2.DEPT_ID = E.DEPT_ID;
```

This correlated subquery calculates the current employee's department average.

### Subquery 3: Overall Average

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Final Output

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |

### Final Result

2 employees satisfy all three conditions.

### Explanation

- Department 22 has six employees, and Shashi is above both averages.
- Department 23 has four employees, but Mamatha's salary is not greater than the overall average? It is 46000, so it is greater than the overall average and department average. Therefore, Mamatha also qualifies.
- Department 110 has four employees, and Adam qualifies.

**Correct Final Output:**

| EMP_ID | F_NAME | DEPT_ID | SALARY |
|---:|---|---:|---:|
| 7 | Shashi | 22 | 85000 |
| 10 | Adam | 110 | 53000 |
| 14 | Mamatha | 23 | 46000 |

The final result contains 3 employees.

## 14. Nested Subqueries with Multiple Tables

Nested subqueries can involve more than one established table.

### Requirement

Display employees who work in departments whose names are IT, Shipping or Acc and whose salaries are greater than the overall average.

### Query

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY,
       E.DEPT_ID
FROM EMP E
WHERE E.DEPT_ID IN
(
    SELECT D.DEPT_ID
    FROM DEPT D
    WHERE D.DEPT_NAME IN
    (
        SELECT D2.DEPT_NAME
        FROM DEPT D2
        WHERE D2.DEPT_ID IN (22, 23, 110)
    )
)
AND E.SALARY >
(
    SELECT AVG(SALARY)
    FROM EMP
)
ORDER BY E.EMP_ID;
```

### Level 2: Innermost Query

```sql
SELECT D2.DEPT_NAME
FROM DEPT D2
WHERE D2.DEPT_ID IN (22, 23, 110);
```

Output:

| DEPT_NAME |
|---|
| Shipping |
| IT |
| Acc |

### Level 1: Middle Query

```sql
SELECT D.DEPT_ID
FROM DEPT D
WHERE D.DEPT_NAME IN ('Shipping', 'IT', 'Acc');
```

Output:

| DEPT_ID |
|---:|
| 22 |
| 23 |
| 110 |

### Second Outer Condition

```sql
SELECT AVG(SALARY)
FROM EMP;
```

Output:

| AVG(SALARY) |
|---:|
| 35552.6316 |

### Final Conditions

```sql
WHERE DEPT_ID IN (22, 23, 110)
AND SALARY > 35552.6316
```

### Final Output

| EMP_ID | F_NAME | SALARY | DEPT_ID |
|---:|---|---:|---:|
| 2 | Prabhakaran | 45000 | 22 |
| 4 | Ashwin | 36000 | 110 |
| 7 | Shashi | 85000 | 22 |
| 10 | Adam | 53000 | 110 |
| 13 | Braven | 45500 | 22 |
| 14 | Mamatha | 46000 | 23 |
| 17 | Pankaj | 39500 | 22 |

### Final Result

7 employees satisfy both conditions.

## 15. Nested Subqueries with J_GRADE

J_GRADE contains salary ranges.

A nested subquery can identify a salary range and then retrieve employees whose salaries fall within it.

### Requirement

Display employees whose salaries fall within the salary range of grade H.

### Query

```sql
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE SALARY BETWEEN
(
    SELECT LOW_SAL
    FROM J_GRADE
    WHERE GRADE = 'H'
)
AND
(
    SELECT HIGH_SAL
    FROM J_GRADE
    WHERE GRADE = 'H'
)
ORDER BY EMP_ID;
```

### First Subquery

```sql
SELECT LOW_SAL
FROM J_GRADE
WHERE GRADE = 'H';
```

Output:

| LOW_SAL |
|---:|
| 35001 |

### Second Subquery

```sql
SELECT HIGH_SAL
FROM J_GRADE
WHERE GRADE = 'H';
```

Output:

| HIGH_SAL |
|---:|
| 89000 |

### Outer Condition

```sql
SALARY BETWEEN 35001 AND 89000
```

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

### Final Result

9 employees have salaries within grade H's range.

### Important Observation

BETWEEN includes both boundary values.

A salary equal to 35001 or 89000 would also qualify.

## 16. Nested Subqueries with UPDATE and DELETE

Nested subqueries can also be used with UPDATE and DELETE statements.

These statements modify or remove records, so always inspect the target rows before executing them.

### UPDATE Structure

```sql
UPDATE table_name
SET column_name = value
WHERE column_name IN
(
    SELECT column_name
    FROM another_table
    WHERE column_name =
    (
        SELECT column_name
        FROM another_table
        WHERE condition
    )
);
```

### DELETE Structure

```sql
DELETE FROM table_name
WHERE column_name IN
(
    SELECT column_name
    FROM another_table
    WHERE column_name =
    (
        SELECT column_name
        FROM another_table
        WHERE condition
    )
);
```

### Important Considerations

- Check which records will be modified or deleted.
- Respect primary-key and foreign-key constraints.
- Use transactions where appropriate.
- Be aware of MySQL error 1093 when a statement reads from its own target table in a subquery.
- Derived-table materialization and query structure may be needed to avoid same-table modification restrictions.

This section provides the general structures rather than executing destructive statements against the established practice data.

## 17. Nested Subqueries and Query Readability

Nested queries can become difficult to understand when they contain many levels.

Consider the following practices:

1. Start by understanding the innermost query.
2. Execute each query level independently where possible.
3. Record the output of each level.
4. Identify whether each subquery returns a scalar, row or set.
5. Check whether the subquery is correlated.
6. Confirm that the outer operator matches the returned result.
7. Use meaningful table aliases.
8. Use indentation to show query levels.
9. Avoid unnecessary nesting.
10. Consider a JOIN, derived table or CTE when it improves readability.

### Example of Readable Formatting

```sql
SELECT E.EMP_ID,
       E.F_NAME,
       E.SALARY
FROM EMP E
WHERE E.DEPT_ID IN
(
    SELECT D.DEPT_ID
    FROM DEPT D
    WHERE D.DEPT_ID IN
    (
        SELECT E2.DEPT_ID
        FROM EMP E2
        WHERE E2.SALARY >
        (
            SELECT AVG(E3.SALARY)
            FROM EMP E3
        )
    )
)
ORDER BY E.EMP_ID;
```

Proper indentation helps identify the beginning and ending of every subquery.

## 18. Common Errors in Nested Subqueries

### Error 1: Subquery Returns More Than One Row

Example:

```sql
SELECT EMP_ID,
       F_NAME
FROM EMP
WHERE SALARY =
(
    SELECT SALARY
    FROM EMP
    WHERE DEPT_ID = 23
);
```

The inner query returns multiple salaries.

The equality operator expects a scalar result.

MySQL can report:

```text
ERROR 1242 (21000): Subquery returns more than 1 row
```

Possible solutions:

- Use IN.
- Use ANY or ALL.
- Use an aggregate function if appropriate.

### Error 2: Subquery Returns Multiple Columns

A scalar comparison cannot accept a multi-column result.

Use a suitable row comparison or rewrite the query.

### Error 3: Unknown Column

An incorrect alias or column reference can cause an unknown-column error.

Always check whether a column belongs to the inner query or outer query.

### Error 4: Incorrect Correlation

If the inner query references the wrong outer alias, the result may be incorrect.

### Error 5: NULL with NOT IN

If the subquery returns NULL, NOT IN may return UNKNOWN rather than TRUE.

Consider NOT EXISTS when appropriate.

### Error 6: Missing Parentheses

Every opening parenthesis must have a matching closing parenthesis.

### Error 7: Incorrect Query Level

A subquery must be placed where its result type is valid.

For example, a scalar expression cannot directly accept a multi-row result.

### Error 8: Same-Table UPDATE or DELETE Restriction

MySQL can report error 1093 when a modification statement reads from the same table through a subquery in a prohibited form.

Review the query structure and use an appropriate derived-table strategy when needed.

## 19. Performance Considerations

Deeply nested queries can become difficult to optimize and maintain.

Consider:

- Indexes on columns used in WHERE conditions.
- Indexes on join and correlation columns.
- Avoiding repeated calculations.
- Avoiding unnecessary nesting.
- Using EXISTS for existence checks.
- Using appropriate aggregate functions.
- Reviewing the execution plan with EXPLAIN.
- Considering derived tables or CTEs when they improve clarity.
- Checking whether a correlated subquery is evaluated repeatedly or transformed by the optimizer.
- Testing with realistic data volumes.

### EXPLAIN Example

```sql
EXPLAIN
SELECT EMP_ID,
       F_NAME,
       SALARY
FROM EMP
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE EMP_ID IN
    (
        SELECT EMP_ID
        FROM EMP
        WHERE SALARY > 50000
    )
);
```

EXPLAIN provides information about the execution plan.

The optimizer may transform or optimize subqueries, so the physical execution plan may differ from the simple logical explanation.

## 20. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. What is a nested subquery?
2. What is a multi-level subquery?
3. What is the difference between a simple and nested subquery?
4. How many query levels can a nested query contain?
5. What is the role of the innermost query?
6. How does the middle query use the innermost query result?
7. What is the role of the outer query?
8. Can aggregate functions be used at different levels?
9. Can IN be used in multiple query levels?
10. Can EXISTS be nested inside another EXISTS?

### Intermediate Level

11. Write a three-level nested query to find employees working in the same department as employee 7.
12. Write a nested query to find employees earning more than the average salary of Shipping.
13. Write a nested query to find employees working in departments containing an employee earning more than 50000.
14. Write a nested NOT IN query to find departments without employees.
15. Write a nested EXISTS query to find departments containing employees earning more than the overall average.
16. Write a nested ANY query using the IT department.
17. Write a nested ALL query using the IT department.
18. Find the average of department averages using a derived table.
19. Find employees earning more than the average of department averages.
20. Find employees satisfying department count, department average and overall average conditions.

### Advanced Level

21. Can a nested subquery contain another derived table?
22. Explain multiple aggregate levels in a nested query.
23. What is the difference between correlated and non-correlated nested subqueries?
24. How can a nested query use multiple tables?
25. How can J_GRADE be used with nested subqueries?
26. What happens when a scalar subquery returns multiple rows?
27. How can NULL affect nested NOT IN queries?
28. How can deeply nested queries affect readability?
29. How can EXPLAIN help analyze nested queries?
30. When should a nested query be rewritten using JOIN or CTE?

## 21. Summary

Nested and multi-level subqueries allow one query to use the result of another query, even when multiple query levels are involved.

Important concepts:

- A nested subquery is a query inside another query.
- Multi-level subqueries contain multiple query levels.
- The innermost query supplies a result to the next level.
- The middle query can supply a result to the outer query.
- Nested subqueries can use aggregate functions.
- IN and NOT IN can be used at multiple levels.
- EXISTS can be nested inside another EXISTS.
- ANY and ALL can be used with nested queries.
- Derived tables can be used inside nested queries.
- Correlated and non-correlated subqueries can be combined.
- Subqueries can involve EMP, DEPT and J_GRADE.
- The returned result type must match the outer operator.
- NULL values must be handled carefully.
- Deep nesting can affect readability and performance.
- JOIN, derived tables and CTEs can be alternatives when they improve clarity.

**Main concept:** A multi-level subquery passes results from the innermost query through intermediate query levels to the outer query. Understanding each level separately makes complex SQL statements easier to read, debug and write.
