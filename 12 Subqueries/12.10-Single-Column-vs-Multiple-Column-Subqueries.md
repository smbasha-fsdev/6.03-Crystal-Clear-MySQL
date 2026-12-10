# 12.10 Single-Column vs Multiple-Column Subqueries

## 1. Introduction

Subqueries can return one column or multiple columns from their inner query.

The number of columns returned by a subquery determines how we can use its result in the outer query.

There are two important types:

1. **Single-column subquery:** The inner query returns only one column.
2. **Multiple-column subquery:** The inner query returns two or more columns.

These terms describe the number of columns returned by the inner query. They do not tell us how many rows the inner query returns.

A subquery can return:

- One column and one row.
- One column and multiple rows.
- Multiple columns and one row.
- Multiple columns and multiple rows.

Understanding this difference is important when choosing comparison operators and writing subqueries.

## 2. What Is a Single-Column Subquery?

A single-column subquery is a subquery that returns only one column.

### Syntax

```sql
SELECT column_names
FROM table_name
WHERE column_name operator
      (SELECT one_column
       FROM another_table
       WHERE condition);
```

The inner query returns one column.

That column's result is used by the outer query according to the operator.

### Example

**Requirement:** Display employees who belong to departments having at least one employee earning more than 50000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM EMP
       WHERE SALARY > 50000)
ORDER BY EMP_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

This query returns one column: `DEPT_ID`.

### Inner Query Output

| DEPT_ID |
|---:|
| 22 |
| 24 |
| 22 |
| 110 |
| 24 |

The inner query returns five rows and one column.

Department 22 appears twice because two employees in that department satisfy the salary condition. Department 24 also appears twice.

### Step 2: Understand the Outer Query

The outer query checks whether each employee's `DEPT_ID` is present in the inner query result.

The `IN` operator checks membership in the returned values.

The distinct department IDs represented in the inner result are 22, 24 and 110.

Therefore, employees belonging to these three departments are returned.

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
| 14 | Mamatha | 23 |
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

**Correction:** The department IDs in the inner query are 22, 24 and 110. Department 23 is not included. Therefore, Mamatha (EMP_ID 14) must not appear in the final result.

The correct final output is:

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
| 17 | Pankaj | 22 |
| 18 | Janardhan | 22 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

### Important Observation

The inner query returns five rows and one column.

Therefore, this is a **single-column, multiple-row subquery**.

The repeated values do not cause duplicate employee records in the outer result because `IN` checks whether a value is present; it does not join every matching inner row to the outer row.

## 3. Single-Column Subquery Returning One Row

A single-column subquery can also return only one row.

For example, an aggregate function without GROUP BY normally returns one row.

### Requirement

Display employees earning more than the overall average salary.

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

### Inner Query Output

| AVG(SALARY) |
|---:|
| 35552.6316 |

The inner query returns one column and one row.

### Step 2: Outer Query

The outer query compares every employee's salary with the overall average salary.

The condition is:

```sql
SALARY > 35552.6316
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

### Important

Because the inner query returns one row and one column, its result can be used as a single value with comparison operators such as:

- `=`
- `!=`
- `>`
- `<`
- `>=`
- `<=`

The comparison must be logically appropriate for the returned value.

## 4. What Is a Multiple-Column Subquery?

A multiple-column subquery is a subquery that returns two or more columns.

It is also called a **multi-column subquery**.

Instead of returning only one value or one list of values, the inner query returns a combination of related column values.

### General Syntax

```sql
SELECT column_names
FROM table_name
WHERE (column1, column2) IN
      (SELECT column1, column2
       FROM another_table
       WHERE condition);
```

Here:

- The outer query uses two columns together.
- The inner query returns the corresponding two columns.
- MySQL compares the column combinations as a row.

The number and order of columns on both sides must match.

## 5. Multiple-Column Subquery Using IN

### Requirement

Display employees whose department ID and job ID combination matches a combination belonging to an employee earning more than 50000.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID, SALARY
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE SALARY > 50000)
ORDER BY EMP_ID;
```

### Step 1: Understand the Inner Query

```sql
SELECT DEPT_ID, JOB_ID
FROM EMP
WHERE SALARY > 50000;
```

The inner query returns two columns:

- `DEPT_ID`
- `JOB_ID`

### Inner Query Output

| DEPT_ID | JOB_ID |
|---:|---|
| 24 | AD_VP |
| 22 | ST_MAN |
| 110 | ST_CLERK |
| 24 | ST_CLERK |

There are four qualifying employees:

| EMP_ID | F_NAME | DEPT_ID | JOB_ID | SALARY |
|---:|---|---:|---|---:|
| 3 | DEEP | 24 | AD_VP | 55000 |
| 7 | Shashi | 22 | ST_MAN | 85000 |
| 10 | Adam | 110 | ST_CLERK | 53000 |
| 11 | Meghana | 24 | ST_CLERK | 53000 |

The inner query returns four rows and two columns.

### Step 2: Understand the Outer Query

The outer query checks two values together:

```sql
(DEPT_ID, JOB_ID)
```

It compares that pair against the pairs returned by the inner query.

For example:

- `(22, 'ST_MAN')` is a matching pair.
- `(24, 'ST_CLERK')` is a matching pair.
- `(23, 'SA_MAN')` is not a matching pair.
- `(110, 'AC_MGR')` is not a matching pair.

Both column values must match the same returned combination.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | JOB_ID | SALARY |
|---:|---|---:|---|---:|
| 3 | DEEP | 24 | AD_VP | 55000 |
| 7 | Shashi | 22 | ST_MAN | 85000 |
| 10 | Adam | 110 | ST_CLERK | 53000 |
| 11 | Meghana | 24 | ST_CLERK | 53000 |

### Explanation

The inner query returns four department and job combinations.

The outer query finds employees whose combination matches one of those returned pairs.

The department ID alone is not enough. The job ID must also match.

For example, department 22 has employees with different job IDs. Only an employee with the matching pair `(22, 'ST_MAN')` satisfies that particular combination.

## 6. Multiple-Column Subquery Returning One Row

A multiple-column subquery can also return one row containing multiple column values.

### Requirement

Display employees who have the same department ID and job ID as employee 7.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID
FROM EMP
WHERE (DEPT_ID, JOB_ID) =
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE EMP_ID = 7);
```

### Step 1: Inner Query

```sql
SELECT DEPT_ID, JOB_ID
FROM EMP
WHERE EMP_ID = 7;
```

### Inner Query Output

| DEPT_ID | JOB_ID |
|---:|---|
| 22 | ST_MAN |

The inner query returns one row and two columns.

### Step 2: Outer Query

The outer query compares:

```sql
(DEPT_ID, JOB_ID) = (22, 'ST_MAN')
```

Both values must match.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | JOB_ID |
|---:|---|---:|---|
| 7 | Shashi | 22 | ST_MAN |

### Important

The `=` operator is suitable here because the inner query returns exactly one row containing two columns.

If the inner query returns more than one row, using `=` this way causes an error.

For multiple rows, use a suitable multiple-row comparison such as `IN`.

## 7. Comparing One Column vs Multiple Columns

Consider these two queries.

### Single-Column Comparison

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN
      (SELECT DEPT_ID
       FROM EMP
       WHERE SALARY > 50000);
```

The outer query compares only the department ID.

### Multiple-Column Comparison

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE SALARY > 50000);
```

The outer query compares both department ID and job ID together.

### Difference in Meaning

Suppose the inner query returns:

| DEPT_ID | JOB_ID |
|---:|---|
| 22 | ST_MAN |
| 24 | AD_VP |

With a single-column comparison using only `DEPT_ID`, every employee in department 22 or 24 can match.

With a multiple-column comparison, only employees with these exact combinations can match:

- Department 22 and job ST_MAN.
- Department 24 and job AD_VP.

The multiple-column comparison is more specific because it checks the combination of values.

## 8. Single-Column Subquery vs Multiple-Column Subquery

| Feature | Single-Column Subquery | Multiple-Column Subquery |
|---|---|---|
| Number of columns returned | One | Two or more |
| Result structure | One column of values | Combinations of column values |
| Example output | 22, 24, 110 | (22, ST_MAN), (24, AD_VP) |
| Common comparison | `IN`, `NOT IN`, scalar operators | Row comparisons such as `(col1, col2) IN (...)` |
| Matching logic | Checks one column value | Checks multiple column values together |
| Column order | One selected column | Corresponding column order must match |
| Typical use | Find employees in selected departments | Find employees with matching department and job combinations |

## 9. Important Difference: Number of Columns vs Number of Rows

This is one of the most important concepts in subqueries.

Do not confuse a multiple-column subquery with a multiple-row subquery.

They describe two different things.

### Case 1: One Column and One Row

```sql
SELECT AVG(SALARY)
FROM EMP;
```

This returns one column and one row.

### Case 2: One Column and Multiple Rows

```sql
SELECT DEPT_ID
FROM EMP
WHERE SALARY > 50000;
```

This returns one column and multiple rows.

### Case 3: Multiple Columns and One Row

```sql
SELECT DEPT_ID, JOB_ID
FROM EMP
WHERE EMP_ID = 7;
```

This returns two columns and one row.

### Case 4: Multiple Columns and Multiple Rows

```sql
SELECT DEPT_ID, JOB_ID
FROM EMP
WHERE SALARY > 50000;
```

This returns two columns and multiple rows.

### Summary Table

| Case | Columns | Rows | Type |
|---|---:|---:|---|
| 1 | 1 | 1 | Single-column, single-row |
| 2 | 1 | Multiple | Single-column, multiple-row |
| 3 | Multiple | 1 | Multiple-column, single-row |
| 4 | Multiple | Multiple | Multiple-column, multiple-row |

Remember:

- **Column count** tells us how many values are present in each returned row.
- **Row count** tells us how many result rows the inner query produces.

## 10. Column Count and Order Must Match

When using a row comparison, the number of columns on both sides must match.

### Correct Example

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE SALARY > 50000);
```

Both sides contain two columns.

### Incorrect Example

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT DEPT_ID
       FROM EMP
       WHERE SALARY > 50000);
```

The outer comparison contains two columns, but the inner query returns only one.

This causes a column-count mismatch error.

### Incorrect Column Order

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT JOB_ID, DEPT_ID
       FROM EMP
       WHERE SALARY > 50000);
```

Although both sides contain two columns, their meanings and data types are in the wrong order.

The first inner column must correspond to the first outer column, and the second inner column must correspond to the second outer column.

Use matching column order.

## 11. Multiple-Column Subqueries with NOT IN

Multiple-column subqueries can also be used with `NOT IN`.

### Requirement

Display employees whose department ID and job ID combination does not match any combination belonging to employees earning more than 50000.

### Query

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID
FROM EMP
WHERE (DEPT_ID, JOB_ID) NOT IN
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE SALARY > 50000)
ORDER BY EMP_ID;
```

### Explanation

The inner query returns the department and job combinations belonging to employees earning more than 50000.

The outer query excludes employees whose combination matches any of those pairs.

### Final Output

| EMP_ID | F_NAME | DEPT_ID | JOB_ID |
|---:|---|---:|---|
| 1 | Akash | 21 | AD_PRES |
| 2 | Prabhakaran | 22 | AD_VP |
| 4 | Ashwin | 110 | IT_PROG |
| 5 | John | 25 | IT_PROG |
| 8 | Andy | 22 | ST_CLERK |
| 9 | Daniel | 23 | ST_CLERK |
| 12 | Madavan | 23 | SA_MAN |
| 13 | Braven | 22 | SA_REP |
| 14 | Mamatha | 23 | SA_REP |
| 15 | Savitha | 24 | SA_REP |
| 16 | Mrudul | 23 | AD_ASST |
| 17 | Pankaj | 22 | MD_MAN |
| 18 | Janardhan | 22 | MD_REP |
| 19 | Sardhar | 110 | AC_MGR |
| 20 | Jinnath | 110 | AC_ACCOUNT |

The four matching combinations are excluded from the result.

**NULL caution:** `NOT IN` can produce unexpected results if the subquery returns NULL values. Understand NULL behavior before using `NOT IN`. This applies to row comparisons too.

## 12. Multiple-Column Subquery vs JOIN

A multiple-column subquery and a JOIN can sometimes express similar matching requirements.

### Using a Multiple-Column Subquery

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, JOB_ID
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE SALARY > 50000)
ORDER BY EMP_ID;
```

### Using EXISTS

```sql
SELECT E1.EMP_ID, E1.F_NAME, E1.DEPT_ID, E1.JOB_ID
FROM EMP E1
WHERE EXISTS
      (SELECT 1
       FROM EMP E2
       WHERE E2.DEPT_ID = E1.DEPT_ID
       AND E2.JOB_ID = E1.JOB_ID
       AND E2.SALARY > 50000)
ORDER BY E1.EMP_ID;
```

Both queries check whether an employee has a department and job combination belonging to an employee earning more than 50000.

### Main Difference

- The row comparison with `IN` compares a combination of values against the inner query result.
- `EXISTS` checks whether a matching row satisfies the conditions.

Both are useful. Choose the form that makes the requirement easiest to understand.

## 13. Can a Multiple-Column Subquery Be Used as a Single Value?

No.

A subquery returning multiple columns cannot be used where MySQL expects one scalar value.

### Incorrect Example

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE SALARY >
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE EMP_ID = 7);
```

The outer condition expects one value to compare with SALARY.

But the inner query returns two columns.

This is not a valid scalar comparison.

### Correct Single-Column Example

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE SALARY >
      (SELECT SALARY
       FROM EMP
       WHERE EMP_ID = 7);
```

The inner query returns one column and one row.

The outer query can compare each employee's salary with that returned salary.

### Correct Multiple-Column Example

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE (DEPT_ID, JOB_ID) =
      (SELECT DEPT_ID, JOB_ID
       FROM EMP
       WHERE EMP_ID = 7);
```

The outer query compares two columns with two corresponding values.

## 14. Important Rules to Remember

1. A single-column subquery returns one column.
2. A multiple-column subquery returns two or more columns.
3. Both types can return one row or multiple rows.
4. A scalar comparison such as `SALARY > (subquery)` requires a single-column, single-row result.
5. `IN` can be used with a single-column subquery returning multiple rows.
6. MySQL supports row comparisons such as `(DEPT_ID, JOB_ID) IN (subquery)`.
7. The number of columns on both sides of a row comparison must match.
8. Corresponding columns must be in the correct order.
9. A multiple-column subquery cannot be used directly as a single scalar value.
10. `NOT IN` requires care when NULL values may be returned.
11. A multiple-column subquery compares combinations of values, not each column independently.
12. The number of columns and number of rows are separate concepts.

## 15. Practice Questions

Use only the established EMP, DEPT and J_GRADE tables and their original columns and records.

### Basic Level

1. Display employees whose department ID belongs to the department IDs returned by a single-column subquery.
2. Display employees earning more than the overall average salary using a single-column subquery.
3. Display employees whose department ID and job ID combination matches employee 7.
4. Display employees whose department ID and job ID combination matches any employee earning more than 50000.
5. Display employees whose department and job combination does not match the combinations returned by employees earning more than 50000.

### Intermediate Level

6. Write a single-column subquery that returns multiple rows.
7. Write a multiple-column subquery that returns multiple rows.
8. Write a multiple-column subquery that returns exactly one row.
9. Find the difference between comparing only DEPT_ID and comparing `(DEPT_ID, JOB_ID)`.
10. Rewrite a multiple-column `IN` query using `EXISTS`.
11. Explain why column order matters in row comparisons.
12. Explain why a two-column subquery cannot be used in a scalar salary comparison.

### Interview and Concept Questions

13. What is a single-column subquery?
14. What is a multiple-column subquery?
15. What is the difference between a single-row subquery and a single-column subquery?
16. Can a single-column subquery return multiple rows?
17. Can a multiple-column subquery return one row?
18. What is a row comparison in MySQL?
19. Can we use IN with multiple-column subqueries?
20. What happens if the number of columns does not match?
21. Why must the column order match?
22. Can we use NOT IN with multiple-column subqueries?
23. What is the difference between a multiple-column subquery and a multiple-row subquery?
24. Can a multiple-column subquery be used as a scalar value?

## 16. Summary

### Single-Column Subquery

- Returns only one column.
- Can return one row or multiple rows.
- Commonly used with scalar comparison operators, IN and NOT IN.
- Useful when the requirement depends on one column value.

### Multiple-Column Subquery

- Returns two or more columns.
- Can return one row or multiple rows.
- Can be used with row comparisons such as `(column1, column2) IN (subquery)`.
- Compares related column values together.
- Requires matching column counts and corresponding column order.

### Main Concept

A single-column subquery compares one column value at a time.

A multiple-column subquery compares a combination of column values together.

Always identify both the number of columns and the number of rows returned by the inner query before choosing the outer comparison operator.
