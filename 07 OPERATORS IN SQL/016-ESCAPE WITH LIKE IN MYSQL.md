# 16 – ESCAPE with LIKE in MySQL

## What Is ESCAPE with LIKE?

The `ESCAPE` clause is used with the `LIKE` operator when we want to search for wildcard characters as normal characters instead of treating them as pattern-matching wildcards.

The `LIKE` operator uses two main wildcard characters:

- `%` represents zero or more characters.
- `_` represents exactly one character.

Sometimes our data itself contains `%` or `_`, and we need to search for these actual characters.

For this purpose, we can use the `ESCAPE` clause.

In simple words, **ESCAPE tells MySQL to treat the character following the escape character literally rather than as a wildcard.**

---

## 1. Syntax of ESCAPE with LIKE

```sql
SELECT column_name
FROM table_name
WHERE column_name LIKE pattern ESCAPE 'escape_character';
```

**Explanation:**

- `LIKE` specifies the pattern-matching condition.
- `pattern` contains the search pattern.
- `ESCAPE` specifies the character used to escape a wildcard.
- `escape_character` is the character that makes the next character in the pattern literal.

The escape character must be a single character.

---

## 2. Understanding the Default LIKE Wildcards

Before using `ESCAPE`, understand the two wildcard characters.

| Wildcard | Meaning | Example |
|---|---|---|
| `%` | Zero or more characters | `'A%'` |
| `_` | Exactly one character | `'A_'` |

For example:

```sql
SELECT
    'A_B' LIKE 'A_B' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

Here, `_` is treated as a wildcard representing exactly one character. Therefore, it matches the actual underscore in the string because that position contains one character.

To search specifically for the underscore character, we must escape it.

---

## 3. Searching for an Actual Percentage (%) Symbol

Suppose a column contains the value `50%` and we want to search for the actual percentage symbol.

### Example

```sql
SELECT
    '50%' LIKE '50!%' ESCAPE '!' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- `!` is specified as the escape character.
- `!%` tells MySQL to treat `%` as a normal percentage symbol.
- Therefore, the pattern matches the actual string `50%`.

Without escaping, `%` would represent zero or more characters.

---

## 4. Searching for an Actual Underscore (_) Symbol

Suppose a column contains the value `A_B` and we want to search for the actual underscore symbol.

### Example

```sql
SELECT
    'A_B' LIKE 'A!_B' ESCAPE '!' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- `!` is the escape character.
- `!_` tells MySQL to treat the underscore as a normal character.
- The pattern matches the actual string `A_B`.

Without escaping, `_` would represent exactly one character.

---

## 5. Using a Backslash (\\) as the Escape Character

MySQL uses the backslash (`\`) as the default escape character in `LIKE` patterns.

We can also specify it explicitly using the `ESCAPE` clause.

### Example

Search for the actual percentage symbol in the value `50%`.

```sql
SELECT
    '50%' LIKE '50\%' ESCAPE '\\' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- `\\` in the SQL string represents a single backslash under the usual MySQL string-literal rules.
- The backslash escapes the percentage symbol in the pattern.
- Therefore, `%` is treated as a literal character.

**Important:** MySQL string-literal backslash behavior can change when the `NO_BACKSLASH_ESCAPES` SQL mode is enabled. Using a different escape character, such as `!`, can make examples easier to understand.

---

## 6. Using ESCAPE with LIKE on a Table Column

We can use `ESCAPE` with an actual table column to search stored values containing wildcard characters.

### Example

Suppose a product table contains the following data:

| PRODUCT_ID | PRODUCT_CODE |
|---:|---|
| 1 | A_100 |
| 2 | A_200 |
| 3 | AB100 |
| 4 | A_300 |

Display product codes containing an actual underscore immediately after A.

```sql
SELECT PRODUCT_ID, PRODUCT_CODE
FROM PRODUCT
WHERE PRODUCT_CODE LIKE 'A!_%' ESCAPE '!';
```

### Explanation

- `A` matches the first character.
- `!_` matches an actual underscore.
- `%` matches zero or more characters after the underscore.

**Output**

| PRODUCT_ID | PRODUCT_CODE |
|---:|---|
| 1 | A_100 |
| 2 | A_200 |
| 4 | A_300 |

The value `AB100` is not selected because it does not contain an underscore after A.

**Note:** `PRODUCT` is an illustrative table used only for this example. It is not one of the three reference tables in our EMP, DEPT, and J_GRADE dataset.

---

## 7. Using Different Escape Characters

We are not required to use only `!` as the escape character. We can specify another single character.

### Example 1: Using #

```sql
SELECT
    '50%' LIKE '50#%' ESCAPE '#' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

Here, `#` escapes `%`.

### Example 2: Using @

```sql
SELECT
    'A_B' LIKE 'A@_B' ESCAPE '@' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

Here, `@` escapes `_`.

**Remember:** The character specified in the `ESCAPE` clause must match the character used in the pattern to escape the wildcard.

---

## 8. Searching for Both Percentage and Underscore Characters

We can escape both wildcard characters in the same pattern by using the same escape character.

### Example

Search for the exact string `A_50%`.

```sql
SELECT
    'A_50%' LIKE 'A!_50!%' ESCAPE '!' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- `A` matches the letter A.
- `!_` matches the actual underscore.
- `50` matches the characters 5 and 0.
- `!%` matches the actual percentage symbol.

Both wildcard characters are treated as normal characters.

---

## 9. ESCAPE with LIKE and Additional Wildcards

We can combine escaped wildcard characters with ordinary wildcard characters.

### Example

Search for strings that start with `A_` and may contain any characters after the underscore.

```sql
SELECT
    'A_100' LIKE 'A!_%' ESCAPE '!' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- `A` matches the first character.
- `!_` matches the actual underscore.
- `%` matches the remaining characters.

This pattern searches for values beginning with the literal characters `A_`.

---

## 10. ESCAPE with NOT LIKE

We can also use the `ESCAPE` clause with `NOT LIKE`.

### Example

Display values that do not contain an actual underscore immediately after A.

```sql
SELECT
    'AB100' NOT LIKE 'A!_%' ESCAPE '!' AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

### Explanation

- `A!_%` searches for strings beginning with the literal characters `A_`.
- `AB100` does not match that pattern.
- `NOT LIKE` reverses the matching condition.
- Therefore, the result is TRUE (`1`).

---

## 11. Important Rules to Remember

1. `ESCAPE` is used with `LIKE` to search for actual wildcard characters.
2. `%` normally represents zero or more characters.
3. `_` normally represents exactly one character.
4. The escape character makes the next character literal in the pattern.
5. We can use `!`, `#`, `@`, or another suitable single character as the escape character.
6. The escape character in the pattern must match the character specified in the `ESCAPE` clause.
7. We can escape `%` and `_` in the same pattern.
8. We can combine escaped characters with ordinary wildcards.
9. `ESCAPE` can also be used with `NOT LIKE`.
10. MySQL uses backslash as the default escape character in `LIKE` patterns, subject to SQL mode and string-literal rules.

---

# Interview Questions

### 1. What is the purpose of ESCAPE with LIKE in MySQL?

It allows us to search for actual wildcard characters such as `%` and `_` instead of treating them as pattern-matching wildcards.

### 2. Which wildcard characters are commonly used with LIKE?

- `%` represents zero or more characters.
- `_` represents exactly one character.

### 3. How do you search for an actual percentage symbol?

```sql
SELECT '50%' LIKE '50!%' ESCAPE '!' AS RESULT;
```

### 4. How do you search for an actual underscore?

```sql
SELECT 'A_B' LIKE 'A!_B' ESCAPE '!' AS RESULT;
```

### 5. Can we use a character other than ! as an escape character?

Yes. We can use another single character, such as `#` or `@`, and specify it in the `ESCAPE` clause.

### 6. Can we escape both % and _ in one pattern?

Yes. We can use the same escape character before both wildcard characters.

### 7. Can we use ESCAPE with NOT LIKE?

Yes. The `ESCAPE` clause can be used with both `LIKE` and `NOT LIKE`.

### 8. What is the default escape character in MySQL LIKE patterns?

The backslash (`\`) is the default escape character, subject to SQL mode and string-literal behavior.

### 9. Is ESCAPE used to search for ordinary characters?

It is mainly useful when we need to treat wildcard characters as ordinary literal characters.

### 10. What is the difference between LIKE and ESCAPE with LIKE?

`LIKE` performs pattern matching. `ESCAPE` changes how a designated character in the pattern is interpreted so that wildcard characters can be searched for literally.

---

# One-Line Revision

> The ESCAPE clause in MySQL is used with LIKE or NOT LIKE to search for actual wildcard characters such as % and _ by treating them as literal characters.
