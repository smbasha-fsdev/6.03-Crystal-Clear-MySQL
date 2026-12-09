# Comparison Functions in MySQL

## 1. Introduction

Comparison functions in MySQL are used to compare two or more values and return a result based on their relationship.

They help us:
- Find the greater or smaller value.
- Compare multiple expressions.
- Handle `NULL` values during comparisons.
- Select the minimum or maximum value from a list.
- Compare values in SQL expressions.

The main comparison functions covered in this document are:

1. `GREATEST()`
2. `LEAST()`
3. `INTERVAL()`
4. `STRCMP()`

MySQL also provides comparison operators such as `=`, `!=`, `<>`, `>`, `<`, `>=`, `<=`, and `<=>`. These are operators, not functions.

## 2. GREATEST() Function

### Definition

The `GREATEST()` function returns the greatest (largest) value from two or more expressions.

### Syntax

```sql
GREATEST(value1, value2, value3, ...)
```

### Example 1: Comparing Numeric Values

```sql
SELECT GREATEST(10, 50, 30, 20) AS Result;
```

**Output:**

| Result |
|---:|
| 50 |

**Explanation:**
- The function receives four numeric values.
- MySQL compares all the supplied values.
- `50` is the greatest value.
- Therefore, the result is `50`.

### Example 2: Comparing String Values

```sql
SELECT GREATEST('Apple', 'Banana', 'Mango') AS Result;
```

**Output under a typical case-insensitive collation:**

| Result |
|---|
| Mango |

**Explanation:**
- MySQL compares the strings according to their collation.
- The greatest string according to the comparison rules is returned.
- String comparison is not necessarily based on the length of the strings.

### Example 3: Using GREATEST() with a Table

```sql
CREATE TABLE Employee_Performance (
    emp_id INT,
    emp_name VARCHAR(30),
    test1 INT,
    test2 INT,
    test3 INT
);
```

Insert records:

```sql
INSERT INTO Employee_Performance VALUES
(1, 'Arun', 80, 90, 85),
(2, 'Bala', 70, 65, 75),
(3, 'Charan', 95, 88, 92);
```

Query:

```sql
SELECT
    emp_id,
    emp_name,
    test1,
    test2,
    test3,
    GREATEST(test1, test2, test3) AS Highest_Mark
FROM Employee_Performance;
```

**Output:**

| emp_id | emp_name | test1 | test2 | test3 | Highest_Mark |
|---:|---|---:|---:|---:|---:|
| 1 | Arun | 80 | 90 | 85 | 90 |
| 2 | Bala | 70 | 65 | 75 | 75 |
| 3 | Charan | 95 | 88 | 92 | 95 |

**Explanation:**
- Arun's marks are `80`, `90`, and `85`. The greatest is `90`.
- Bala's marks are `70`, `65`, and `75`. The greatest is `75`.
- Charan's marks are `95`, `88`, and `92`. The greatest is `95`.
- `GREATEST()` evaluates the values separately for each row.

### Example 4: GREATEST() with NULL

```sql
SELECT GREATEST(10, NULL, 30) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- One of the arguments is `NULL`.
- In MySQL, `GREATEST()` returns `NULL` if any argument is `NULL`.

## 3. LEAST() Function

### Definition

The `LEAST()` function returns the smallest value from two or more expressions.

### Syntax

```sql
LEAST(value1, value2, value3, ...)
```

### Example 1: Comparing Numeric Values

```sql
SELECT LEAST(10, 50, 30, 20) AS Result;
```

**Output:**

| Result |
|---:|
| 10 |

**Explanation:**
- The function receives four numeric values.
- MySQL compares all the supplied values.
- `10` is the smallest value.
- Therefore, the result is `10`.

### Example 2: Comparing String Values

```sql
SELECT LEAST('Apple', 'Banana', 'Mango') AS Result;
```

**Output under a typical case-insensitive collation:**

| Result |
|---|
| Apple |

**Explanation:**
- MySQL compares the strings according to their collation.
- The smallest string according to the comparison rules is returned.

### Example 3: Using LEAST() with a Table

```sql
SELECT
    emp_id,
    emp_name,
    test1,
    test2,
    test3,
    LEAST(test1, test2, test3) AS Lowest_Mark
FROM Employee_Performance;
```

**Output:**

| emp_id | emp_name | test1 | test2 | test3 | Lowest_Mark |
|---:|---|---:|---:|---:|---:|
| 1 | Arun | 80 | 90 | 85 | 80 |
| 2 | Bala | 70 | 65 | 75 | 65 |
| 3 | Charan | 95 | 88 | 92 | 88 |

**Explanation:**
- Arun's lowest mark is `80`.
- Bala's lowest mark is `65`.
- Charan's lowest mark is `88`.
- `LEAST()` returns the smallest supplied value for each row.

### Example 4: LEAST() with NULL

```sql
SELECT LEAST(10, NULL, 30) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- One argument is `NULL`.
- MySQL returns `NULL` when any argument passed to `LEAST()` is `NULL`.

## 4. INTERVAL() Function

### Definition

The `INTERVAL()` function compares a value with an ordered list of values and returns the index of the interval in which the value belongs.

It returns:
- `0` if the first argument is smaller than the first comparison value.
- `1` if the first argument is smaller than the second comparison value but greater than or equal to the first.
- `2` if it is smaller than the third comparison value but greater than or equal to the second.
- And so on.

### Syntax

```sql
INTERVAL(value, value1, value2, value3, ...)
```

**Important:** The comparison values must be arranged in ascending order for meaningful interval results.

### Example 1: Basic Example

```sql
SELECT INTERVAL(25, 10, 20, 30, 40) AS Result;
```

**Output:**

| Result |
|---:|
| 2 |

**Explanation:**
- The first argument is `25`.
- The comparison values are `10`, `20`, `30`, and `40`.
- `25` is greater than or equal to `20`.
- `25` is less than `30`.
- Therefore, the function returns `2`.

### Example 2: Value Smaller Than the First Comparison Value

```sql
SELECT INTERVAL(5, 10, 20, 30, 40) AS Result;
```

**Output:**

| Result |
|---:|
| 0 |

**Explanation:**
- `5` is smaller than the first comparison value, `10`.
- Therefore, the result is `0`.

### Example 3: Value Equal to a Comparison Value

```sql
SELECT INTERVAL(20, 10, 20, 30, 40) AS Result;
```

**Output:**

| Result |
|---:|
| 2 |

**Explanation:**
- The value `20` is equal to the second comparison value.
- `INTERVAL()` returns the index of the interval beginning at that value.
- Therefore, the result is `2`.

### Example 4: Value Greater Than All Comparison Values

```sql
SELECT INTERVAL(50, 10, 20, 30, 40) AS Result;
```

**Output:**

| Result |
|---:|
| 4 |

**Explanation:**
- `50` is greater than all four comparison values.
- Therefore, the function returns `4`.

### Example 5: INTERVAL() with NULL

```sql
SELECT INTERVAL(NULL, 10, 20, 30) AS Result;
```

**Output:**

| Result |
|---:|
| -1 |

**Explanation:**
- The first argument is `NULL`.
- MySQL returns `-1` when the first argument is `NULL`.

## 5. STRCMP() Function

### Definition

The `STRCMP()` function compares two strings.

It returns:
- `0` if both strings are equal.
- `-1` if the first string is smaller than the second string.
- `1` if the first string is greater than the second string.

The comparison follows the applicable string collation.

### Syntax

```sql
STRCMP(string1, string2)
```

### Example 1: Equal Strings

```sql
SELECT STRCMP('MySQL', 'MySQL') AS Result;
```

**Output:**

| Result |
|---:|
| 0 |

**Explanation:**
- Both strings are equal under the comparison collation.
- Therefore, the function returns `0`.

### Example 2: First String Is Smaller

```sql
SELECT STRCMP('Apple', 'Banana') AS Result;
```

**Output:**

| Result |
|---:|
| -1 |

**Explanation:**
- The first string is smaller than the second string according to the applicable collation.
- Therefore, the result is `-1`.

### Example 3: First String Is Greater

```sql
SELECT STRCMP('Mango', 'Apple') AS Result;
```

**Output:**

| Result |
|---:|
| 1 |

**Explanation:**
- The first string is greater than the second string according to the applicable collation.
- Therefore, the result is `1`.

### Example 4: STRCMP() with Different Letter Cases

```sql
SELECT STRCMP('mysql', 'MySQL') AS Result;
```

**Output under a typical case-insensitive collation:**

| Result |
|---:|
| 0 |

**Explanation:**
- The strings contain the same letters with different cases.
- A case-insensitive collation treats them as equal.
- Therefore, the result is `0`.

**Important:** The result can differ under a case-sensitive or binary collation.

### Example 5: STRCMP() with NULL

```sql
SELECT STRCMP('MySQL', NULL) AS Result;
```

**Output:**

| Result |
|---|
| NULL |

**Explanation:**
- One argument is `NULL`.
- Therefore, the comparison result is `NULL`.

## 6. Difference Between GREATEST() and LEAST()

| GREATEST() | LEAST() |
|---|---|
| Returns the greatest value. | Returns the smallest value. |
| Accepts two or more expressions. | Accepts two or more expressions. |
| Returns `NULL` if any argument is `NULL`. | Returns `NULL` if any argument is `NULL`. |

### Example

```sql
SELECT
    GREATEST(10, 20, 30) AS Highest_Value,
    LEAST(10, 20, 30) AS Lowest_Value;
```

**Output:**

| Highest_Value | Lowest_Value |
|---:|---:|
| 30 | 10 |

## 7. Difference Between Comparison Functions and Comparison Operators

| Comparison functions | Comparison operators |
|---|---|
| Functions that compare values or select values based on comparison. | Operators that compare two expressions. |
| Examples: `GREATEST()`, `LEAST()`, `STRCMP()`, `INTERVAL()`. | Examples: `=`, `!=`, `<>`, `>`, `<`, `>=`, `<=`, `<=>`. |
| Used with function-call syntax. | Used between expressions. |

## 8. Important Points to Remember

1. `GREATEST()` returns the largest value from the supplied expressions.
2. `LEAST()` returns the smallest value from the supplied expressions.
3. `GREATEST()` and `LEAST()` return `NULL` if any argument is `NULL`.
4. String comparisons depend on the applicable collation.
5. `INTERVAL()` returns a zero-based interval index.
6. `INTERVAL()` requires comparison values in ascending order for meaningful results.
7. `INTERVAL()` returns `-1` when its first argument is `NULL`.
8. `STRCMP()` compares two strings.
9. `STRCMP()` returns `0` for equal strings, `-1` for a smaller first string, and `1` for a greater first string.
10. `STRCMP()` returns `NULL` if either argument is `NULL`.
11. Comparison operators and comparison functions are different SQL concepts.
12. `<=>` is MySQL's NULL-safe equality operator.

## 9. Interview Questions

**1. What are comparison functions in MySQL?**

Comparison functions compare values and return results based on their relationship.

**2. What is the purpose of GREATEST()?**

It returns the greatest value from two or more expressions.

**3. What is the purpose of LEAST()?**

It returns the smallest value from two or more expressions.

**4. What happens if one argument passed to GREATEST() is NULL?**

The function returns `NULL`.

**5. What happens if one argument passed to LEAST() is NULL?**

The function returns `NULL`.

**6. What is the purpose of INTERVAL()?**

It compares a value with an ordered list of values and returns the index of the interval in which the value belongs.

**7. What does INTERVAL(25, 10, 20, 30, 40) return?**

It returns `2`, because `25` falls between `20` and `30`.

**8. What does INTERVAL() return when its first argument is NULL?**

It returns `-1`.

**9. What is the purpose of STRCMP()?**

It compares two strings and returns `0`, `-1`, or `1`.

**10. What does STRCMP() return when both strings are equal?**

It returns `0`.

**11. What does STRCMP() return when the first string is smaller?**

It returns `-1`.

**12. What does STRCMP() return when the first string is greater?**

It returns `1`.

**13. Is STRCMP() always case-sensitive?**

No. Its comparison follows the applicable collation.

**14. What is the difference between GREATEST() and MAX()?**

`GREATEST()` compares expressions supplied in a single row or expression. `MAX()` is an aggregate function that finds the maximum value across rows.

**15. What is the difference between LEAST() and MIN()?**

`LEAST()` compares expressions supplied in a single row or expression. `MIN()` is an aggregate function that finds the minimum value across rows.
