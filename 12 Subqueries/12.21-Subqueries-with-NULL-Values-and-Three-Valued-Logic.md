# 12.21 Subqueries with NULL Values and Three-Valued Logic in MySQL

## 1. Introduction

`NULL` represents a missing, unknown or unavailable value in MySQL.

When subqueries work with NULL values, their results can behave differently from ordinary comparisons.

Understanding NULL is especially important when using:

- `IN` and `NOT IN`
- `EXISTS` and `NOT EXISTS`
- `ANY` and `ALL`
- Comparison operators
- Aggregate functions
- Correlated subqueries
- `IS NULL` and `IS NOT NULL`

A common source of mistakes is assuming that NULL behaves like zero, an empty string or an ordinary value.

It does not.

This topic explains how NULL affects subquery results and how MySQL evaluates conditions using three-valued logic.

All examples use only the established `EMP`, `DEPT` and `J_GRADE` tables and their original records.

## 2. Understanding NULL

NULL indicates that a value is missing or unknown.

It is not the same as:

| Value | Meaning |
|---|---|
| `0` | Numeric zero |
| `''` | Empty string |
| `'NULL'` | Text containing the word NULL |
| `NULL` | Missing or unknown value |

For example, the `DEPT` table contains a department whose `MANAGER_ID` is NULL.

### Query

```sql
SELECT DEPT_ID,
       DEPT_NAME,
       MANAGER_ID
FROM DEPT
WHERE MANAGER_ID IS NULL;
```

### Output

| DEPT_ID | DEPT_NAME | MANAGER_ID |
|---:|---|---|
| 190 | Contracting | NULL |

### Important Rule

Do not compare NULL using the equality operator.

Incorrect:

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE MANAGER_ID = NULL;
```

Correct:

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE MANAGER_ID IS NULL;
```

To find values that are not NULL:

```sql
SELECT DEPT_ID,
       DEPT_NAME,
       MANAGER_ID
FROM DEPT
WHERE MANAGER_ID IS NOT NULL;
```

## 3. Understanding Three-Valued Logic

In ordinary Boolean logic, a condition is either TRUE or FALSE.

SQL uses three possible logical results:

1. TRUE
2. FALSE
3. UNKNOWN

When a comparison involves NULL, the result is usually UNKNOWN.

### Example 1: Comparing a Value with NULL

```sql
SELECT 100 = NULL;
```

Result:

| 100 = NULL |
|---|
| NULL |

The comparison does not produce TRUE or FALSE. Its logical result is UNKNOWN.

### Example 2: Comparing NULL with Another NULL

```sql
SELECT NULL = NULL;
```

Result:

| NULL = NULL |
|---|
| NULL |

Two unknown values cannot be assumed to be equal.

### Example 3: Comparing a Value with a Non-NULL Value

```sql
SELECT 100 = 100;
```

Result:

| 100 = 100 |
|---|
| 1 |

Here, the result is TRUE.

### Important Observation

In MySQL, a SELECT expression displaying a NULL result represents UNKNOWN in these comparisons.

In a WHERE condition, only rows for which the condition evaluates to TRUE are selected.

Rows evaluating to FALSE or UNKNOWN are not selected.

## 4. Understanding NOT with NULL

The NOT operator reverses TRUE and FALSE.

However, NOT UNKNOWN remains UNKNOWN.

### Example

```sql
SELECT NOT (100 = NULL);
```

Result:

| NOT (100 = NULL) |
|---|
| NULL |

The original comparison is UNKNOWN.

Applying NOT does not turn UNKNOWN into TRUE.

### Truth Table

| Condition | Result |
|---|---|
| NOT TRUE | FALSE |
| NOT FALSE | TRUE |
| NOT UNKNOWN | UNKNOWN |

This behavior is important when using `NOT IN` and `NOT EXISTS`.

## 5. Understanding AND with NULL

The AND operator evaluates two conditions.

### Truth Table

| Condition 1 | Condition 2 | Result |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| TRUE | UNKNOWN | UNKNOWN |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |
| FALSE | UNKNOWN | FALSE |
| UNKNOWN | TRUE | UNKNOWN |
| UNKNOWN | FALSE | FALSE |
| UNKNOWN | UNKNOWN | UNKNOWN |

### Example

```sql
SELECT
    (100 > 50) AND (100 = NULL);
```

Result:

| Result |
|---|
| NULL |

Explanation:

- `100 > 50` evaluates to TRUE.
- `100 = NULL` evaluates to UNKNOWN.
- TRUE AND UNKNOWN evaluates to UNKNOWN.

### Another Example

```sql
SELECT
    (100 < 50) AND (100 = NULL);
```

Result:

| Result |
|---|
| 0 |

Explanation:

- `100 < 50` evaluates to FALSE.
- `100 = NULL` evaluates to UNKNOWN.
- FALSE AND UNKNOWN evaluates to FALSE.

## 6. Understanding OR with NULL

### Truth Table

| Condition 1 | Condition 2 | Result |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| TRUE | UNKNOWN | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |
| FALSE | UNKNOWN | UNKNOWN |
| UNKNOWN | TRUE | TRUE |
| UNKNOWN | FALSE | UNKNOWN |
| UNKNOWN | UNKNOWN | UNKNOWN |

### Example 1

```sql
SELECT
    (100 > 50) OR (100 = NULL);
```

Result:

| Result |
|---|
| 1 |

Explanation:

- First condition is TRUE.
- Second condition is UNKNOWN.
- TRUE OR UNKNOWN evaluates to TRUE.

### Example 2

```sql
SELECT
    (100 < 50) OR (100 = NULL);
```

Result:

| Result |
|---|
| NULL |

Explanation:

- First condition is FALSE.
- Second condition is UNKNOWN.
- FALSE OR UNKNOWN evaluates to UNKNOWN.

## 7. Understanding NULL with IN

The `IN` operator checks whether a value matches any value returned by a list or subquery.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name IN
(
    SELECT column_name
    FROM another_table
);
```

### Example: Find Employees Belonging to Existing Departments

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

### Inner Query

```sql
SELECT DEPT_ID
FROM DEPT;
```

Output:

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

### Outer Query Explanation

The inner query returns nine department IDs.

The outer query checks whether each employee's department ID matches any returned department ID.

All 19 employees have a matching department ID.

Therefore, the final query returns all 19 employees.

### Important Observation

The inner query returns no NULL values because `DEPT.DEPT_ID` contains no NULL values.

Therefore, NULL does not interfere with this IN condition.

## 8. Understanding NULL with NOT IN

The `NOT IN` operator checks whether a value does not match any value returned by a list or subquery.

However, if the subquery result contains NULL, the comparison can become UNKNOWN.

This is one of the most important NULL-related subquery behaviors.

### 8.1 Basic NOT IN Example Without NULL

Find departments that do not have employees.

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
)
ORDER BY DEPT_ID;
```

### Inner Query

```sql
SELECT DEPT_ID
FROM EMP;
```

The inner query returns department IDs used by employees:

| DEPT_ID |
|---:|
| 21 |
| 22 |
| 24 |
| 110 |
| 25 |
| 22 |
| 23 |
| 110 |
| 24 |
| 23 |
| 22 |
| 23 |
| 24 |
| 23 |
| 22 |
| 22 |
| 110 |
| 110 |
| 22 |

### Outer Query

The outer query checks which department IDs do not appear in the employee department IDs.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

This query works because the inner query does not return NULL.

### 8.2 Understanding the NOT IN Problem When NULL Is Present

The established `EMP.DEPT_ID` values do not contain NULL.

Therefore, the following example uses a NULL literal in the subquery to demonstrate the behavior without creating another table or changing the existing records.

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
    UNION
    SELECT NULL
);
```

### Understanding the Inner Query

The first SELECT returns department IDs from EMP.

The second SELECT adds NULL.

The UNION result therefore contains the department IDs and NULL.

### How NOT IN Is Evaluated

Conceptually:

```sql
DEPT_ID NOT IN (21, 22, 23, NULL)
```

is equivalent to:

```sql
DEPT_ID <> 21
AND DEPT_ID <> 22
AND DEPT_ID <> 23
AND DEPT_ID <> NULL
```

For department 20:

- `20 <> 21` is TRUE.
- `20 <> 22` is TRUE.
- `20 <> 23` is TRUE.
- `20 <> NULL` is UNKNOWN.

Final evaluation:

```text
TRUE AND TRUE AND TRUE AND UNKNOWN
= UNKNOWN
```

Since WHERE selects only TRUE conditions, department 20 is not returned.

The same problem affects every department ID.

### Final Output

No rows.

### Important Rule

If a `NOT IN` subquery returns NULL, the result can be UNKNOWN for every nonmatching outer value.

Therefore, a NOT IN query may unexpectedly return no rows.

### 8.3 Correcting NOT IN by Excluding NULL

A common solution is to filter NULL values from the inner query.

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE DEPT_ID IS NOT NULL
)
ORDER BY DEPT_ID;
```

### Explanation

The condition:

```sql
WHERE DEPT_ID IS NOT NULL
```

ensures that the subquery does not return NULL values.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Important Observation

The original EMP table already has no NULL department IDs.

Therefore, this filtered query produces the same result as the original NOT IN query.

The filter is still useful as a defensive practice when the source column may contain NULL values.

## 9. Understanding NOT EXISTS as an Alternative to NOT IN

`NOT EXISTS` checks whether a subquery returns no rows.

Unlike NOT IN, the existence test is not directly affected by NULL values returned in the subquery's selected column.

### Requirement

Find departments that do not have employees.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

### Inner Query Explanation

```sql
SELECT 1
FROM EMP E
WHERE E.DEPT_ID = D.DEPT_ID;
```

The inner query checks whether an employee exists for the current department.

The condition:

```sql
E.DEPT_ID = D.DEPT_ID
```

is a correlated condition.

### How NOT EXISTS Works

For department 20:

- No employee belongs to department 20.
- The inner query returns no rows.
- EXISTS is FALSE.
- NOT EXISTS is TRUE.
- Department 20 is selected.

For department 22:

- Employees belong to department 22.
- The inner query returns matching rows.
- EXISTS is TRUE.
- NOT EXISTS is FALSE.
- Department 22 is not selected.

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Important Difference

`NOT IN` compares values and can be affected by NULL values in its subquery result.

`NOT EXISTS` checks whether matching rows exist.

For anti-match queries, NOT EXISTS is often a safer choice when NULL values may be present.

## 10. Understanding NULL with ANY

`ANY` compares a value with one or more values returned by a subquery.

The condition becomes TRUE if at least one comparison is TRUE.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name > ANY
(
    SELECT column_name
    FROM another_table
);
```

### Example

Find employees whose salary is greater than ANY salary in department 23.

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

### Inner Query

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

### Outer Query Explanation

The condition:

```sql
SALARY > ANY (...)
```

means the employee's salary must be greater than at least one salary returned by the inner query.

The smallest salary in department 23 is 12000.

Therefore, the condition is equivalent to:

```sql
SALARY > 12000
```

for this non-NULL inner result.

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

### Important Concept

If a subquery used with ANY returns NULL, comparisons against that NULL produce UNKNOWN.

However, if at least one comparison is TRUE, the ANY condition is TRUE.

If no comparison is TRUE but at least one is UNKNOWN, the overall result is UNKNOWN.

## 11. Understanding NULL with ALL

`ALL` compares a value with every value returned by a subquery.

The condition becomes TRUE only when every comparison is TRUE.

### Example

Find employees whose salary is greater than ALL salaries in department 23.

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

### Inner Query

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

### Outer Query Explanation

The condition means the employee's salary must be greater than every salary returned by the inner query.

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

### Important Concept

If the subquery contains NULL:

- A comparison that is FALSE makes the ALL condition FALSE.
- If no comparison is FALSE but at least one is UNKNOWN, the ALL condition is UNKNOWN.
- The condition is TRUE only when every comparison is TRUE.

## 12. Understanding NULL with Aggregate Functions in Subqueries

Aggregate functions handle NULL values differently.

For most aggregate functions, NULL values are ignored.

Important functions:

- `COUNT(*)`
- `COUNT(column_name)`
- `SUM(column_name)`
- `AVG(column_name)`
- `MIN(column_name)`
- `MAX(column_name)`

### 12.1 COUNT(*) and COUNT(column_name)

`COUNT(*)` counts rows.

`COUNT(column_name)` counts only non-NULL values in that column.

### Example

```sql
SELECT COUNT(*) AS TOTAL_DEPARTMENTS,
       COUNT(MANAGER_ID) AS DEPARTMENTS_WITH_MANAGER
FROM DEPT;
```

### Output

| TOTAL_DEPARTMENTS | DEPARTMENTS_WITH_MANAGER |
|---:|---:|
| 9 | 8 |

Explanation:

- DEPT contains nine rows.
- Eight rows have a non-NULL MANAGER_ID.
- One row has a NULL MANAGER_ID.

### 12.2 SUM and AVG

```sql
SELECT SUM(MANAGER_ID) AS TOTAL_MANAGER_ID,
       AVG(MANAGER_ID) AS AVG_MANAGER_ID
FROM DEPT;
```

SUM and AVG ignore NULL values.

They calculate using the eight non-NULL manager IDs.

### 12.3 MIN and MAX

```sql
SELECT MIN(MANAGER_ID) AS MIN_MANAGER_ID,
       MAX(MANAGER_ID) AS MAX_MANAGER_ID
FROM DEPT;
```

MIN and MAX ignore NULL values when non-NULL values exist.

### 12.4 Aggregate Function on an Empty Result

Consider:

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 20;
```

There are no employees in department 20.

Output:

| AVG(SALARY) |
|---|
| NULL |

Now compare COUNT:

```sql
SELECT COUNT(*)
FROM EMP
WHERE DEPT_ID = 20;
```

Output:

| COUNT(*) |
|---:|
| 0 |

### Important Difference

For an aggregate query without GROUP BY:

- COUNT returns 0 when no rows qualify.
- SUM, AVG, MIN and MAX return NULL when no non-NULL values are available.

This difference is important when aggregate subqueries are used in comparisons and arithmetic expressions.

## 13. Understanding NULL Returned by a Scalar Subquery

A scalar subquery is a subquery that returns one column and at most one row.

If it returns no rows, its scalar value is NULL.

### Example

```sql
SELECT DEPT_ID,
       DEPT_NAME,
       (
           SELECT AVG(SALARY)
           FROM EMP E
           WHERE E.DEPT_ID = D.DEPT_ID
       ) AS AVG_SALARY
FROM DEPT D
ORDER BY DEPT_ID;
```

### Explanation

For each department:

1. The inner query finds employees belonging to that department.
2. It calculates their average salary.
3. If employees exist, AVG returns their average.
4. If no employees exist, AVG returns NULL.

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

### Important Observation

The outer query still returns all nine departments.

A scalar subquery returning NULL does not automatically remove the outer row.

It simply produces NULL in the calculated column.

## 14. Handling NULL Returned by a Subquery Using IFNULL

`IFNULL()` returns an alternative value when the expression is NULL.

### Syntax

```sql
IFNULL(expression, alternative_value)
```

### Requirement

Display department average salary. If a department has no employees, display 0 instead of NULL.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       IFNULL(
           (
               SELECT AVG(E.SALARY)
               FROM EMP E
               WHERE E.DEPT_ID = D.DEPT_ID
           ),
           0
       ) AS AVG_SALARY
FROM DEPT D
ORDER BY D.DEPT_ID;
```

### Explanation

The correlated subquery calculates the average salary for each department.

For departments without employees, the subquery returns NULL.

IFNULL replaces that NULL with 0.

### Output

| DEPT_ID | DEPT_NAME | AVG_SALARY |
|---:|---|---:|
| 20 | Admin | 0 |
| 21 | Marketing | 34000 |
| 22 | Shipping | 45500 |
| 23 | IT | 25625 |
| 24 | Sales | 40000 |
| 25 | Executive | 18000 |
| 26 | Admin | 0 |
| 110 | Acc | 32000 |
| 190 | Contracting | 0 |

### Important Observation

The original average salary for a department with no employees is NULL.

Displaying 0 is a presentation choice made by IFNULL.

It does not mean that the department's actual average salary is zero.

## 15. Handling NULL Returned by a Subquery Using COALESCE

`COALESCE()` returns the first non-NULL value from its arguments.

### Syntax

```sql
COALESCE(value1, value2, value3, ...);
```

### Example

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COALESCE(
           (
               SELECT AVG(E.SALARY)
               FROM EMP E
               WHERE E.DEPT_ID = D.DEPT_ID
           ),
           0
       ) AS AVG_SALARY
FROM DEPT D
ORDER BY D.DEPT_ID;
```

This produces the same output as the previous IFNULL example.

### Difference Between IFNULL and COALESCE

| IFNULL | COALESCE |
|---|---|
| Accepts two arguments | Accepts two or more arguments |
| Returns the first argument if it is not NULL | Returns the first non-NULL argument |
| MySQL function | SQL-standard expression supported by MySQL |

### Example Using Multiple Values

```sql
SELECT COALESCE(NULL, NULL, 100, 200);
```

Output:

| COALESCE(NULL, NULL, 100, 200) |
|---:|
| 100 |

## 16. Using IS NULL with a Subquery

A scalar subquery can be checked using IS NULL.

### Requirement

Find departments that do not have any employees by checking whether their employee average salary is NULL.

### Query

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE
(
    SELECT AVG(E.SALARY)
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
) IS NULL
ORDER BY D.DEPT_ID;
```

### Explanation

For departments without employees, the inner AVG query returns NULL.

The outer query checks:

```sql
(subquery) IS NULL
```

### Final Output

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Important Observation

Although this query works for the current data, `NOT EXISTS` is generally a clearer way to express the requirement that no employees exist in a department.

## 17. Understanding NULL with NOT EXISTS and Selected Columns

The selected value inside EXISTS or NOT EXISTS does not determine whether a row exists.

EXISTS checks whether the subquery returns rows.

### Example 1: EXISTS with SELECT 1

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

### Example 2: EXISTS with SELECT NULL

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE EXISTS
(
    SELECT NULL
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

Both queries return the same departments:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 21 | Marketing |
| 22 | Shipping |
| 23 | IT |
| 24 | Sales |
| 25 | Executive |
| 110 | Acc |

### Why?

EXISTS checks whether at least one row is returned.

It does not matter whether the selected expression is 1, NULL or another value.

The same principle applies to NOT EXISTS.

## 18. Understanding Empty Subquery Results with IN and NOT IN

An empty subquery result has special behavior.

### Example 1: IN with an Empty Subquery

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE DEPT_ID = 999
);
```

No employee belongs to department 999.

The inner query returns no rows.

Therefore, IN evaluates to FALSE for every department.

Output: No rows.

### Example 2: NOT IN with an Empty Subquery

```sql
SELECT DEPT_ID,
       DEPT_NAME
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE DEPT_ID = 999
)
ORDER BY DEPT_ID;
```

The inner query returns an empty result.

A value compared with an empty list using NOT IN satisfies the condition.

Therefore, all nine departments are returned.

### Important Rule

| Condition | Result when subquery is empty |
|---|---|
| `value IN (empty subquery)` | FALSE |
| `value NOT IN (empty subquery)` | TRUE |
| `value > ANY (empty subquery)` | FALSE |
| `value > ALL (empty subquery)` | TRUE |
| `EXISTS (empty subquery)` | FALSE |
| `NOT EXISTS (empty subquery)` | TRUE |

The ANY and ALL behavior follows their logical definitions: ANY requires at least one successful comparison, while ALL requires no failed comparisons.

## 19. Comparing NOT IN and NOT EXISTS

Both can be used to find rows without matching records.

However, their NULL behavior is different.

### NOT IN

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE D.DEPT_ID NOT IN
(
    SELECT E.DEPT_ID
    FROM EMP E
)
ORDER BY D.DEPT_ID;
```

### NOT EXISTS

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
)
ORDER BY D.DEPT_ID;
```

Both queries return:

| DEPT_ID | DEPT_NAME |
|---:|---|
| 20 | Admin |
| 26 | Admin |
| 190 | Contracting |

### Comparison

| Feature | NOT IN | NOT EXISTS |
|---|---|---|
| Main purpose | Excludes matching values | Checks absence of matching rows |
| NULL in inner result | Can make comparisons UNKNOWN | Does not directly cause the same problem |
| Correlation required | Not necessarily | Usually correlated for anti-match queries |
| Empty inner result | Returns all non-NULL outer values | Returns all outer rows |
| Common use | Value exclusion | Finding rows without matches |

### Recommendation

When checking whether matching rows do not exist, NOT EXISTS is often easier to reason about, particularly when NULL values may be present.

## 20. Common Mistakes

### Mistake 1: Using = NULL

Incorrect:

```sql
SELECT DEPT_ID
FROM DEPT
WHERE MANAGER_ID = NULL;
```

Correct:

```sql
SELECT DEPT_ID
FROM DEPT
WHERE MANAGER_ID IS NULL;
```

### Mistake 2: Assuming NOT IN Always Returns Unmatched Values

Incorrect assumption:

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
    UNION
    SELECT NULL
);
```

The NULL in the inner result can cause the comparisons to become UNKNOWN.

Correct by excluding NULL:

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_ID NOT IN
(
    SELECT DEPT_ID
    FROM EMP
    WHERE DEPT_ID IS NOT NULL
);
```

Or use NOT EXISTS:

```sql
SELECT D.DEPT_ID
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);
```

### Mistake 3: Assuming NULL Is Equal to Zero

Incorrect:

```sql
WHERE MANAGER_ID = 0
```

This does not find NULL values.

Correct:

```sql
WHERE MANAGER_ID IS NULL
```

### Mistake 4: Assuming COUNT(column) Counts NULL

Incorrect assumption:

```sql
SELECT COUNT(MANAGER_ID)
FROM DEPT;
```

This does not count all department rows.

It counts only non-NULL manager IDs.

To count every row:

```sql
SELECT COUNT(*)
FROM DEPT;
```

### Mistake 5: Assuming AVG Returns Zero When No Rows Exist

Incorrect assumption:

```sql
SELECT AVG(SALARY)
FROM EMP
WHERE DEPT_ID = 20;
```

The result is NULL, not zero.

Use:

```sql
SELECT IFNULL(AVG(SALARY), 0)
FROM EMP
WHERE DEPT_ID = 20;
```

### Mistake 6: Assuming EXISTS Checks the Selected Value

Incorrect assumption:

```sql
WHERE EXISTS
(
    SELECT NULL
    FROM EMP
    WHERE EMP.DEPT_ID = DEPT.DEPT_ID
)
```

The selected NULL does not make EXISTS false.

EXISTS checks whether rows are returned.

## 21. Performance and Practical Considerations

When working with NULL and subqueries:

1. Check whether the inner query can return NULL.
2. Be especially careful with NOT IN.
3. Consider NOT EXISTS when checking for missing matches.
4. Use IS NULL and IS NOT NULL for NULL checks.
5. Understand the difference between COUNT(*) and COUNT(column).
6. Remember that AVG, SUM, MIN and MAX ignore NULL values.
7. Remember that aggregate functions other than COUNT can return NULL when no non-NULL values are available.
8. Use IFNULL or COALESCE only when replacing NULL with a meaningful display value is appropriate.
9. Use EXPLAIN to inspect query execution plans.
10. Do not assume that two logically equivalent queries always have identical execution plans.

### EXPLAIN Example

```sql
EXPLAIN
SELECT D.DEPT_ID,
       D.DEPT_NAME
FROM DEPT D
WHERE NOT EXISTS
(
    SELECT 1
    FROM EMP E
    WHERE E.DEPT_ID = D.DEPT_ID
);
```

This helps inspect how MySQL plans the anti-match query.

## 22. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original records.

### Basic Level

1. Find departments where MANAGER_ID is NULL.
2. Find departments where MANAGER_ID is not NULL.
3. Display total department rows using COUNT(*).
4. Display the number of non-NULL manager IDs using COUNT(MANAGER_ID).
5. Calculate the average salary of employees in department 20.
6. Display department averages and replace NULL with zero.
7. Find departments with no employees using IS NULL on a scalar subquery.

### Intermediate Level

8. Find departments without employees using NOT IN.
9. Find departments without employees using NOT EXISTS.
10. Demonstrate the effect of NULL inside a NOT IN subquery.
11. Correct a NOT IN query by filtering NULL values.
12. Find employees whose salary is greater than ANY salary in department 23.
13. Find employees whose salary is greater than ALL salaries in department 23.
14. Display all departments when a NOT IN subquery returns an empty result.
15. Compare EXISTS with SELECT 1 and EXISTS with SELECT NULL.
16. Display the overall employee count and average salary.

### Advanced Level

17. Explain how UNKNOWN affects AND, OR and NOT.
18. Demonstrate NOT IN behavior when a subquery contains NULL.
19. Compare NOT IN and NOT EXISTS when NULL is present.
20. Use COALESCE with a correlated aggregate subquery.
21. Explain the behavior of COUNT, SUM and AVG when a subquery returns no rows.
22. Demonstrate the behavior of ANY and ALL when the inner result contains NULL.
23. Explain how an empty subquery affects IN, NOT IN, ANY, ALL, EXISTS and NOT EXISTS.
24. Use EXPLAIN to inspect a NOT EXISTS query.

### Conceptual and Interview Questions

25. What is NULL in MySQL?
26. What is three-valued logic?
27. What are TRUE, FALSE and UNKNOWN?
28. Why does NULL = NULL not return TRUE?
29. Why should IS NULL be used instead of = NULL?
30. What happens when NOT is applied to UNKNOWN?
31. How does NULL affect AND and OR?
32. Why can NOT IN return no rows when the inner query contains NULL?
33. How can the NOT IN NULL problem be corrected?
34. Why is NOT EXISTS often safer than NOT IN?
35. What is the difference between COUNT(*) and COUNT(column)?
36. What does AVG return when no qualifying values exist?
37. What is the difference between IFNULL and COALESCE?
38. Does EXISTS care whether the subquery selects 1 or NULL?
39. What happens when a scalar subquery returns no rows?
40. What is the difference between an empty subquery result and a subquery result containing NULL?

## 23. Summary

NULL represents missing or unknown information.

MySQL uses three-valued logic when evaluating conditions involving NULL:

- TRUE
- FALSE
- UNKNOWN

Important concepts:

- Use IS NULL and IS NOT NULL to check NULL values.
- Comparisons involving NULL generally produce UNKNOWN.
- NOT UNKNOWN remains UNKNOWN.
- AND and OR follow three-valued logic.
- NOT IN can behave unexpectedly when its subquery returns NULL.
- Filtering NULL from a NOT IN subquery can prevent that problem.
- NOT EXISTS checks whether matching rows exist and is often safer for anti-match queries.
- ANY and ALL can also be affected by NULL comparisons.
- COUNT(*) counts rows, while COUNT(column) ignores NULL values.
- AVG, SUM, MIN and MAX ignore NULL values.
- Aggregate functions can return NULL when no qualifying values are available.
- Scalar subqueries that return no rows produce NULL.
- IFNULL and COALESCE can replace NULL with an alternative value.

**Main concept:** Understanding NULL and three-valued logic is essential for writing correct subqueries, especially when using NOT IN, EXISTS, ANY, ALL and aggregate functions.
