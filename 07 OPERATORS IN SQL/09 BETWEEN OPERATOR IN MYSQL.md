# 09 – BETWEEN Operator in MySQL

## What Is the BETWEEN Operator?

The **BETWEEN operator** is used to check whether a value falls within a specified range.

In simple words, `BETWEEN` checks whether a value is greater than or equal to the starting value and less than or equal to the ending value.

**Important:** The `BETWEEN` operator is inclusive. Both the minimum and maximum boundary values are included in the result.

---

## 1. Syntax of BETWEEN Operator

```sql
SELECT column_name
FROM table_name
WHERE column_name BETWEEN starting_value AND ending_value;
```

**Explanation:**

- `BETWEEN` specifies the range condition.
- `starting_value` represents the minimum boundary.
- `AND` separates the starting and ending values.
- `ending_value` represents the maximum boundary.

The condition is logically equivalent to:

```sql
column_name >= starting_value
AND column_name <= ending_value
```

---

## 2. BETWEEN Operator with Numeric Values

We can use `BETWEEN` to retrieve records whose numeric values fall within a specified range.

### Example

Display employees whose salary is between 10000 and 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY BETWEEN 10000 AND 30000;
```

**Explanation:**

MySQL checks whether each employee's salary satisfies both conditions:

- Salary must be greater than or equal to 10000.
- Salary must be less than or equal to 30000.

Therefore, salaries of exactly 10000 and 30000 are also included.

**Illustrative Output**

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 5 | John | 18000.00 |
| 8 | Andy | 28500.00 |
| 9 | Daniel | 12000.00 |
| 12 | Madavan | 25000.00 |
| 15 | Savitha | 12000.00 |
| 16 | Mrudul | 19500.00 |
| 18 | Janardhan | 29500.00 |
| 19 | Sardhar | 29500.00 |

*The exact result depends on the records and salary values in your EMP table.*

---

## 3. BETWEEN Operator with the Lower Boundary

The lower boundary is included in the `BETWEEN` range.

### Example

```sql
SELECT 10000 BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

**Explanation:**

- `10000` is equal to the starting value.
- Therefore, the condition is TRUE.
- MySQL displays `1` for TRUE.

---

## 4. BETWEEN Operator with the Upper Boundary

The upper boundary is also included in the `BETWEEN` range.

### Example

```sql
SELECT 30000 BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

**Explanation:**

- `30000` is equal to the ending value.
- Therefore, the condition is TRUE.

---

## 5. BETWEEN Operator with a Value Outside the Range

If a value is smaller than the starting value or greater than the ending value, the condition is FALSE.

### Example 1: Value Below the Range

```sql
SELECT 5000 BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

### Example 2: Value Above the Range

```sql
SELECT 35000 BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 0 |

**Explanation:**

- `5000` is less than `10000`.
- `35000` is greater than `30000`.
- Neither value belongs to the specified range.

MySQL displays `0` for FALSE.

---

## 6. BETWEEN Operator with a String Column

We can also use `BETWEEN` with string values.

String range comparisons follow the applicable character set and collation rules.

### Example

Display employees whose first names fall alphabetically between `'A'` and `'M'`.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME BETWEEN 'A' AND 'M';
```

**Explanation:**

MySQL compares the first names with the specified string boundaries according to the column's collation.

**Important:** String comparisons are not necessarily case-sensitive. Their behavior depends on the collation used.

Also, `'M'` is a specific string boundary. It does not mean every name beginning with the letter M. For example, a name such as `'Madavan'` may compare greater than `'M'` because it contains additional characters.

For prefix-based searches, `LIKE` is generally more suitable.

---

## 7. BETWEEN Operator with DATE Values

We can use `BETWEEN` to retrieve records whose dates fall within a specified date range.

### Example

Display employees hired between 1 January 2022 and 31 December 2023.

```sql
SELECT EMP_ID, F_NAME, HIRE_DATE
FROM EMP
WHERE HIRE_DATE BETWEEN '2022-01-01' AND '2023-12-31';
```

**Explanation:**

- `'2022-01-01'` is the starting date.
- `'2023-12-31'` is the ending date.
- Both dates are included in the range.

**Note:** MySQL DATE values are commonly represented in `YYYY-MM-DD` format.

---

## 8. BETWEEN Operator with DATETIME Values

When the column is a `DATETIME` or `TIMESTAMP`, the time portion also matters.

### Example

```sql
SELECT *
FROM EMP
WHERE HIRE_DATE BETWEEN '2023-01-01 00:00:00'
                     AND '2023-12-31 23:59:59';
```

This example assumes the date/time column is a DATETIME or TIMESTAMP column.

**Important:** If the ending boundary is written as `'2023-12-31'`, MySQL interprets it as midnight at the beginning of that date. It will not automatically include the entire ending day.

A safer pattern for retrieving all records from a calendar year is to use a half-open range:

```sql
SELECT *
FROM EMP
WHERE HIRE_DATE >= '2023-01-01'
  AND HIRE_DATE < '2024-01-01';
```

This includes all times on dates in 2023, but excludes the start of 2024.

---

## 9. BETWEEN Operator with AND Condition

We can combine `BETWEEN` with other conditions using logical operators.

### Example

Display employees whose salary is between 10000 and 30000 and whose department ID is 20.

```sql
SELECT EMP_ID, F_NAME, SALARY, DEPT_ID
FROM EMP
WHERE SALARY BETWEEN 10000 AND 30000
AND DEPT_ID = 20;
```

**Explanation:**

1. `SALARY BETWEEN 10000 AND 30000` checks the salary range.
2. `DEPT_ID = 20` checks the department.
3. `AND` requires both conditions to be TRUE.

Only employees satisfying both conditions are displayed.

---

## 10. BETWEEN Operator with OR Condition

We can also combine `BETWEEN` with `OR`.

### Example

Display employees whose salary is between 10000 and 15000 or between 25000 and 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY BETWEEN 10000 AND 15000
OR SALARY BETWEEN 25000 AND 30000;
```

**Explanation:**

- The first `BETWEEN` checks the range 10000 to 15000.
- The second `BETWEEN` checks the range 25000 to 30000.
- `OR` returns rows satisfying either range.

Both ranges include their respective starting and ending values.

---

## 11. BETWEEN Operator with NOT

We can use `NOT` with `BETWEEN` to retrieve values outside a specified range.

### Example

Display employees whose salary is not between 10000 and 30000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY NOT BETWEEN 10000 AND 30000;
```

**Explanation:**

This condition returns employees whose salaries are:

- Less than 10000, or
- Greater than 30000.

Values exactly equal to 10000 or 30000 are excluded.

We will study `NOT BETWEEN` separately in the next topic.

---

## 12. BETWEEN Operator and NULL Values

When the value being checked is NULL, the result of a `BETWEEN` comparison is UNKNOWN.

### Example

```sql
SELECT NULL BETWEEN 10000 AND 30000 AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

**Explanation:**

NULL represents an unknown or missing value.

MySQL cannot determine whether NULL falls within the specified range. Therefore, the comparison produces UNKNOWN, represented as NULL in the result.

When `BETWEEN` is used in a `WHERE` clause, rows for which the condition is UNKNOWN are not returned.

---

## 13. BETWEEN Operator Compared with Relational Operators

The `BETWEEN` operator is a convenient way to check whether a value falls within a range.

### Using BETWEEN

```sql
SELECT *
FROM EMP
WHERE SALARY BETWEEN 10000 AND 30000;
```

### Using Relational Operators

```sql
SELECT *
FROM EMP
WHERE SALARY >= 10000
AND SALARY <= 30000;
```

Both queries have the same range meaning.

| BETWEEN | Relational Operators |
|---|---|
| `SALARY BETWEEN 10000 AND 30000` | `SALARY >= 10000 AND SALARY <= 30000` |
| Shorter range condition. | Explicitly specifies both boundaries. |
| Includes both boundaries. | Includes both boundaries. |

---

## 14. Important Rules to Remember

1. `BETWEEN` checks whether a value falls within a specified range.
2. It is inclusive of both starting and ending values.
3. It can be used with numeric, string, and date values.
4. String comparison depends on the applicable collation.
5. It can be combined with `AND` and `OR`.
6. `NOT BETWEEN` checks values outside the specified range.
7. A comparison involving NULL produces UNKNOWN.
8. In a DATETIME range, the time portion must be considered.
9. `BETWEEN` is logically equivalent to using `>=` and `<=` together.
10. The starting value should normally be less than or equal to the ending value for an ordinary ascending range.

---

# Interview Questions

### 1. What is the BETWEEN operator in MySQL?

`BETWEEN` is used to check whether a value falls within a specified range.

### 2. Is BETWEEN inclusive or exclusive?

`BETWEEN` is inclusive. Both the starting and ending values are included.

### 3. What is the syntax of BETWEEN?

```sql
SELECT column_name
FROM table_name
WHERE column_name BETWEEN starting_value AND ending_value;
```

### 4. Can BETWEEN be used with numeric values?

Yes. It can check whether numeric values fall within a specified range.

### 5. Can BETWEEN be used with dates?

Yes. It can retrieve records whose date values fall within a specified date range.

### 6. What is the difference between BETWEEN and NOT BETWEEN?

- `BETWEEN` retrieves values within the specified range.
- `NOT BETWEEN` retrieves values outside the specified range.

### 7. What is the equivalent condition for BETWEEN?

```sql
column_name BETWEEN 100 AND 500
```

is equivalent to:

```sql
column_name >= 100
AND column_name <= 500
```

### 8. Can BETWEEN be combined with AND and OR?

Yes. It can be combined with logical operators to create more complex conditions.

### 9. What happens when the compared value is NULL?

The result is UNKNOWN, represented as NULL in a SELECT expression. Such a condition does not pass a WHERE filter.

### 10. Does BETWEEN include the ending date?

Yes, for DATE values the ending date is included. For DATETIME values, the exact ending time matters. An ending boundary written as a date alone represents midnight at the start of that date.

---

# One-Line Revision

> The BETWEEN operator in MySQL checks whether a value falls within a specified range, including both the starting and ending boundary values.
