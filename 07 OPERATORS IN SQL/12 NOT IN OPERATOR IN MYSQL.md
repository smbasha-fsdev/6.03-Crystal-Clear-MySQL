# 12 – NOT IN Operator in MySQL

## What Is the NOT IN Operator?

The **NOT IN operator** is used to check whether a value does not match any value in a specified list.

In simple words, `NOT IN` selects records whose column values are not present in the given list.

It is the opposite of the `IN` operator.

The `NOT IN` operator is commonly used with the `WHERE` clause to exclude specific values from the result.

---

## 1. Syntax of NOT IN Operator

```sql
SELECT column_name
FROM table_name
WHERE column_name NOT IN (value1, value2, value3, ...);
```

**Explanation:**

- `NOT IN` specifies a list of values to exclude.
- The list is enclosed within parentheses.
- Values are separated by commas.
- If the column value does not match any value in the list, the row is selected.

---

## 2. NOT IN Operator with Numeric Values

We can use `NOT IN` to exclude multiple numeric values.

### Example

Display employees whose department IDs are not 20, 30, or 40.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (20, 30, 40);
```

### Explanation

MySQL checks each employee's department ID against the following values:

- 20
- 30
- 40

If the department ID does not match any of these values, the employee is displayed.

**Illustrative Output**

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 1 | Example Employee 1 | 10 |
| 2 | Example Employee 2 | 50 |

*The rows above illustrate the filtering behavior. Actual results depend on the records in your EMP table.*

---

## 3. NOT IN Operator with String Values

We can use `NOT IN` to exclude specific string values.

### Example

Display employees whose job IDs are not `IT_PROG`, `SA_REP`, or `ST_CLERK`.

```sql
SELECT EMP_ID, F_NAME, JOB_ID
FROM EMP
WHERE JOB_ID NOT IN ('IT_PROG', 'SA_REP', 'ST_CLERK');
```

### Explanation

MySQL checks whether each employee's job ID is different from all three listed job IDs.

- Employees with job ID `IT_PROG` are excluded.
- Employees with job ID `SA_REP` are excluded.
- Employees with job ID `ST_CLERK` are excluded.
- Employees with other job IDs are selected.

**Note:** String comparison behavior depends on the column's collation.

---

## 4. NOT IN Operator with Multiple Values

We can specify more than two values inside the `NOT IN` list.

### Example

Display employees whose salary is not 9500, 12000, 18000, or 25000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY NOT IN (9500, 12000, 18000, 25000);
```

### Explanation

The query excludes employees whose salary matches any one of the following values:

- 9500
- 12000
- 18000
- 25000

Employees with other salary values are selected.

**Remember:** `NOT IN` excludes exact matching values. It does not exclude a continuous range.

---

## 5. NOT IN Operator with WHERE and AND

We can combine `NOT IN` with other conditions using `AND`.

### Example

Display employees who do not belong to department 20 or 30 and whose salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID NOT IN (20, 30)
AND SALARY > 20000;
```

### Explanation

1. `DEPT_ID NOT IN (20, 30)` excludes employees belonging to departments 20 and 30.
2. `SALARY > 20000` checks whether the salary is greater than 20000.
3. `AND` requires both conditions to be TRUE.

Only employees satisfying both conditions are displayed.

---

## 6. NOT IN Operator with OR

We can also combine `NOT IN` with other conditions using `OR`.

### Example

Display employees who do not belong to department 20 or 30, or whose salary is greater than 30000.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID, SALARY
FROM EMP
WHERE DEPT_ID NOT IN (20, 30)
OR SALARY > 30000;
```

### Explanation

- The first condition selects employees whose department IDs are neither 20 nor 30.
- The second condition selects employees whose salary is greater than 30000.
- `OR` returns rows satisfying at least one condition.

---

## 7. NOT IN Operator with NULL Values

**Important:** NULL requires special attention when using `NOT IN`.

In SQL, comparisons involving NULL produce UNKNOWN rather than TRUE or FALSE.

If the `NOT IN` list contains NULL, a value that does not match the other listed values cannot be confirmed as different from NULL. The result becomes UNKNOWN.

### Example 1: Excluding Normal Values

```sql
SELECT 10 NOT IN (20, 30, 40) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

The value 10 does not match any listed value, so the result is TRUE.

### Example 2: Matching a Value in the List

```sql
SELECT 20 NOT IN (20, 30, 40) AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

The value 20 matches a listed value, so the result is FALSE.

### Example 3: No Match but NULL in the List

```sql
SELECT 10 NOT IN (20, 30, NULL) AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

The value 10 does not match 20 or 30. However, comparison with NULL is UNKNOWN. Therefore, the overall result is UNKNOWN.

### Example 4: NULL Compared with NOT IN

```sql
SELECT NULL NOT IN (10, 20, 30) AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

A NULL value cannot be determined to be different from the listed values.

### Important Warning: NOT IN with a Subquery

Consider this query:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (
    SELECT DEPT_ID
    FROM DEPT
);
```

If the subquery returns even one NULL value, the `NOT IN` condition can become UNKNOWN for nonmatching department IDs. Consequently, the query may return no rows.

To avoid this problem, filter out NULL values inside the subquery when NULL values are not intended to participate:

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_ID IS NOT NULL
);
```

**Remember:** A NULL value in a `NOT IN` list or subquery can change the result unexpectedly.

---

## 8. NOT IN Operator with a Subquery

We can use a subquery inside the `NOT IN` operator.

The inner query returns a list of values. The outer query selects rows whose values are not present in that list.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name NOT IN (
    SELECT column_name
    FROM another_table
);
```

### Example

Display employees who do not belong to departments named IT or Sales.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_NAME IN ('IT', 'Sales')
      AND DEPT_ID IS NOT NULL
);
```

### Explanation

**Inner Query:**

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_NAME IN ('IT', 'Sales')
  AND DEPT_ID IS NOT NULL;
```

The inner query retrieves department IDs for departments named IT or Sales and excludes NULL department IDs.

**Outer Query:**

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (...);
```

The outer query retrieves employees whose department IDs do not match any department ID returned by the inner query.

**Important:** The department names in this example are illustrative. They must match the actual values stored in your DEPT table.

---

## 9. NOT IN Operator with Multiple-Column Conditions

MySQL supports row comparisons using `NOT IN`.

This allows us to exclude specific combinations of values.

### Example

```sql
SELECT *
FROM EMP
WHERE (DEPT_ID, JOB_ID) NOT IN (
    (20, 'IT_PROG'),
    (30, 'SA_REP')
);
```

### Explanation

The query excludes these combinations:

- Department 20 with job ID `IT_PROG`.
- Department 30 with job ID `SA_REP`.

Other combinations are selected, subject to SQL NULL comparison rules.

**Important:** This is different from using separate `NOT IN` conditions on each column.

For example:

```sql
WHERE DEPT_ID NOT IN (20, 30)
AND JOB_ID NOT IN ('IT_PROG', 'SA_REP')
```

This excludes every row having department 20 or 30 and every row having either of those job IDs. It does not mean the same thing as excluding only the two specified combinations.

---

## 10. NOT IN Operator Compared with AND

The `NOT IN` operator can replace multiple inequality conditions joined using `AND`.

### Using NOT IN

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID NOT IN (20, 30, 40);
```

### Using AND

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID <> 20
AND DEPT_ID <> 30
AND DEPT_ID <> 40;
```

Both queries express the same exclusion condition for non-NULL department IDs.

| NOT IN | AND |
|---|---|
| `DEPT_ID NOT IN (20, 30, 40)` | `DEPT_ID <> 20 AND DEPT_ID <> 30 AND DEPT_ID <> 40` |
| Shorter and easier to read for multiple excluded values. | Requires separate inequality conditions. |
| Useful for excluding a list of values. | Useful for combining different conditions. |

**NULL behavior:** Both forms exclude NULL department IDs in a `WHERE` condition because their comparisons evaluate to UNKNOWN.

---

## 11. NOT IN Operator with an Empty List

An empty `NOT IN` list is not valid MySQL syntax.

For example:

```sql
SELECT *
FROM EMP
WHERE DEPT_ID NOT IN ();
```

This produces a syntax error.

If an application builds a `NOT IN` list dynamically, it should handle the empty-list case before generating the SQL query.

---

## 12. Difference Between IN and NOT IN

| IN | NOT IN |
|---|---|
| Checks whether a value matches any listed value. | Checks whether a value does not match any listed value. |
| Selects matching records. | Selects nonmatching records. |
| Example: `DEPT_ID IN (20, 30)` | Example: `DEPT_ID NOT IN (20, 30)` |
| Similar to equality conditions joined by OR. | Similar to inequality conditions joined by AND. |

---

## 13. Important Rules to Remember

1. `NOT IN` checks whether a value does not match any value in a specified list.
2. It is the opposite of the `IN` operator.
3. Values inside the list are separated by commas and enclosed in parentheses.
4. It can be used with numeric and string values.
5. It can be combined with `AND` and `OR`.
6. It can be used with subqueries.
7. MySQL supports row comparisons using multiple-column `NOT IN` conditions.
8. An empty `NOT IN ()` list is invalid syntax.
9. NULL values can cause the condition to evaluate to UNKNOWN.
10. A NULL returned by a subquery can cause unexpected results.
11. Use `IS NOT NULL` to exclude NULL values from a subquery result when appropriate.
12. A NULL column value does not satisfy a `NOT IN` condition in a `WHERE` clause.

---

# Interview Questions

### 1. What is the NOT IN operator in MySQL?

`NOT IN` checks whether a value does not match any value in a specified list.

### 2. What is the syntax of the NOT IN operator?

```sql
SELECT column_name
FROM table_name
WHERE column_name NOT IN (value1, value2, value3);
```

### 3. What is the difference between IN and NOT IN?

`IN` selects matching values, whereas `NOT IN` selects values that do not match the specified list.

### 4. Can we use NOT IN with numeric values?

Yes. We can specify multiple numeric values inside the `NOT IN` list.

### 5. Can we use NOT IN with string values?

Yes. String values must be enclosed in quotes.

### 6. Can we use a subquery inside NOT IN?

Yes. A subquery can return a list of values that the outer query excludes.

### 7. What happens if a NOT IN list contains NULL?

If no ordinary value matches, the presence of NULL can make the result UNKNOWN instead of TRUE.

### 8. Why can NOT IN with a subquery return no rows unexpectedly?

If the subquery returns NULL, nonmatching comparisons can evaluate to UNKNOWN. A `WHERE` clause does not select rows whose condition is UNKNOWN.

### 9. How can we avoid the NULL problem in NOT IN subqueries?

Filter out NULL values inside the subquery using `IS NOT NULL`, when that matches the intended logic.

### 10. Can we use multiple columns with NOT IN in MySQL?

Yes. MySQL supports row comparisons, allowing specific combinations of column values to be excluded.

### 11. Is an empty NOT IN list valid in MySQL?

No. An empty `NOT IN ()` list produces a syntax error.

### 12. Which operator is commonly used as an alternative to NOT IN?

Multiple inequality conditions joined by `AND` can express the same exclusion condition for non-NULL values.

---

# One-Line Revision

> The NOT IN operator in MySQL excludes records whose column values match any value in a specified list and is commonly used as a shorter alternative to multiple inequality conditions joined by AND.
