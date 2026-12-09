# NULL-Handling Functions in MySQL

## 1. Introduction

In MySQL, `NULL` represents a missing, unknown, or unavailable value.

It is different from:
- `0` — a numeric value.
- `''` — an empty string.
- `'NULL'` — ordinary text containing the word NULL.
- `FALSE` — a Boolean false value.

NULL-handling functions help us work with missing or unknown values in SQL queries.

They are useful for:
- Replacing `NULL` with a default value.
- Finding the first available value.
- Checking whether a value is `NULL`.
- Comparing values safely when `NULL` is involved.
- Avoiding unexpected results in calculations.

The main NULL-related functions and expressions covered here are:

1. `IFNULL()`
2. `COALESCE()`
3. `NULLIF()`
4. `ISNULL()`
5. `IS NULL`
6. `IS NOT NULL`
7. NULL-safe equality operator (`<=>`)

**Important:** `IFNULL()`, `COALESCE()`, and `NULLIF()` are also covered in the Control Flow Functions documentation because they perform conditional operations. They are explained here from the perspective of NULL handling.

## 2. Understanding NULL

### Example

```sql
SELECT
    NULL AS Null_Value,
    0 AS Zero_Value,
    '' AS Empty_String,
    'NULL' AS Text_Value;
```

**Output:**

| Null_Value | Zero_Value | Empty_String | Text_Value |
|---|---:|---|---|
| NULL | 0 | | NULL |

**Explanation:**
- `NULL` represents an unknown or missing value.
- `0` is a valid numeric value.
- `''` is a string containing zero characters.
- `'NULL'` is ordinary character data.

These values are not interchangeable.

## 3. IFNULL() Function

### Definition

The `IFNULL()` function checks whether an expression is `NULL`.

- If the expression is not `NULL`, it returns the original expression.
- If the expression is `NULL`, it returns the alternative expression.

### Syntax

```sql
IFNULL(expression, alternative_value)
```

### Example 1: Expression Contains a Value

```sql
SELECT IFNULL(100, 0) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

**Explanation:**
- The first argument is `100`.
- It is not `NULL`.
- Therefore, MySQL returns `100`.

### Example 2: Expression Is NULL

```sql
SELECT IFNULL(NULL, 0) AS Result;
```

**Output:**

| Result |
|---:|
| 0 |

**Explanation:**
- The first argument is `NULL`.
- Therefore, MySQL returns the second argument, `0`.

### Example 3: IFNULL() with a Table

```sql
CREATE TABLE Employee_Bonus_NULL (
    emp_id INT,
    emp_name VARCHAR(30),
    bonus DECIMAL(10,2)
);
```

Insert records:

```sql
INSERT INTO Employee_Bonus_NULL VALUES
(1, 'Arun', 5000),
(2, 'Bala', NULL),
(3, 'Charan', 3000);
```

Query:

```sql
SELECT
    emp_id,
    emp_name,
    bonus,
    IFNULL(bonus, 0) AS Final_Bonus
FROM Employee_Bonus_NULL;
```

**Output:**

| emp_id | emp_name | bonus | Final_Bonus |
|---:|---|---:|---:|
| 1 | Arun | 5000.00 | 5000.00 |
| 2 | Bala | NULL | 0.00 |
| 3 | Charan | 3000.00 | 3000.00 |

**Explanation:**
- Arun has a bonus of `5000`, so the original value is returned.
- Bala has a `NULL` bonus, so `0` is returned.
- Charan has a bonus of `3000`, so the original value is returned.
- The original column values are not permanently modified.

## 4. COALESCE() Function

### Definition

The `COALESCE()` function returns the first non-`NULL` value from a list of expressions.

### Syntax

```sql
COALESCE(value1, value2, value3, ...)
```

### Example 1: First Value Is Not NULL

```sql
SELECT COALESCE(100, 200, 300) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

**Explanation:**
- MySQL checks the first value.
- `100` is not `NULL`.
- Therefore, it returns `100`.

### Example 2: First Two Values Are NULL

```sql
SELECT COALESCE(NULL, NULL, 300, 400) AS Result;
```

**Output:**

| Result |
|---:|
| 300 |

**Explanation:**
- The first value is `NULL`.
- The second value is also `NULL`.
- The third value is `300`, which is not `NULL`.
- Therefore, the result is `300`.

### Example 3: All Values Are NULL

```sql
SELECT COALESCE(NULL, NULL, NULL) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- All supplied values are `NULL`.
- No non-`NULL` value is available.
- Therefore, the function returns `NULL`.

### Example 4: COALESCE() with a Table

```sql
CREATE TABLE Employee_Contact_NULL (
    emp_id INT,
    emp_name VARCHAR(30),
    phone VARCHAR(15),
    email VARCHAR(50),
    alternate_contact VARCHAR(15)
);
```

Insert records:

```sql
INSERT INTO Employee_Contact_NULL VALUES
(1, 'Arun', '9876543210', 'arun@example.com', NULL),
(2, 'Bala', NULL, 'bala@example.com', '9123456780'),
(3, 'Charan', NULL, NULL, '9988776655'),
(4, 'David', NULL, NULL, NULL);
```

Query:

```sql
SELECT
    emp_id,
    emp_name,
    COALESCE(phone, email, alternate_contact, 'No Contact') AS Contact
FROM Employee_Contact_NULL;
```

**Output:**

| emp_id | emp_name | Contact |
|---:|---|---|
| 1 | Arun | 9876543210 |
| 2 | Bala | bala@example.com |
| 3 | Charan | 9988776655 |
| 4 | David | No Contact |

**Explanation:**
- Arun: `phone` is the first non-`NULL` value.
- Bala: `phone` is `NULL`, so `email` is returned.
- Charan: `phone` and `email` are `NULL`, so `alternate_contact` is returned.
- David: All three contact columns are `NULL`, so `'No Contact'` is returned.

## 5. NULLIF() Function

### Definition

The `NULLIF()` function compares two expressions.

- If both expressions are equal, it returns `NULL`.
- If they are different, it returns the first expression.

### Syntax

```sql
NULLIF(expression1, expression2)
```

### Example 1: Both Expressions Are Equal

```sql
SELECT NULLIF(100, 100) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- Both expressions contain `100`.
- They are equal.
- Therefore, the function returns `NULL`.

### Example 2: Both Expressions Are Different

```sql
SELECT NULLIF(100, 50) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

**Explanation:**
- The first expression is `100`.
- The second expression is `50`.
- They are different.
- Therefore, the function returns the first expression, `100`.

### Example 3: Preventing Division by Zero

```sql
SELECT 100 / NULLIF(0, 0) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- `NULLIF(0, 0)` compares the two values.
- They are equal, so the result is `NULL`.
- The expression becomes `100 / NULL`.
- Therefore, the result is `NULL`, avoiding division by zero.

## 6. ISNULL() Function

### Definition

The `ISNULL()` function checks whether an expression is `NULL`.

- It returns `1` if the expression is `NULL`.
- It returns `0` if the expression is not `NULL`.

### Syntax

```sql
ISNULL(expression)
```

### Example 1: Expression Is NULL

```sql
SELECT ISNULL(NULL) AS Result;
```

**Output:**

| Result |
|---:|
| 1 |

**Explanation:**
- The supplied expression is `NULL`.
- Therefore, the function returns `1`.

### Example 2: Expression Is Not NULL

```sql
SELECT ISNULL(100) AS Result;
```

**Output:**

| Result |
|---:|
| 0 |

**Explanation:**
- The supplied expression is `100`.
- It is not `NULL`.
- Therefore, the function returns `0`.

### Example 3: ISNULL() with a Table

```sql
SELECT
    emp_id,
    emp_name,
    bonus,
    ISNULL(bonus) AS Bonus_Is_Null
FROM Employee_Bonus_NULL;
```

**Output:**

| emp_id | emp_name | bonus | Bonus_Is_Null |
|---:|---|---:|---:|
| 1 | Arun | 5000.00 | 0 |
| 2 | Bala | NULL | 1 |
| 3 | Charan | 3000.00 | 0 |

**Explanation:**
- Arun's bonus is not `NULL`, so the result is `0`.
- Bala's bonus is `NULL`, so the result is `1`.
- Charan's bonus is not `NULL`, so the result is `0`.

## 7. IS NULL Operator

### Definition

The `IS NULL` operator checks whether a column or expression contains a `NULL` value.

It is commonly used in the `WHERE` clause to retrieve records containing `NULL`.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name IS NULL;
```

### Example

```sql
SELECT *
FROM Employee_Bonus_NULL
WHERE bonus IS NULL;
```

**Output:**

| emp_id | emp_name | bonus |
|---:|---|---:|
| 2 | Bala | NULL |

**Explanation:**
- MySQL checks the `bonus` column.
- It returns only rows where `bonus` contains `NULL`.
- Bala's record satisfies the condition.

**Important:** Do not use `= NULL` to check for NULL values. Use `IS NULL`.

## 8. IS NOT NULL Operator

### Definition

The `IS NOT NULL` operator checks whether a column or expression contains a value other than `NULL`.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name IS NOT NULL;
```

### Example

```sql
SELECT *
FROM Employee_Bonus_NULL
WHERE bonus IS NOT NULL;
```

**Output:**

| emp_id | emp_name | bonus |
|---:|---|---:|
| 1 | Arun | 5000.00 |
| 3 | Charan | 3000.00 |

**Explanation:**
- MySQL checks the `bonus` column.
- It returns rows where the value is not `NULL`.
- Arun and Charan have non-`NULL` bonus values.
- Bala's record is excluded.

## 9. NULL-Safe Equality Operator (<=>)

### Definition

The `<=>` operator is called the NULL-safe equality operator.

It compares two expressions and returns a result even when one or both expressions are `NULL`.

### Syntax

```sql
expression1 <=> expression2
```

### Example 1: Comparing Two NULL Values

```sql
SELECT NULL <=> NULL AS Result;
```

**Output:**

| Result |
|---:|
| 1 |

**Explanation:**
- Both expressions are `NULL`.
- The NULL-safe equality operator treats them as equal.
- Therefore, it returns `1`.

### Example 2: Comparing NULL with a Value

```sql
SELECT NULL <=> 100 AS Result;
```

**Output:**

| Result |
|---:|
| 0 |

**Explanation:**
- The first expression is `NULL`.
- The second expression is `100`.
- They are not equal.
- Therefore, the result is `0`.

### Example 3: Comparing Equal Values

```sql
SELECT 100 <=> 100 AS Result;
```

**Output:**

| Result |
|---:|
| 1 |

### Example 4: Comparing Different Values

```sql
SELECT 100 <=> 200 AS Result;
```

**Output:**

| Result |
|---:|
| 0 |

### Example 5: NULL-Safe Comparison with a Table

```sql
SELECT
    emp_id,
    emp_name,
    bonus,
    bonus <=> NULL AS Bonus_Is_Null
FROM Employee_Bonus_NULL;
```

**Output:**

| emp_id | emp_name | bonus | Bonus_Is_Null |
|---:|---|---:|---:|
| 1 | Arun | 5000.00 | 0 |
| 2 | Bala | NULL | 1 |
| 3 | Charan | 3000.00 | 0 |

**Explanation:**
- Arun's bonus is `5000`, so it is not equal to `NULL`.
- Bala's bonus is `NULL`, so it is NULL-safe equal to `NULL`.
- Charan's bonus is `3000`, so it is not equal to `NULL`.

## 10. Difference Between = and <=> Operators

| `=` operator | `<=>` operator |
|---|---|
| Performs ordinary equality comparison. | Performs NULL-safe equality comparison. |
| Comparing `NULL` with `NULL` returns `NULL`. | Comparing `NULL` with `NULL` returns `1`. |
| Comparing `NULL` with a non-`NULL` value returns `NULL`. | Comparing `NULL` with a non-`NULL` value returns `0`. |
| Does not treat two `NULL` values as equal. | Treats two `NULL` values as equal. |

### Example

```sql
SELECT
    NULL = NULL AS Normal_Equality,
    NULL <=> NULL AS Null_Safe_Equality;
```

**Output:**

| Normal_Equality | Null_Safe_Equality |
|---|---:|
| NULL | 1 |

## 11. Difference Between IS NULL and ISNULL()

Both can check whether an expression contains `NULL`, but they are used differently.

| IS NULL | ISNULL() |
|---|---|
| SQL comparison operator. | MySQL function. |
| Syntax: `expression IS NULL`. | Syntax: `ISNULL(expression)`. |
| Returns true or false as `1` or `0`. | Returns `1` or `0`. |
| Commonly used in `WHERE` conditions. | Commonly used in `SELECT` expressions. |

### Example

```sql
SELECT
    NULL IS NULL AS Operator_Result,
    ISNULL(NULL) AS Function_Result;
```

**Output:**

| Operator_Result | Function_Result |
|---:|---:|
| 1 | 1 |

## 12. Difference Between NULL-Handling Functions

| Function or operator | Purpose |
|---|---|
| `IFNULL()` | Returns an alternative value when the expression is `NULL`. |
| `COALESCE()` | Returns the first non-`NULL` value from multiple expressions. |
| `NULLIF()` | Returns `NULL` when two expressions are equal. |
| `ISNULL()` | Returns `1` if an expression is `NULL`; otherwise, `0`. |
| `IS NULL` | Checks whether an expression is `NULL`. |
| `IS NOT NULL` | Checks whether an expression is not `NULL`. |
| `<=>` | Performs NULL-safe equality comparison. |

## 13. NULL Values in Calculations

### Example 1: Addition with NULL

```sql
SELECT 100 + NULL AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- One operand is `NULL`.
- MySQL cannot determine the complete arithmetic result.
- Therefore, the result is `NULL`.

### Example 2: Multiplication with NULL

```sql
SELECT 100 * NULL AS Result;
```

**Output:**

| Result |
|---|
| NULL |

### Example 3: Handling NULL Before Calculation

```sql
SELECT 100 + IFNULL(NULL, 0) AS Result;
```

**Output:**

| Result |
|---:|
| 100 |

**Explanation:**
- `IFNULL(NULL, 0)` returns `0`.
- The expression becomes `100 + 0`.
- Therefore, the result is `100`.

## 14. Important NULL Rules in MySQL

1. `NULL` does not mean zero.
2. `NULL` does not mean an empty string.
3. `NULL` does not mean the text `'NULL'`.
4. Use `IS NULL` to check for NULL values.
5. Use `IS NOT NULL` to check for non-NULL values.
6. `= NULL` is not the correct way to check for NULL.
7. Arithmetic operations involving `NULL` generally return `NULL`.
8. Ordinary comparisons involving `NULL` generally produce `NULL` (unknown).
9. `IFNULL()` can replace a `NULL` value with an alternative value.
10. `COALESCE()` returns the first non-`NULL` value.
11. `NULLIF()` returns `NULL` when its two arguments are equal.
12. `ISNULL()` returns `1` for `NULL` and `0` otherwise.
13. `<=>` performs NULL-safe equality comparison.
14. Aggregate functions such as `SUM()`, `AVG()`, `MIN()`, and `MAX()` generally ignore `NULL` values.
15. `COUNT(*)` counts rows, including rows containing `NULL` values.
16. `COUNT(column_name)` counts only non-`NULL` values in that column.

## 15. Interview Questions

**1. What is NULL in MySQL?**

`NULL` represents a missing, unknown, or unavailable value.

**2. Is NULL equal to zero?**

No. `NULL` and zero are different values.

**3. Is NULL equal to an empty string?**

No. `NULL` represents an unknown or missing value, while an empty string is a string containing zero characters.

**4. How do you check NULL values in MySQL?**

Use the `IS NULL` operator.

**5. How do you check non-NULL values?**

Use the `IS NOT NULL` operator.

**6. What is the purpose of IFNULL()?**

It returns the original expression if it is not `NULL`; otherwise, it returns an alternative value.

**7. What is the purpose of COALESCE()?**

It returns the first non-`NULL` expression from a list.

**8. What is the purpose of NULLIF()?**

It returns `NULL` when two expressions are equal; otherwise, it returns the first expression.

**9. What does ISNULL() return?**

It returns `1` if the supplied expression is `NULL`; otherwise, it returns `0`.

**10. What is the NULL-safe equality operator?**

`<=>` is MySQL's NULL-safe equality operator.

**11. What is the result of NULL = NULL?**

The result is `NULL`, not `1`.

**12. What is the result of NULL <=> NULL?**

The result is `1`.

**13. What is the difference between IFNULL() and COALESCE()?**

`IFNULL()` accepts exactly two arguments, whereas `COALESCE()` accepts two or more arguments and returns the first non-`NULL` value.

**14. What happens when NULL is used in an arithmetic operation?**

The result is generally `NULL`.

**15. What is the difference between COUNT(*) and COUNT(column_name) when NULL values exist?**

`COUNT(*)` counts all rows, while `COUNT(column_name)` counts only non-`NULL` values in the specified column.
