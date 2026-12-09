# 10 – NOT BETWEEN Operator in MySQL

## What Is the NOT BETWEEN Operator?

The **NOT BETWEEN operator** is used to check whether a value falls outside a specified range.

In simple words, it retrieves values that are:

- Less than the starting value, or
- Greater than the ending value.

**Important:** Since `BETWEEN` includes both boundary values, `NOT BETWEEN` excludes both boundary values.

For example:

```sql
SALARY NOT BETWEEN 10000 AND 30000
```

This is equivalent to:

```sql
SALARY < 10000
OR SALARY > 30000
```

---

## 1. Syntax of NOT BETWEEN Operator

```sql
SELECT column_name
FROM table_name
WHERE column_name NOT BETWEEN starting_value AND ending_value;
```

**Explanation:**

- `NOT BETWEEN` specifies that the value must be outside the range.
- `starting_value` represents the lower boundary.
- `AND` separates the two boundaries.
- `ending_value` represents the upper boundary.

---

## 2. NOT BETWEEN Operator with Numeric Values

We can use `NOT BETWEEN` to retrieve records whose numeric values are outside a specified range.

### Example

Display employees whose salary is not between 10000 and 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY NOT BETWEEN 10000 AND 30000;
```

### Explanation

MySQL checks whether each employee's salary is outside the specified range.

The following conditions are satisfied:

- Salary is less than 10000.
- Salary is greater than 30000.

The following values are excluded:

- Salary equal to 10000.
- Salary equal to 30000.
- Any salary between these two values.

**Illustrative Output**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 1 | Akash | 34000.00 |
| 20 | Jinnath | 9500.00 |

*The exact output depends on the records in your EMP table.*

---

## 3. NOT BETWEEN with a Value Below the Range

A value below the starting boundary satisfies the `NOT BETWEEN` condition.

### Example

```sql
SELECT 5000 NOT BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- The starting value is 10000.
- The ending value is 30000.
- The compared value is 5000.
- Since 5000 is less than 10000, it is outside the range.

Therefore, the result is TRUE, represented by `1`.

---

## 4. NOT BETWEEN with a Value Above the Range

A value above the ending boundary also satisfies the condition.

### Example

```sql
SELECT 35000 NOT BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

35000 is greater than 30000.

Therefore, it falls outside the specified range, and the result is TRUE.

---

## 5. NOT BETWEEN with the Lower Boundary

The lower boundary is included in `BETWEEN`, so it is excluded from `NOT BETWEEN`.

### Example

```sql
SELECT 10000 NOT BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

### Explanation

10000 is equal to the starting boundary.

Since it belongs to the `BETWEEN` range, it does not satisfy `NOT BETWEEN`.

Therefore, the result is FALSE, represented by `0`.

---

## 6. NOT BETWEEN with the Upper Boundary

The upper boundary is also included in `BETWEEN`, so it is excluded from `NOT BETWEEN`.

### Example

```sql
SELECT 30000 NOT BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

### Explanation

30000 is equal to the ending boundary.

Therefore, it belongs to the `BETWEEN` range and does not satisfy `NOT BETWEEN`.

---

## 7. NOT BETWEEN with String Values

We can use `NOT BETWEEN` with string values.

String range comparisons depend on the character set and collation.

### Example

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME NOT BETWEEN 'A' AND 'M';
```

### Explanation

MySQL checks whether each first name falls outside the specified string range according to the column's collation.

**Important:** String range comparisons are not necessarily case-sensitive. Their behavior depends on the applicable collation.

Also, `'M'` is a specific string boundary. It does not represent every name beginning with M.

For prefix-based filtering, `LIKE` is generally more suitable.

---

## 8. NOT BETWEEN with DATE Values

We can use `NOT BETWEEN` to retrieve records whose dates fall outside a specified date range.

### Example

Display employees hired outside the date range 1 January 2022 to 31 December 2023.

```sql
SELECT EMP_ID, F_NAME, HIRE_DATE
FROM EMP
WHERE HIRE_DATE NOT BETWEEN '2022-01-01' AND '2023-12-31';
```

### Explanation

MySQL retrieves employees whose hire dates are:

- Earlier than 1 January 2022, or
- Later than 31 December 2023.

Both boundary dates are excluded because they belong to the `BETWEEN` range.

---

## 9. NOT BETWEEN with DATETIME Values

For `DATETIME` and `TIMESTAMP` columns, the time portion must also be considered.

### Example

```sql
SELECT *
FROM EMP
WHERE HIRE_DATE NOT BETWEEN '2023-01-01 00:00:00'
                         AND '2023-12-31 23:59:59';
```

This example assumes the date/time column is a DATETIME or TIMESTAMP column.

It retrieves values earlier than the starting timestamp or later than the ending timestamp.

**Important:** If the ending boundary is written as `'2023-12-31'`, MySQL interprets it as midnight at the start of that date. It does not automatically represent the end of the day.

For excluding an entire calendar year, a half-open range is often clearer:

```sql
SELECT *
FROM EMP
WHERE HIRE_DATE < '2023-01-01'
   OR HIRE_DATE >= '2024-01-01';
```

This excludes every date and time within 2023.

---

## 10. NOT BETWEEN with AND Condition

We can combine `NOT BETWEEN` with other conditions using `AND`.

### Example

Display employees whose salary is not between 10000 and 30000 and whose department ID is 20.

```sql
SELECT EMP_ID, F_NAME, SALARY, DEPT_ID
FROM EMP
WHERE SALARY NOT BETWEEN 10000 AND 30000
AND DEPT_ID = 20;
```

### Explanation

1. `SALARY NOT BETWEEN 10000 AND 30000` retrieves employees whose salaries are outside the range.
2. `DEPT_ID = 20` checks the department.
3. `AND` requires both conditions to be TRUE.

Only employees satisfying both conditions are displayed.

---

## 11. NOT BETWEEN with OR Condition

We can also combine `NOT BETWEEN` with `OR`.

### Example

Display employees whose salary is not between 10000 and 30000 or whose department ID is 20.

```sql
SELECT EMP_ID, F_NAME, SALARY, DEPT_ID
FROM EMP
WHERE SALARY NOT BETWEEN 10000 AND 30000
OR DEPT_ID = 20;
```

### Explanation

- The first condition checks whether the salary falls outside the range.
- The second condition checks whether the department ID is 20.
- `OR` returns rows satisfying at least one of these conditions.

---

## 12. NOT BETWEEN with NULL Values

When the value being checked is NULL, the result of `NOT BETWEEN` is UNKNOWN.

### Example

```sql
SELECT NULL NOT BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

### Explanation

NULL represents an unknown or missing value.

MySQL cannot determine whether NULL falls outside the specified range.

Therefore, the result is UNKNOWN, represented as NULL.

When used in a `WHERE` clause, a condition evaluating to UNKNOWN does not return the row.

---

## 13. Difference Between BETWEEN and NOT BETWEEN

| BETWEEN | NOT BETWEEN |
|---|---|
| Retrieves values within a specified range. | Retrieves values outside a specified range. |
| Includes the lower boundary. | Excludes the lower boundary. |
| Includes the upper boundary. | Excludes the upper boundary. |
| Equivalent to `>=` and `<=` together. | Equivalent to `<` and `>` joined by OR. |

### Example: BETWEEN

```sql
SELECT *
FROM EMP
WHERE SALARY BETWEEN 10000 AND 30000;
```

Equivalent condition:

```sql
SALARY >= 10000
AND SALARY <= 30000
```

### Example: NOT BETWEEN

```sql
SELECT *
FROM EMP
WHERE SALARY NOT BETWEEN 10000 AND 30000;
```

Equivalent condition:

```sql
SALARY < 10000
OR SALARY > 30000
```

---

## 14. Important Rules to Remember

1. `NOT BETWEEN` checks whether a value falls outside a specified range.
2. Values equal to the starting boundary are excluded.
3. Values equal to the ending boundary are also excluded.
4. It can be used with numeric, string, DATE and DATETIME values.
5. String comparisons depend on the applicable collation.
6. It can be combined with `AND` and `OR`.
7. A comparison involving NULL produces UNKNOWN.
8. For DATETIME columns, always consider the time portion of the boundaries.
9. `NOT BETWEEN` is equivalent to using `<` and `>` with `OR`.
10. The starting boundary should normally be less than or equal to the ending boundary for an ordinary ascending range.

---

# Interview Questions

### 1. What is the NOT BETWEEN operator in MySQL?

`NOT BETWEEN` is used to retrieve values that fall outside a specified range.

### 2. Is NOT BETWEEN inclusive or exclusive?

It excludes both boundary values because `BETWEEN` includes both boundaries.

### 3. What is the syntax of NOT BETWEEN?

```sql
SELECT column_name
FROM table_name
WHERE column_name NOT BETWEEN starting_value AND ending_value;
```

### 4. What is the equivalent condition for NOT BETWEEN?

```sql
column_name NOT BETWEEN 100 AND 500
```

is equivalent to:

```sql
column_name < 100
OR column_name > 500
```

### 5. Can NOT BETWEEN be used with dates?

Yes. It can retrieve records whose date values fall outside a specified date range.

### 6. What happens when the compared value is NULL?

The result is UNKNOWN, represented as NULL in a SELECT expression. Such a condition does not pass a WHERE filter.

### 7. What is the difference between BETWEEN and NOT BETWEEN?

`BETWEEN` retrieves values within a range, including both boundaries. `NOT BETWEEN` retrieves values outside that range, excluding both boundaries.

### 8. Can NOT BETWEEN be combined with AND and OR?

Yes. It can be combined with logical operators to create more complex conditions.

### 9. What happens if a value is equal to the lower boundary?

The value does not satisfy `NOT BETWEEN` because the lower boundary is included in `BETWEEN`.

### 10. What happens if a value is equal to the upper boundary?

The value does not satisfy `NOT BETWEEN` because the upper boundary is included in `BETWEEN`.

---

# One-Line Revision

> The NOT BETWEEN operator in MySQL retrieves values outside a specified range and excludes both the starting and ending boundary values.
