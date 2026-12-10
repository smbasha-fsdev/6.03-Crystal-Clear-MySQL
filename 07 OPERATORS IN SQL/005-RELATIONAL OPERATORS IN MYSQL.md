# 05 – Relational Operators in MySQL

## What Are Relational Operators?

**Relational operators** are used to compare one value with another value.

In simple words, relational operators help us ask comparison questions in SQL.

For example:

```sql
WHERE salary > 30000;
```

This condition asks:

> Is the employee's salary greater than 30000?

MySQL checks the condition for each row. If the condition is true, that row is included in the result.

Relational operators are commonly used with the `WHERE` clause to filter records.

---

## Relational Operators in MySQL

The relational operators used in MySQL are:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |
| `!=` | Not equal to |
| `<>` | Not equal to |

Both `!=` and `<>` represent the not-equal comparison in MySQL.

---

## 1. Equal To (`=`)

The `=` operator checks whether two values are equal.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name = value;
```

### Example

Display the employee whose first name is Akash.

```sql
SELECT *
FROM EMP
WHERE F_NAME = 'Akash';
```

### Explanation

MySQL compares the `F_NAME` value in each row with `'Akash'`.

- If the comparison is true, the row is displayed.
- If the comparison is false, the row is not displayed.

### Output

| EMP_ID | F_NAME | L_NAME | JOB_ID | SALARY |
|---:|---|---|---|---:|
| 1 | Akash | Pandey | AD_PRES | 34000.00 |

**Remember:**

```text
=  → Equal to
```

---

## 2. Greater Than (`>`)

The `>` operator checks whether one value is greater than another value.

### Example

Display employees whose department ID is greater than 30.

```sql
SELECT EMP_ID, F_NAME, DEPT_ID
FROM EMP
WHERE DEPT_ID > 30;
```

### Explanation

MySQL checks whether each employee's department ID is greater than `30`.

For example:

| DEPT_ID | Condition | Result |
|---:|---|---|
| 21 | 21 > 30 | FALSE |
| 22 | 22 > 30 | FALSE |
| 24 | 24 > 30 | FALSE |
| 110 | 110 > 30 | TRUE |

Only employees whose department ID is greater than `30` are displayed.

### Output

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 4 | Ashwin | 110 |
| 10 | Adam | 110 |
| 11 | Meghana | 24 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

**Correction for the actual condition:** Department ID `24` is not greater than `30`; therefore, the correct output is:

| EMP_ID | F_NAME | DEPT_ID |
|---:|---|---:|
| 4 | Ashwin | 110 |
| 10 | Adam | 110 |
| 19 | Sardhar | 110 |
| 20 | Jinnath | 110 |

**Remember:**

```text
>  → Greater than
```

---

## 3. Less Than (`<`)

The `<` operator checks whether one value is smaller than another value.

### Example

Display employees whose salary is less than 10000.

```sql
SELECT EMP_ID, F_NAME, SALARY
FROM EMP
WHERE SALARY < 10000;
```

### Explanation

MySQL checks whether each employee's salary is smaller than `10000`.

For example:

```text
9500 < 10000
```

The condition is TRUE, so that employee is included in the result.

### Output

| EMP_ID | F_NAME | SALARY |
|---:|---|---:|
| 20 | Jinnath | 9500.00 |

**Remember:**

```text
<  → Less than
```

---

## 4. Greater Than or Equal To (`>=`)

The `>=` operator checks whether a value is greater than or equal to another value.

It accepts:
- Values greater than the specified value.
- Values exactly equal to the specified value.

### Example

Display employees whose commission percentage is greater than or equal to 5.

```sql
SELECT EMP_ID, EMAIL, COMMISSION_PCT
FROM EMP
WHERE COMMISSION_PCT >= 5;
```

### Explanation

MySQL checks whether the commission percentage is `5` or greater than `5`.

For example:

| COMMISSION_PCT | Condition | Result |
|---:|---|---|
| 5.00 | 5.00 >= 5 | TRUE |
| 6.00 | 6.00 >= 5 | TRUE |
| 10.00 | 10.00 >= 5 | TRUE |
| 4.90 | 4.90 >= 5 | FALSE |
| 1.50 | 1.50 >= 5 | FALSE |

### Output

With the supplied EMP table data, no employee satisfies this condition.

```text
Empty set
```

**Remember:**

```text
>=  → Greater than OR equal to
```

---

## 5. Less Than or Equal To (`<=`)

The `<=` operator checks whether a value is less than or equal to another value.

It accepts:
- Values smaller than the specified value.
- Values exactly equal to the specified value.

### Example

Display employees whose salary is less than or equal to 34000.

```sql
SELECT EMP_ID, EMAIL, F_NAME, L_NAME, SALARY
FROM EMP
WHERE SALARY <= 34000;
```

### Explanation

MySQL checks whether each employee's salary is `34000` or less than `34000`.

For example:

| SALARY | Condition | Result |
|---:|---|---|
| 34000 | 34000 <= 34000 | TRUE |
| 30000 | 30000 <= 34000 | TRUE |
| 12000 | 12000 <= 34000 | TRUE |
| 35000 | 35000 <= 34000 | FALSE |

### Output

The employees satisfying this condition are displayed.

| EMP_ID | F_NAME | L_NAME | SALARY |
|---:|---|---|---:|
| 1 | Akash | Pandey | 34000.00 |
| 5 | John | Williams | 18000.00 |
| 8 | Andy | J | 28500.00 |
| 9 | Daniel | King | 12000.00 |
| 12 | Madavan | Manish | 25000.00 |
| 15 | Savitha | Singh | 12000.00 |
| 16 | Mrudul | Kumar | 19500.00 |
| 18 | Janardhan | Tohn | 29500.00 |
| 19 | Sardhar | L | 29500.00 |
| 20 | Jinnath | Whala | 9500.00 |

**Remember:**

```text
<=  → Less than OR equal to
```

---

## 6. Not Equal To (`!=`)

The `!=` operator checks whether two values are not equal.

### Example

Display employees whose job ID is not `ST_CLERK`.

```sql
SELECT EMP_ID, F_NAME, JOB_ID
FROM EMP
WHERE JOB_ID != 'ST_CLERK';
```

### Explanation

MySQL compares each employee's job ID with `'ST_CLERK'`.

- If the job ID is `ST_CLERK`, the condition is FALSE.
- If the job ID is different from `ST_CLERK`, the condition is TRUE.

For example:

| JOB_ID | Condition | Result |
|---|---|---|
| AD_PRES | AD_PRES != ST_CLERK | TRUE |
| IT_PROG | IT_PROG != ST_CLERK | TRUE |
| SA_REP | SA_REP != ST_CLERK | TRUE |
| ST_CLERK | ST_CLERK != ST_CLERK | FALSE |

### Output

Employees having the job ID `ST_CLERK` are excluded. All other employees with a non-NULL job ID are included.

**Remember:**

```text
!=  → Not equal to
```

---

## 7. Not Equal To (`<>`)

The `<>` operator also checks whether two values are not equal.

It has the same comparison meaning as `!=`.

### Example

Display employees whose job ID is not `ST_CLERK`.

```sql
SELECT EMP_ID, F_NAME, JOB_ID
FROM EMP
WHERE JOB_ID <> 'ST_CLERK';
```

### Explanation

The following two conditions have the same meaning:

```sql
WHERE JOB_ID != 'ST_CLERK';
```

```sql
WHERE JOB_ID <> 'ST_CLERK';
```

Both exclude employees whose job ID is `ST_CLERK`.

**Remember:**

```text
!=  → Not equal to
<>  → Not equal to
```

---

# Understanding All Relational Operators with One Example

Imagine an employee's salary is:

```text
SALARY = 34000
```

Now compare it using different relational operators.

| Operator | Condition | Meaning |
|---|---|---|
| `=` | SALARY = 34000 | Is salary exactly 34000? |
| `>` | SALARY > 34000 | Is salary greater than 34000? |
| `<` | SALARY < 34000 | Is salary less than 34000? |
| `>=` | SALARY >= 34000 | Is salary 34000 or greater? |
| `<=` | SALARY <= 34000 | Is salary 34000 or less? |
| `!=` | SALARY != 34000 | Is salary not 34000? |
| `<>` | SALARY <> 34000 | Is salary not 34000? |

---

# Important Differences Between Relational Operators

## 1. Difference Between `=` and `!=`

### Equal To (`=`)

```sql
SELECT *
FROM EMP
WHERE JOB_ID = 'ST_CLERK';
```

Meaning:

> Display only employees whose job ID is ST_CLERK.

### Not Equal To (`!=`)

```sql
SELECT *
FROM EMP
WHERE JOB_ID != 'ST_CLERK';
```

Meaning:

> Display employees whose job ID is anything other than ST_CLERK.

| Operator | Meaning |
|---|---|
| `=` | Select matching values |
| `!=` | Exclude matching values |

---

## 2. Difference Between `>` and `>=`

### Greater Than (`>`)

```sql
SELECT *
FROM EMP
WHERE SALARY > 30000;
```

A salary of exactly `30000` is not included.

### Greater Than or Equal To (`>=`)

```sql
SELECT *
FROM EMP
WHERE SALARY >= 30000;
```

A salary of exactly `30000` is included.

| Operator | Is 30000 included? |
|---|---|
| `>` | No |
| `>=` | Yes |

---

## 3. Difference Between `<` and `<=`

### Less Than (`<`)

```sql
SELECT *
FROM EMP
WHERE SALARY < 30000;
```

A salary of exactly `30000` is not included.

### Less Than or Equal To (`<=`)

```sql
SELECT *
FROM EMP
WHERE SALARY <= 30000;
```

A salary of exactly `30000` is included.

| Operator | Is 30000 included? |
|---|---|
| `<` | No |
| `<=` | Yes |

---

# Important MySQL Concept: Comparing Values with NULL

In MySQL, `NULL` represents a missing or unknown value.

We should not use the normal equality operator (`=`) or not-equal operator (`!=`) to check whether a value is NULL.

For example:

```sql
SELECT *
FROM EMP
WHERE COMMISSION_PCT = NULL;
```

This does not correctly find rows containing NULL.

Use `IS NULL` instead:

```sql
SELECT *
FROM EMP
WHERE COMMISSION_PCT IS NULL;
```

Similarly, use `IS NOT NULL` to find values that are not NULL.

```sql
SELECT *
FROM EMP
WHERE COMMISSION_PCT IS NOT NULL;
```

**Why?**

Comparisons involving NULL generally produce `UNKNOWN`, not TRUE or FALSE. A `WHERE` clause returns only rows for which its condition is TRUE.

We will study `IS NULL` and `IS NOT NULL` separately in their respective topics.

---

# MySQL-Specific Note: NULL-Safe Equality Operator (`<=>`)

MySQL also provides a special comparison operator called the **NULL-safe equality operator**.

It is written as:

```sql
<=>
```

Unlike the normal `=` operator, it can compare NULL values.

### Example 1: Comparing Two Equal Values

```sql
SELECT 10 <=> 10;
```

Output:

| 10 <=> 10 |
|---:|
| 1 |

Here, `1` represents TRUE.

### Example 2: Comparing Two Different Values

```sql
SELECT 10 <=> 20;
```

Output:

| 10 <=> 20 |
|---:|
| 0 |

Here, `0` represents FALSE.

### Example 3: Comparing Two NULL Values

```sql
SELECT NULL <=> NULL;
```

Output:

| NULL <=> NULL |
|---:|
| 1 |

Both values are NULL, so the result is TRUE.

### Example 4: Comparing NULL with a Non-NULL Value

```sql
SELECT NULL <=> 10;
```

Output:

| NULL <=> 10 |
|---:|
| 0 |

One value is NULL and the other is not, so the result is FALSE.

**Remember:**

- `=` is the normal equality operator.
- `<=>` is MySQL's NULL-safe equality operator.
- `<=>` returns either `1` (TRUE) or `0` (FALSE), including when NULL values are compared.

---

# Important Note: String Comparisons and Case Sensitivity

String comparison behavior in MySQL depends on the collation used by the column or expression.

For example:

```sql
SELECT *
FROM EMP
WHERE F_NAME = 'akash';
```

Depending on the column's collation, MySQL may treat `'akash'` and `'Akash'` as equal.

Many commonly used MySQL collations are case-insensitive, but case-sensitive collations are also available.

Therefore, do not assume that every string comparison is case-sensitive or case-insensitive. Check the column's collation when the distinction matters.

---

# Easy Memory Trick

```text
>    → Greater than
<    → Less than

>=   → Greater than + Equal to
<=   → Less than + Equal to

=    → Equal to
!=   → Not equal to
<>   → Not equal to
```

The easiest trick:

> When `=` is added to `>` or `<`, the boundary value is also accepted.

---

# Interview Questions

### 1. What are relational operators in MySQL?

Relational operators are used to compare two values and specify conditions in SQL queries.

### 2. What are the relational operators in MySQL?

The commonly used relational operators are:

```text
=
>
<
>=
<=
!=
<>
```

MySQL also supports the NULL-safe equality operator `<=>`.

### 3. What is the difference between `=` and `!=`?

- `=` checks whether two values are equal.
- `!=` checks whether two values are not equal.

### 4. What is the difference between `>` and `>=`?

- `>` checks whether a value is greater than another value, excluding equality.
- `>=` checks whether a value is greater than or equal to another value, including equality.

### 5. What is the difference between `<` and `<=`?

- `<` checks whether a value is smaller than another value, excluding equality.
- `<=` checks whether a value is smaller than or equal to another value, including equality.

### 6. What is the difference between `!=` and `<>`?

Both operators are used to check whether two values are not equal in MySQL.

### 7. Can we use `= NULL` to check NULL values?

No. Use `IS NULL` to check whether a value is NULL.

### 8. What is the NULL-safe equality operator in MySQL?

`<=>` is the NULL-safe equality operator. It compares two values and can also compare NULL values safely.

### 9. What happens when a comparison involves NULL?

A normal comparison involving NULL generally produces UNKNOWN. A row with an UNKNOWN condition is not returned by the `WHERE` clause.

### 10. Are string comparisons always case-sensitive in MySQL?

No. Case sensitivity depends on the collation used for the comparison.

---

# One-Line Revision

> Relational operators are used to compare values in MySQL and filter records based on comparison conditions.

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |
| `!=` | Not equal to |
| `<>` | Not equal to |
| `<=>` | NULL-safe equality (MySQL-specific) |
