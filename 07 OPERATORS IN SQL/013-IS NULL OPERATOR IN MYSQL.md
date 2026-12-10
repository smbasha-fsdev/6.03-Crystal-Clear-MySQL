# 13 – IS NULL Operator in MySQL

## What Is the IS NULL Operator?

The **IS NULL operator** is used to check whether a column contains a NULL value.

In simple words, `IS NULL` identifies records where a column has no value stored (NULL).

NULL represents a missing, unknown, or unavailable value. It is different from:

- Zero (`0`)
- An empty string (`''`)
- A blank space (`' '`)
- The word `'NULL'` stored as text

The `IS NULL` operator is commonly used with the `WHERE` clause to retrieve records containing NULL values.

---

## 1. Syntax of IS NULL Operator

```sql
SELECT column_name
FROM table_name
WHERE column_name IS NULL;
```

**Explanation:**

- `IS` is used to test a NULL value.
- `NULL` represents an unknown or missing value.
- The condition is TRUE when the specified column contains NULL.
- The condition is FALSE when the column contains a non-NULL value.

**Important:** We must use `IS NULL` to check NULL values. We should not use `= NULL`.

---

## 2. IS NULL Operator with a Single Column

We can check whether a particular column contains NULL values.

### Example

Display employees whose commission percentage is NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NULL;
```

### Explanation

MySQL checks the `COMMISSION_PCT` column for every employee.

- If the commission percentage is NULL, the employee is displayed.
- If the commission percentage contains a value, the employee is not displayed.

**Illustrative Output**

| EMP_ID | F_NAME | COMMISSION_PCT |
|---:|---|---|
| 2 | Example Employee | NULL |
| 5 | Example Employee | NULL |

*The output is illustrative. Actual results depend on the records in your EMP table.*

---

## 3. IS NULL Operator with Multiple Columns

We can check multiple columns for NULL values using `AND` or `OR`.

### Example 1: Using AND

Display employees whose commission percentage and manager ID are both NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NULL
AND MANAGER_ID IS NULL;
```

**Explanation:**

- `COMMISSION_PCT IS NULL` checks whether the commission percentage is NULL.
- `MANAGER_ID IS NULL` checks whether the manager ID is NULL.
- `AND` requires both conditions to be TRUE.

Only employees having NULL in both columns are displayed.

### Example 2: Using OR

Display employees whose commission percentage or manager ID is NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT, MANAGER_ID
FROM EMP
WHERE COMMISSION_PCT IS NULL
OR MANAGER_ID IS NULL;
```

**Explanation:**

- The first condition checks the commission percentage.
- The second condition checks the manager ID.
- `OR` selects an employee if at least one condition is TRUE.

---

## 4. IS NULL Operator with Numeric Columns

We can use `IS NULL` with numeric columns.

### Example

Display employees whose department ID is NULL.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID IS NULL;
```

### Explanation

The query retrieves employees for whom the department ID is not available.

**Important:** A department ID of `0` is not NULL. It is a numeric value.

---

## 5. IS NULL Operator with String Columns

We can also use `IS NULL` with string columns.

### Example

Display employees whose phone number is NULL.

```sql
SELECT EMP_ID, F_NAME, PHONE_NUMBER
FROM EMP
WHERE PHONE_NUMBER IS NULL;
```

### Explanation

The query retrieves employees whose phone number has a NULL value.

**Important:** An empty string (`''`) is not the same as NULL in MySQL.

For example:

```sql
SELECT
    NULL IS NULL AS NULL_CHECK,
    '' IS NULL AS EMPTY_STRING_CHECK;
```

**Output**

| NULL_CHECK | EMPTY_STRING_CHECK |
|---:|---:|
| 1 | 0 |

Here:

- `NULL IS NULL` returns TRUE (`1`).
- `'' IS NULL` returns FALSE (`0`).

---

## 6. IS NULL Operator with NOT

We can use the `NOT` keyword with `IS NULL` to retrieve non-NULL values.

### Example

Display employees whose commission percentage is not NULL.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE NOT COMMISSION_PCT IS NULL;
```

### Explanation

- `COMMISSION_PCT IS NULL` checks for NULL values.
- `NOT` reverses the condition.
- The query retrieves employees whose commission percentage contains a value.

**Note:** The more commonly used and clearer form is:

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL;
```

Both forms express the same condition.

---

## 7. IS NULL Operator with AND and OR

We can combine NULL checks with other conditions.

### Example 1: IS NULL with AND

Display employees whose commission percentage is NULL and whose salary is greater than 20000.

```sql
SELECT EMP_ID, F_NAME, SALARY, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NULL
AND SALARY > 20000;
```

**Explanation:**

Both conditions must be TRUE:

1. Commission percentage must be NULL.
2. Salary must be greater than 20000.

### Example 2: IS NULL with OR

Display employees whose commission percentage is NULL or whose salary is greater than 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NULL
OR SALARY > 30000;
```

**Explanation:**

An employee is displayed if either condition is TRUE.

---

## 8. IS NULL Operator with ORDER BY

We can use `IS NULL` with `ORDER BY` to sort records after filtering NULL values.

### Example

Display employees whose commission percentage is NULL and sort them by employee name.

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NULL
ORDER BY F_NAME ASC;
```

### Explanation

1. `COMMISSION_PCT IS NULL` retrieves only employees with NULL commission percentages.
2. `ORDER BY F_NAME ASC` sorts the selected employees by first name in ascending order.

---

## 9. IS NULL Operator with COUNT()

We can use `IS NULL` with the aggregate function `COUNT()`.

### Example

Count employees whose commission percentage is NULL.

```sql
SELECT COUNT(*) AS NULL_COMMISSION_COUNT
FROM EMP
WHERE COMMISSION_PCT IS NULL;
```

### Explanation

- `WHERE COMMISSION_PCT IS NULL` filters employees with NULL commission percentages.
- `COUNT(*)` counts all rows returned by the filtering condition.
- The result gives the total number of employees whose commission percentage is NULL.

**Important:** `COUNT(*)` counts rows, including rows containing NULL values in their columns.

---

## 10. IS NULL Operator Compared with = NULL

We cannot use the equality operator (`=`) to check whether a value is NULL.

### Incorrect Query

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT = NULL;
```

This does not correctly identify NULL values. The comparison evaluates to UNKNOWN.

### Correct Query

```sql
SELECT EMP_ID, F_NAME, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT IS NULL;
```

This correctly retrieves employees whose commission percentage is NULL.

### Comparison

| Incorrect | Correct |
|---|---|
| `column_name = NULL` | `column_name IS NULL` |
| Does not correctly test for NULL. | Correctly checks for NULL. |
| Comparison evaluates to UNKNOWN. | Condition is TRUE for NULL values. |

---

## 11. Difference Between NULL, Zero, Empty String, and Blank Space

These values are different in MySQL.

### Example

```sql
SELECT
    NULL IS NULL AS NULL_VALUE,
    0 IS NULL AS ZERO_VALUE,
    '' IS NULL AS EMPTY_STRING,
    ' ' IS NULL AS BLANK_SPACE;
```

**Output**

| NULL_VALUE | ZERO_VALUE | EMPTY_STRING | BLANK_SPACE |
|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 |

**Explanation:**

- `NULL` represents an unknown or missing value.
- `0` is a numeric value.
- `''` is an empty string.
- `' '` is a string containing a space.

Only the first expression evaluates to TRUE.

---

## 12. Important Rules to Remember

1. `IS NULL` checks whether a column contains NULL.
2. It is commonly used with the `WHERE` clause.
3. It can be used with numeric, string, date, and other column types.
4. Use `IS NULL`, not `= NULL`.
5. `IS NOT NULL` checks for non-NULL values.
6. `AND` can combine multiple NULL conditions that must all be TRUE.
7. `OR` can combine NULL conditions where at least one must be TRUE.
8. `COUNT(*)` counts rows even when their columns contain NULL.
9. NULL is different from zero, an empty string, and a blank space.
10. `IS NULL` is a NULL-checking condition, not an ordinary equality comparison.

---

# Interview Questions

### 1. What is the IS NULL operator in MySQL?

`IS NULL` checks whether a column contains a NULL value.

### 2. What is the syntax of the IS NULL operator?

```sql
SELECT column_name
FROM table_name
WHERE column_name IS NULL;
```

### 3. Can we use = NULL to check NULL values?

No. We must use `IS NULL` to check NULL values.

### 4. What is the difference between IS NULL and IS NOT NULL?

- `IS NULL` selects rows containing NULL.
- `IS NOT NULL` selects rows containing non-NULL values.

### 5. Can we use IS NULL with numeric columns?

Yes. It can check NULL values in numeric columns.

### 6. Can we use IS NULL with string columns?

Yes. It can check NULL values in string columns.

### 7. Is zero the same as NULL?

No. Zero is a numeric value, whereas NULL represents an unknown or missing value.

### 8. Is an empty string the same as NULL in MySQL?

No. An empty string is a string value, whereas NULL represents an unknown or missing value.

### 9. Can we combine multiple IS NULL conditions?

Yes. We can combine them using `AND` or `OR`.

### 10. Can we use IS NULL with COUNT()?

Yes. We can filter NULL values using `IS NULL` and count the resulting rows using `COUNT(*)`.

---

# One-Line Revision

> The IS NULL operator in MySQL checks whether a column contains a NULL value and is commonly used with the WHERE clause to retrieve records with missing or unknown values.
