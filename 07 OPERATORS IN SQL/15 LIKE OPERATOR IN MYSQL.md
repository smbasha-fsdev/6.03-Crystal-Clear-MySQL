# 15 – LIKE Operator in MySQL

## What Is the LIKE Operator?

The **LIKE operator** is used to search for a specified pattern in a column.

In simple words, `LIKE` helps us retrieve records by checking whether a column value matches a particular pattern.

It is commonly used with the `WHERE` clause to perform pattern matching on string values.

The `LIKE` operator mainly uses two wildcard characters:

1. `%` (Percentage symbol)
2. `_` (Underscore symbol)

---

## 1. Syntax of LIKE Operator

```sql
SELECT column_name
FROM table_name
WHERE column_name LIKE pattern;
```

**Explanation:**

- `LIKE` specifies the pattern-matching condition.
- `column_name` is the column in which we want to search.
- `pattern` is the value or pattern we want to match.
- Wildcards can be used to match different characters.

---

## 2. Wildcard Characters Used with LIKE

MySQL supports two main wildcard characters with the `LIKE` operator.

### A. Percentage (%) Wildcard

The `%` wildcard represents zero, one, or multiple characters.

**Examples:**

| Pattern | Meaning |
|---|---|
| `'A%'` | Starts with A |
| `'%A'` | Ends with A |
| `'%A%'` | Contains A anywhere |
| `'S%h'` | Starts with S and ends with h |
| `'A%B%C'` | Starts with A, followed later by B, and ends with C |

### B. Underscore (_) Wildcard

The `_` wildcard represents exactly one character.

**Examples:**

| Pattern | Meaning |
|---|---|
| `'A_'` | Starts with A and has exactly one more character |
| `'_A'` | Ends with A and has exactly one character before it |
| `'A__'` | Starts with A and has exactly two more characters |
| `'_A_'` | Has exactly three characters, with A in the middle |
| `'__A%'` | Has A as its third character, followed by zero or more characters |

**Important Difference:**

- `%` represents zero or more characters.
- `_` represents exactly one character.

---

## 3. LIKE Operator with Percentage (%) at the End

We can use `%` at the end of a pattern to retrieve values that start with a particular character or sequence of characters.

### Example

Display employees whose first name starts with A.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'A%';
```

### Explanation

- `'A%'` means the first character must be A.
- `%` allows any number of characters after A.
- Names such as Akash and Andy match this pattern.

**Illustrative Output**

| EMP_ID | F_NAME |
|---:|---|
| 8 | Andy |
| 20 | Akash |

*The output is illustrative; actual results depend on the records in your EMP table.*

---

## 4. LIKE Operator with Percentage (%) at the Beginning

We can use `%` at the beginning of a pattern to retrieve values that end with a particular character or sequence of characters.

### Example

Display employees whose first name ends with a.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE '%a';
```

### Explanation

- `'%a'` means the name must end with a.
- `%` allows any number of characters before a.
- Names ending with a match this pattern.

---

## 5. LIKE Operator with Percentage (%) at Both Ends

We can use `%` at both the beginning and end of a pattern to search for a character or sequence anywhere inside a value.

### Example

Display employees whose first name contains the letter a.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE '%a%';
```

### Explanation

- The first `%` allows any characters before a.
- `a` is the character we want to search for.
- The second `%` allows any characters after a.

The pattern matches names containing a anywhere.

---

## 6. LIKE Operator with Underscore (_) Wildcard

The `_` wildcard represents exactly one character.

### Example 1: One Character

Display employees whose first name contains exactly five characters.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE '_____';
```

### Explanation

Each underscore represents exactly one character.

Five underscores mean the name must contain exactly five characters.

### Example 2: Starts with A and Has One More Character

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'A_';
```

This pattern matches names containing exactly two characters, where the first character is A.

### Example 3: Starts with A and Has Three More Characters

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'A___';
```

This pattern matches names containing exactly four characters, where the first character is A.

---

## 7. LIKE Operator with Multiple Wildcards

We can combine `%` and `_` in the same pattern.

### Example 1

Display employees whose first name starts with A and contains at least three additional characters.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'A___%';
```

**Explanation:**

- `A` requires the first character to be A.
- `___` requires at least three additional characters.
- `%` allows any number of additional characters after those three characters.

### Example 2

Display employees whose first name has A as its second character.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE '_A%';
```

**Explanation:**

- `_` represents the first character.
- `A` must be the second character.
- `%` allows any number of characters after A.

### Example 3

Display employees whose first name starts with S and ends with h.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'S%h';
```

**Explanation:**

- `S` must be the first character.
- `%` allows any number of characters in between.
- `h` must be the last character.

---

## 8. LIKE Operator with Multiple Conditions

We can combine multiple `LIKE` conditions using `AND` and `OR`.

### Example 1: Using OR

Display employees whose first names start with A or S.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'A%'
OR F_NAME LIKE 'S%';
```

**Explanation:**

- The first condition checks names starting with A.
- The second condition checks names starting with S.
- `OR` selects a record if either condition is TRUE.

### Example 2: Using AND

Display employees whose first names start with A and end with h.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME LIKE 'A%'
AND F_NAME LIKE '%h';
```

**Explanation:**

Both conditions must be TRUE:

1. The name must start with A.
2. The name must end with h.

---

## 9. NOT LIKE Operator

The `NOT LIKE` operator is used to retrieve values that do not match a specified pattern.

### Example

Display employees whose first names do not start with A.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME NOT LIKE 'A%';
```

### Explanation

- `'A%'` represents names starting with A.
- `NOT LIKE` excludes names matching that pattern.
- Employees whose names do not start with A are selected.

**Important:** A NULL value does not satisfy `NOT LIKE` because the comparison evaluates to UNKNOWN.

---

## 10. LIKE Operator with Numeric Values

The `LIKE` operator is primarily used for string pattern matching.

When used with a numeric expression, MySQL can convert the value to a string for the comparison.

### Example

```sql
SELECT EMP_ID, SALARY
FROM EMP
WHERE SALARY LIKE '12%';
```

### Explanation

MySQL compares the string representation of the salary with the pattern `'12%'`.

This selects salary values whose string representation starts with `12`.

**Best Practice:** For numeric range or exact numeric comparisons, use numeric operators such as `=`, `>`, `<`, and `BETWEEN` rather than `LIKE`.

---

## 11. LIKE Operator with Case Sensitivity

Whether `LIKE` is case-sensitive depends on the collation of the compared strings.

For example, a case-insensitive collation generally treats `A` and `a` as equivalent.

### Example

```sql
SELECT
    'Akash' LIKE 'a%' AS CASE_CHECK;
```

With a case-insensitive collation, the result is TRUE (`1`).

With a case-sensitive comparison, the result can be FALSE (`0`).

### Explicit Case-Sensitive Comparison

We can use the `BINARY` operator to perform a case-sensitive comparison.

```sql
SELECT
    BINARY 'Akash' LIKE 'a%' AS CASE_CHECK;
```

**Output**

| CASE_CHECK |
|---:|
| 0 |

Here, uppercase `A` does not match lowercase `a`.

**Important:** Case sensitivity depends on the character set and collation used by the comparison. Do not assume every MySQL database uses the same behavior.

---

## 12. LIKE Operator with NULL Values

The `LIKE` operator cannot determine whether NULL matches a pattern.

### Example

```sql
SELECT
    NULL LIKE 'A%' AS LIKE_RESULT,
    NULL NOT LIKE 'A%' AS NOT_LIKE_RESULT;
```

**Output**

| LIKE_RESULT | NOT_LIKE_RESULT |
|---|---|
| NULL | NULL |

**Explanation:**

- NULL represents an unknown value.
- MySQL cannot determine whether it matches or does not match the pattern.
- Both conditions evaluate to UNKNOWN.

To find NULL values, use `IS NULL` instead.

```sql
SELECT EMP_ID, F_NAME
FROM EMP
WHERE F_NAME IS NULL;
```

---

## 13. LIKE Operator with ESCAPE Character

Sometimes we need to search for the actual `%` or `_` character instead of treating it as a wildcard.

For this purpose, MySQL supports the `ESCAPE` clause with `LIKE`.

### Example

Suppose we want to search for a value containing an actual percentage symbol.

```sql
SELECT '50%' LIKE '50!%' ESCAPE '!' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- `!` is specified as the escape character.
- `!%` means the percentage symbol should be treated literally.
- Therefore, the pattern matches the actual string `50%`.

Another example:

```sql
SELECT 'A_B' LIKE 'A!_B' ESCAPE '!' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

Here, `!_` treats the underscore as a normal character rather than a wildcard.

**Note:** More detailed escape-pattern examples are covered in the separate **ESCAPE with LIKE** topic.

---

## 14. Important Rules to Remember

1. `LIKE` is used for pattern matching.
2. It is commonly used with the `WHERE` clause.
3. `%` represents zero or more characters.
4. `_` represents exactly one character.
5. `%` can be used at the beginning, end, or both ends of a pattern.
6. `%` and `_` can be combined in one pattern.
7. `NOT LIKE` selects values that do not match a pattern.
8. Case sensitivity depends on the comparison collation.
9. NULL comparisons using `LIKE` or `NOT LIKE` evaluate to UNKNOWN.
10. Use `IS NULL` to check NULL values.
11. `LIKE` can also compare numeric expressions after string conversion, but numeric operators are generally more appropriate for numeric comparisons.
12. Use `ESCAPE` when searching for literal wildcard characters.

---

# Interview Questions

### 1. What is the LIKE operator in MySQL?

`LIKE` is used to search for a specified pattern in a column.

### 2. What are the two main wildcards used with LIKE?

- `%` represents zero or more characters.
- `_` represents exactly one character.

### 3. What is the difference between % and _?

`%` can represent any number of characters, including zero. `_` represents exactly one character.

### 4. How do you find names starting with A?

```sql
SELECT *
FROM EMP
WHERE F_NAME LIKE 'A%';
```

### 5. How do you find names ending with A?

```sql
SELECT *
FROM EMP
WHERE F_NAME LIKE '%A';
```

### 6. How do you find names containing A anywhere?

```sql
SELECT *
FROM EMP
WHERE F_NAME LIKE '%A%';
```

### 7. How do you find names containing exactly five characters?

```sql
SELECT *
FROM EMP
WHERE F_NAME LIKE '_____';
```

### 8. What is NOT LIKE?

`NOT LIKE` retrieves values that do not match the specified pattern.

### 9. Is LIKE case-sensitive in MySQL?

It depends on the collation used for the comparison.

### 10. Can we use LIKE with numeric values?

Yes. MySQL can convert numeric values to strings for pattern matching, but numeric operators are generally preferable for numeric comparisons.

### 11. What happens when LIKE compares a NULL value?

The result is UNKNOWN (NULL).

### 12. How can we search for an actual percentage symbol using LIKE?

We can use an escape character with the `ESCAPE` clause.

---

# One-Line Revision

> The LIKE operator in MySQL is used for pattern matching with the % wildcard for zero or more characters and the _ wildcard for exactly one character.
