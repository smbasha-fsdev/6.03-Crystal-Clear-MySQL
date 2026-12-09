# 11 – IN Operator in MySQL

## What Is the IN Operator?

The **IN operator** is used to check whether a value matches any value in a specified list.

In simple words, `IN` checks whether a column value is present in the given list of values.

If a value matches at least one value in the list, the condition is TRUE.

The `IN` operator is commonly used with the `WHERE` clause to filter records.

---

## 1. Syntax of IN Operator

```sql
SELECT column_name
FROM table_name
WHERE column_name IN (value1, value2, value3, ...);
```

**Explanation:**

- `IN` specifies a list of values to compare.
- The list is enclosed within parentheses.
- Values are separated by commas.
- If the column value matches any one of the listed values, the row is selected.

---

## 2. IN Operator with Numeric Values

We can use `IN` to retrieve records matching any one of multiple numeric values.

### Example

Display employees whose department IDs are 20, 30, or 40.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (20, 30, 40);
```

### Explanation

MySQL checks each employee's department ID against the following values:

- 20
- 30
- 40

If the department ID matches any one of these values, the employee is displayed.

**Illustrative Output**

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 5 | John | 20 |
| 8 | Andy | 30 |
| 9 | Daniel | 40 |

*The actual output depends on the department IDs present in your EMP table.*

---

## 3. IN Operator with String Values

We can also use `IN` to compare string values.

### Example

Display employees whose job IDs are `IT_PROG`, `SA_REP`, or `ST_CLERK`.

```sql
SELECT EMP_ID, F_NAME, JOB_ID
FROM EMP
WHERE JOB_ID IN ('IT_PROG', 'SA_REP', 'ST_CLERK');
```

### Explanation

MySQL checks whether the employee's job ID matches any one of the three specified job IDs.

- If the job ID is `IT_PROG`, the row is selected.
- If the job ID is `SA_REP`, the row is selected.
- If the job ID is `ST_CLERK`, the row is selected.
- If the job ID does not match any listed value, the row is not selected.

**Note:** String comparison behavior depends on the column's collation.

---

## 4. IN Operator with Multiple Values

We can specify more than two values inside the `IN` list.

### Example

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY IN (9500, 12000, 18000, 25000);
```

### Explanation

The query retrieves employees whose salary matches any one of the following values:

- 9500
- 12000
- 18000
- 25000

Only exact matching salary values are selected.

**Remember:** `IN` checks for matching values. It does not check whether a value falls within a continuous range.

---

## 5. IN Operator with WHERE and AND

We can combine `IN` with other conditions using `AND`.

### Example

Display employees whose department ID is 20 or 30 and whose salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (20, 30)
AND SALARY > 20000;
```

### Explanation

1. `DEPT_ID IN (20, 30)` checks whether the employee belongs to department 20 or 30.
2. `SALARY > 20000` checks whether the salary is greater than 20000.
3. `AND` requires both conditions to be TRUE.

Only employees satisfying both conditions are displayed.

---

## 6. IN Operator with OR

We can also combine `IN` with other conditions using `OR`.

### Example

Display employees whose department ID is 20 or 30, or whose salary is greater than 30000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID IN (20, 30)
OR SALARY > 30000;
```

### Explanation

- The first condition checks whether the department ID is 20 or 30.
- The second condition checks whether the salary is greater than 30000.
- `OR` returns rows satisfying at least one condition.

---

## 7. IN Operator with NULL Values

An `IN` list can contain NULL, but NULL does not behave like an ordinary value in equality comparisons.

### Example 1: Matching a Normal Value

```sql
SELECT 10 IN (10, 20, 30) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

The value 10 matches one of the listed values, so the result is TRUE.

### Example 2: No Match and No NULL in the List

```sql
SELECT 40 IN (10, 20, 30) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

The value 40 does not match any listed value, so the result is FALSE.

### Example 3: No Match but NULL in the List

```sql
SELECT 40 IN (10, 20, NULL) AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

The value 40 does not match 10 or 20. The comparison with NULL is UNKNOWN, so the overall result is UNKNOWN.

### Example 4: NULL Compared with an IN List

```sql
SELECT NULL IN (10, 20, 30) AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

A NULL value cannot be determined to match any of the listed values.

**Important:** Use `IS NULL` to check NULL values rather than including NULL in an `IN` list.

---

## 8. IN Operator with a Subquery

We can use a subquery inside the `IN` operator.

A subquery is a query written inside another SQL query.

The inner query returns a list of values, and the outer query checks whether its column value matches any value returned by the inner query.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name IN (
    SELECT column_name
    FROM another_table
);
```

### Example

Display employees who belong to departments whose names are `IT` or `Sales`.

Assume the DEPT table contains the department names and department IDs.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME IN ('IT', 'Sales')
);
```

### Explanation

**Inner Query:**

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Sales');
```

The inner query retrieves the department IDs for departments named IT or Sales.

**Outer Query:**

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (...);
```

The outer query retrieves employees whose department IDs match any ID returned by the inner query.

**Important:** The actual department names must match the values present in your DEPT table. This example assumes that the table contains departments named `IT` and `Sales`.

---

## 9. IN Operator with Multiple-Column Conditions

MySQL also supports row comparisons with `IN`.

This allows us to compare combinations of values rather than a single column.

### Example

```sql
SELECT *
FROM EMP
WHERE (DEPT_ID, JOB_ID) IN (
    (20, 'IT_PROG'),
    (30, 'SA_REP')
);
```

### Explanation

MySQL checks the combination of `DEPT_ID` and `JOB_ID`.

The following combinations are accepted:

- Department 20 with job ID `IT_PROG`.
- Department 30 with job ID `SA_REP`.

A row must match one of the specified combinations.

**Important:** This is different from checking each column independently with separate `IN` conditions.

For example:

```sql
WHERE DEPT_ID IN (20, 30)
AND JOB_ID IN ('IT_PROG', 'SA_REP')
```

This condition can accept all four combinations of those values, whereas the row comparison accepts only the two combinations explicitly listed.

---

## 10. IN Operator Compared with OR

The `IN` operator can replace multiple equality conditions joined using `OR`.

### Using IN

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (20, 30, 40);
```

### Using OR

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID = 20
OR DEPT_ID = 30
OR DEPT_ID = 40;
```

Both queries express the same matching condition.

| IN | OR |
|---|---|
| `DEPT_ID IN (20, 30, 40)` | `DEPT_ID = 20 OR DEPT_ID = 30 OR DEPT_ID = 40` |
| Shorter and easier to read for a list of values. | Requires separate equality conditions. |
| Useful for comparing against multiple values. | Useful for combining different conditions. |

---

## 11. IN Operator with an Empty List

An empty `IN` list is not valid MySQL syntax.

For example:

```sql
SELECT *
FROM EMP
WHERE DEPT_ID IN ();
```

This produces a syntax error.

If an application builds an `IN` list dynamically, it should handle the empty-list case before generating the SQL query.

---

## 12. Important Rules to Remember

1. `IN` checks whether a value matches any value in a specified list.
2. Values inside the list are separated by commas and enclosed in parentheses.
3. It can be used with numeric and string values.
4. It can be combined with `AND` and `OR`.
5. It can be used with subqueries.
6. MySQL supports row comparisons using multiple-column `IN` conditions.
7. An empty `IN` list is invalid syntax.
8. NULL values in an `IN` list can cause an UNKNOWN result when no matching value is found.
9. Use `IS NULL` to check for NULL values.
10. `IN` can replace multiple equality conditions joined by `OR`.

---

# Interview Questions

### 1. What is the IN operator in MySQL?

`IN` checks whether a value matches any value in a specified list.

### 2. What is the syntax of the IN operator?

```sql
SELECT column_name
FROM table_name
WHERE column_name IN (value1, value2, value3);
```

### 3. Can we use IN with numeric values?

Yes. We can specify multiple numeric values inside the `IN` list.

### 4. Can we use IN with string values?

Yes. String values must be enclosed in quotes.

### 5. What is the difference between IN and OR?

`IN` provides a shorter way to compare one column against multiple values, whereas `OR` combines separate conditions.

### 6. Can we use a subquery inside IN?

Yes. A subquery can return a list of values that the outer query compares against.

### 7. What happens if an IN list contains NULL?

If no listed value matches and NULL is present, the result can be UNKNOWN rather than FALSE.

### 8. Can we use multiple columns with IN in MySQL?

Yes. MySQL supports row comparisons, allowing combinations of column values to be checked against a list of row values.

### 9. Is an empty IN list valid in MySQL?

No. An empty `IN ()` list produces a syntax error.

### 10. Does IN check a continuous range of values?

No. It checks membership in a specific list. Use `BETWEEN` when checking a continuous range.

---

# One-Line Revision

> The IN operator in MySQL checks whether a value matches any value in a specified list and is commonly used as a shorter alternative to multiple equality conditions joined by OR.
