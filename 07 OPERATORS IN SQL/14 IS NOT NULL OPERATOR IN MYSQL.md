# 14 – IS NOT NULL Operator in MySQL

## What Is the IS NOT NULL Operator?

The **IS NOT NULL operator** is used to check whether a column contains a value other than NULL.

In simple words, `IS NOT NULL` retrieves records where the specified column has a value.

It is the opposite of the `IS NULL` operator.

The `IS NOT NULL` operator is commonly used with the `WHERE` clause to exclude records containing NULL values in a particular column.

---

## 1. Syntax of IS NOT NULL Operator

```sql
SELECT column_name
FROM table_name
WHERE column_name IS NOT NULL;
```

**Explanation:**

- `IS NOT NULL` checks whether a column contains a non-NULL value.
- If the column contains a value, the condition is TRUE.
- If the column contains NULL, the condition is FALSE.

---

## 2. IS NOT NULL Operator with a Single Column

We can check whether a particular column contains non-NULL values.

### Example

Display employees whose commission percentage is not NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL;
```

### Explanation

MySQL checks the `COMMISSION_PCT` column for every employee.

- If the commission percentage contains a value, the employee is displayed.
- If the commission percentage is NULL, the employee is not displayed.

**Illustrative Output**

| EMP_ID | F_NAME | COMMISSION_PCT |
|---:|---|---:|
| 3 | Example Employee 1 | 0.10 |
| 4 | Example Employee 2 | 0.15 |

*The output is illustrative. Actual results depend on the records in your EMP table.*

---

## 3. IS NOT NULL Operator with Multiple Columns

We can check multiple columns for non-NULL values using `AND` or `OR`.

### Example 1: Using AND

Display employees whose commission percentage and manager ID are both not NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL
AND MANAGER_ID IS NOT NULL;
```

**Explanation:**

- `COMMISSION_PCT IS NOT NULL` checks whether the commission percentage contains a value.
- `MANAGER_ID IS NOT NULL` checks whether the manager ID contains a value.
- `AND` requires both conditions to be TRUE.

Only employees having non-NULL values in both columns are displayed.

### Example 2: Using OR

Display employees whose commission percentage or manager ID is not NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL
OR MANAGER_ID IS NOT NULL;
```

**Explanation:**

- The first condition checks the commission percentage.
- The second condition checks the manager ID.
- `OR` selects an employee if at least one condition is TRUE.

---

## 4. IS NOT NULL Operator with Numeric Columns

We can use `IS NOT NULL` with numeric columns.

### Example

Display employees whose department ID is not NULL.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IS NOT NULL;
```

### Explanation

The query retrieves employees whose department ID contains a value.

**Important:** A department ID of `0` is also a non-NULL value. `IS NOT NULL` does not exclude zero.

---

## 5. IS NOT NULL Operator with String Columns

We can also use `IS NOT NULL` with string columns.

### Example

Display employees whose phone number is not NULL.

```sql
SELECT EMP_ID, F_NAME, PHONE_NUMBER
FROM EMP
WHERE PHONE_NUMBER IS NOT NULL;
```

### Explanation

The query retrieves employees whose phone number column contains a non-NULL value.

**Important:** An empty string (`''`) and a blank space (`' '`) are also non-NULL values in MySQL.

### Example

```sql
SELECT
    NULL IS NOT NULL AS NULL_CHECK,
    '' IS NOT NULL AS EMPTY_STRING_CHECK,
    ' ' IS NOT NULL AS BLANK_SPACE_CHECK;
```

**Output**

| NULL_CHECK | EMPTY_STRING_CHECK | BLANK_SPACE_CHECK |
|---:|---:|---:|
| 0 | 1 | 1 |

---

## 6. IS NOT NULL Operator with AND and OR

We can combine non-NULL checks with other conditions.

### Example 1: IS NOT NULL with AND

Display employees whose commission percentage is not NULL and whose salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, SALARY, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL
AND SALARY > 20000;
```

**Explanation:**

Both conditions must be TRUE:

1. Commission percentage must not be NULL.
2. Salary must be greater than 20000.

### Example 2: IS NOT NULL with OR

Display employees whose commission percentage is not NULL or whose salary is greater than 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL
OR SALARY > 30000;
```

**Explanation:**

An employee is displayed if at least one condition is TRUE.

---

## 7. IS NOT NULL Operator with ORDER BY

We can use `IS NOT NULL` with `ORDER BY` to sort records after filtering NULL values.

### Example

Display employees whose commission percentage is not NULL and sort them by commission percentage in ascending order.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL
ORDER BY COMMISSION_PCT ASC;
```

### Explanation

1. `COMMISSION_PCT IS NOT NULL` retrieves employees with a commission percentage.
2. `ORDER BY COMMISSION_PCT ASC` sorts the selected employees by commission percentage in ascending order.

---

## 8. IS NOT NULL Operator with COUNT()

We can use `IS NOT NULL` with the aggregate function `COUNT()`.

### Example 1: Count Non-NULL Values Using COUNT(column_name)

```sql
SELECT COUNT(COMMISSION_PCT) AS NON_NULL_COMMISSION_COUNT
FROM EMP;
```

### Explanation

`COUNT(COMMISSION_PCT)` counts only the non-NULL values in the commission percentage column.

### Example 2: Count Non-NULL Values Using WHERE

```sql
SELECT COUNT(*) AS NON_NULL_COMMISSION_COUNT
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL;
```

### Explanation

- `WHERE COMMISSION_PCT IS NOT NULL` filters out rows where the commission percentage is NULL.
- `COUNT(*)` counts all remaining rows.

Both queries return the same count for this column.

---

## 9. IS NOT NULL Operator Compared with != NULL

We cannot use the inequality operator (`!=`) to check whether a value is NOT NULL.

### Incorrect Query

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT != NULL;
```

This does not correctly identify non-NULL values. The comparison evaluates to UNKNOWN.

### Correct Query

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL;
```

This correctly retrieves employees whose commission percentage is not NULL.

### Comparison

| Incorrect | Correct |
|---|---|
| `column_name != NULL` | `column_name IS NOT NULL` |
| Does not correctly test for non-NULL values. | Correctly checks for non-NULL values. |
| Comparison evaluates to UNKNOWN. | Condition is TRUE for non-NULL values. |

---

## 10. IS NOT NULL Operator with Subqueries

We can use `IS NOT NULL` inside a subquery to exclude NULL values from the values returned by that subquery.

### Example

Display employees whose department IDs are present in the DEPT table, excluding NULL department IDs from the subquery.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (
    SELECT DEPT_ID
    FROM DEPT
    WHERE DEPT_ID IS NOT NULL
);
```

### Explanation

**Inner Query:**

```sql
SELECT DEPT_ID
FROM DEPT
WHERE DEPT_ID IS NOT NULL;
```

The inner query returns only non-NULL department IDs.

**Outer Query:**

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IN (...);
```

The outer query retrieves employees whose department IDs match the values returned by the inner query.

---

## 11. Difference Between IS NULL and IS NOT NULL

| IS NULL | IS NOT NULL |
|---|---|
| Checks whether a column contains NULL. | Checks whether a column contains a non-NULL value. |
| Selects rows with NULL values. | Selects rows with non-NULL values. |
| Example: `DEPT_ID IS NULL` | Example: `DEPT_ID IS NOT NULL` |
| Opposite of IS NOT NULL. | Opposite of IS NULL. |

---

## 12. Important Rules to Remember

1. `IS NOT NULL` checks whether a column contains a non-NULL value.
2. It is commonly used with the `WHERE` clause.
3. It can be used with numeric, string, date, and other column types.
4. Use `IS NOT NULL`, not `!= NULL` or `<> NULL`.
5. `IS NULL` checks for NULL values.
6. `AND` combines conditions that must all be TRUE.
7. `OR` combines conditions where at least one must be TRUE.
8. `COUNT(column_name)` counts only non-NULL values.
9. `COUNT(*)` counts all rows in the result, regardless of NULL values in individual columns.
10. Zero, empty strings, and blank spaces are non-NULL values.
11. `IS NOT NULL` can be used inside subqueries to filter out NULL values.

---

# Interview Questions

### 1. What is the IS NOT NULL operator in MySQL?

`IS NOT NULL` checks whether a column contains a value other than NULL.

### 2. What is the syntax of the IS NOT NULL operator?

```sql
SELECT column_name
FROM table_name
WHERE column_name IS NOT NULL;
```

### 3. What is the difference between IS NULL and IS NOT NULL?

- `IS NULL` selects rows containing NULL.
- `IS NOT NULL` selects rows containing non-NULL values.

### 4. Can we use != NULL to check non-NULL values?

No. We must use `IS NOT NULL`.

### 5. Can we use IS NOT NULL with numeric columns?

Yes. It can check non-NULL values in numeric columns.

### 6. Can we use IS NOT NULL with string columns?

Yes. It can check non-NULL values in string columns.

### 7. Is zero considered a non-NULL value?

Yes. Zero is a valid numeric value and is not NULL.

### 8. Is an empty string considered a non-NULL value in MySQL?

Yes. An empty string is a string value, not NULL.

### 9. What is the difference between COUNT(*) and COUNT(column_name)?

- `COUNT(*)` counts all rows.
- `COUNT(column_name)` counts only non-NULL values in that column.

### 10. Can we use IS NOT NULL inside a subquery?

Yes. It can filter out NULL values returned by a subquery.

---

# One-Line Revision

> The IS NOT NULL operator in MySQL checks whether a column contains a value other than NULL and is commonly used with the WHERE clause to retrieve records with available values.
