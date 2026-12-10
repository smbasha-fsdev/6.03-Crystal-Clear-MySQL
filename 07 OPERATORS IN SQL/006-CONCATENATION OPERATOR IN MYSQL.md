# 06 – Concatenation Operator in MySQL

## What Is Concatenation?

**Concatenation** means combining two or more strings or values into a single string.

In simple words, concatenation is used to join multiple pieces of text together.

For example:

```text
'Hello' + 'World'
```

Conceptually, the result is:

```text
HelloWorld
```

In MySQL, we generally use the `CONCAT()` function to combine strings.

---

## 1. CONCAT() Function in MySQL

The `CONCAT()` function joins two or more strings and returns a single combined string.

### Syntax

```sql
SELECT CONCAT(value1, value2, value3, ...);
```

- `CONCAT()` is the function name.
- We can pass two or more arguments.
- MySQL combines the arguments in the order supplied.
- The result is a single string.

### Example 1: Concatenating Two Strings

```sql
SELECT CONCAT('Hello', 'World') AS RESULT;
```

**Output**

| RESULT |
|---|
| HelloWorld |

**Explanation**

MySQL combines `'Hello'` and `'World'` into one string.

### Example 2: Concatenating Multiple Strings

```sql
SELECT CONCAT('Hello', ' ', 'MySQL', ' ', 'World') AS RESULT;
```

**Output**

| RESULT |
|---|
| Hello MySQL World |

**Explanation**

Here, we pass five arguments:

1. `'Hello'`
2. `' '` – a space
3. `'MySQL'`
4. `' '` – another space
5. `'World'`

MySQL combines all five arguments in the same order.

**Important:** If we want spaces between words, we must include spaces as arguments.

---

## 2. Concatenating Table Columns

We can also use `CONCAT()` to combine values from multiple columns in a table.

### Example

Display the first name and last name of employees as a single full name.

```sql
SELECT
    CONCAT(F_NAME, ' ', L_NAME) AS FULL_NAME
FROM EMP;
```

**Explanation**

- `F_NAME` contains the employee's first name.
- `' '` adds a space between the names.
- `L_NAME` contains the employee's last name.
- `CONCAT()` combines all three values.
- `AS FULL_NAME` assigns an alias to the resulting column.

**Illustrative Output**

| FULL_NAME |
|---|
| Akash Pandey |
| John Williams |
| Andy J |
| Daniel King |

The actual rows displayed depend on the records present in the EMP table.

---

## 3. Concatenating Column Values with Text

We can combine table column values with fixed text.

### Example

Display each employee's name along with the message `is an employee`.

```sql
SELECT
    CONCAT(F_NAME, ' is an employee') AS EMPLOYEE_DETAILS
FROM EMP;
```

**Illustrative Output**

| EMPLOYEE_DETAILS |
|---|
| Akash is an employee |
| John is an employee |
| Andy is an employee |
| Daniel is an employee |

**Explanation**

For each row, MySQL combines the employee's first name with the fixed text.

---

## 4. Concatenating Numeric Values

The `CONCAT()` function can also combine numeric values with strings.

MySQL converts numeric arguments into their string representations before concatenating them.

### Example

```sql
SELECT CONCAT('Employee ID: ', 101) AS RESULT;
```

**Output**

| RESULT |
|---|
| Employee ID: 101 |

### Another Example

```sql
SELECT CONCAT('Salary: ', 25000) AS RESULT;
```

**Output**

| RESULT |
|---|
| Salary: 25000 |

**Explanation**

- `'Employee ID: '` is a string.
- `101` is a numeric value.
- MySQL converts `101` into text and combines it with the string.

---

## 5. Concatenating Column Values with Numeric Values

We can combine a column value with a number or other fixed text.

### Example

Display the employee's name along with a fixed message containing a numeric value.

```sql
SELECT
    CONCAT(F_NAME, ' - Employee Number: ', EMP_ID) AS DETAILS
FROM EMP;
```

**Illustrative Output**

| DETAILS |
|---|
| Akash - Employee Number: 1 |
| John - Employee Number: 5 |
| Andy - Employee Number: 8 |

**Explanation**

MySQL combines:

1. The employee's first name.
2. The fixed text `' - Employee Number: '`.
3. The employee ID.

The numeric employee ID is converted to text during concatenation.

---

## 6. CONCAT() with NULL Values

An important behavior of MySQL's `CONCAT()` function is that **if any argument is NULL, the complete result is NULL**.

### Example 1: Concatenating a String with NULL

```sql
SELECT CONCAT('Hello', NULL) AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

**Explanation**

One of the arguments is NULL. Therefore, the result of `CONCAT()` is NULL.

### Example 2: Concatenating Multiple Values with NULL

```sql
SELECT CONCAT('Hello', ' ', NULL, ' World') AS RESULT;
```

**Output**

| RESULT |
|---|
| NULL |

Even though other arguments contain valid strings, the NULL argument makes the entire result NULL.

### Important Note

If we want to replace NULL with an alternative value before concatenation, we can use `COALESCE()`.

Example:

```sql
SELECT CONCAT('Hello', ' ', COALESCE(NULL, 'MySQL')) AS RESULT;
```

**Output**

| RESULT |
|---|
| Hello MySQL |

Here, `COALESCE(NULL, 'MySQL')` returns the first non-NULL value, which is `'MySQL'`.

We will study `COALESCE()` in the MySQL functions section.

---

## 7. CONCAT_WS() – Concatenation with a Separator

MySQL also provides the `CONCAT_WS()` function.

`CONCAT_WS` means **Concatenate With Separator**.

It joins multiple values using a separator supplied as the first argument.

### Syntax

```sql
SELECT CONCAT_WS(separator, value1, value2, value3, ...);
```

- The first argument specifies the separator.
- The remaining arguments are the values to combine.
- MySQL places the separator between the values.
- NULL values among the values being joined are skipped.
- If the separator itself is NULL, the result is NULL.

### Example 1: Using a Space as Separator

```sql
SELECT CONCAT_WS(' ', 'Hello', 'MySQL', 'World') AS RESULT;
```

**Output**

| RESULT |
|---|
| Hello MySQL World |

### Example 2: Using a Hyphen as Separator

```sql
SELECT CONCAT_WS('-', '2026', '12', '09') AS RESULT;
```

**Output**

| RESULT |
|---|
| 2026-12-09 |

### Example 3: Using a Comma as Separator

```sql
SELECT CONCAT_WS(', ', 'Java', 'Python', 'MySQL') AS RESULT;
```

**Output**

| RESULT |
|---|
| Java, Python, MySQL |

### Example 4: CONCAT_WS() with NULL Values

```sql
SELECT CONCAT_WS(' ', 'Hello', NULL, 'MySQL') AS RESULT;
```

**Output**

| RESULT |
|---|
| Hello MySQL |

**Explanation**

Unlike `CONCAT()`, `CONCAT_WS()` skips NULL values among the values being joined.

Compare:

```sql
SELECT CONCAT('Hello', NULL, 'MySQL') AS RESULT;
```

Output:

| RESULT |
|---|
| NULL |

```sql
SELECT CONCAT_WS(' ', 'Hello', NULL, 'MySQL') AS RESULT;
```

Output:

| RESULT |
|---|
| Hello MySQL |

---

## 8. Difference Between CONCAT() and CONCAT_WS()

| CONCAT() | CONCAT_WS() |
|---|---|
| Joins strings directly. | Joins strings using a separator. |
| No separator argument is required. | First argument must be the separator. |
| NULL in any argument makes the result NULL. | NULL values among the joined values are skipped. |
| Example: `CONCAT('A','B')` | Example: `CONCAT_WS('-','A','B')` |
| Result: `AB` | Result: `A-B` |

---

## 9. Can We Use the Plus (+) Operator for String Concatenation in MySQL?

No. In MySQL, the `+` operator is used for arithmetic addition, not normal string concatenation.

### Example

```sql
SELECT 'Hello' + 'World' AS RESULT;
```

This does not concatenate the two strings. MySQL converts string values to numeric values for arithmetic evaluation where possible.

The result is not `HelloWorld`.

To combine strings, use:

```sql
SELECT CONCAT('Hello', 'World') AS RESULT;
```

**Output**

| RESULT |
|---|
| HelloWorld |

---

## 10. Can We Use the Double Pipe (||) Operator for Concatenation in MySQL?

In Oracle SQL, the double pipe operator `||` is used for string concatenation.

Example in Oracle:

```sql
SELECT 'Hello' || 'World' AS RESULT
FROM DUAL;
```

Output:

| RESULT |
|---|
| HelloWorld |

However, **in MySQL, `||` normally represents logical OR**, not string concatenation.

### Example in MySQL

```sql
SELECT 1 || 0 AS RESULT;
```

**Output**

| RESULT |
|---:|
| 1 |

Here, `1 || 0` is evaluated as a logical OR expression.

### What If We Want `||` to Work as a Concatenation Operator in MySQL?

MySQL provides a SQL mode called `PIPES_AS_CONCAT`.

When this SQL mode is enabled, `||` is interpreted as string concatenation.

Example:

```sql
SET SESSION sql_mode = 'PIPES_AS_CONCAT';
```

Now execute:

```sql
SELECT 'Hello' || 'World' AS RESULT;
```

**Output**

| RESULT |
|---|
| HelloWorld |

**Important Notes**

- Without `PIPES_AS_CONCAT`, `||` means logical OR in MySQL.
- With `PIPES_AS_CONCAT`, `||` means string concatenation.
- The SQL mode change applies to the current session.
- Setting `sql_mode` this way replaces the current session's SQL mode list. It can therefore change other SQL-mode behavior.
- For normal MySQL applications and learning, prefer `CONCAT()` because its behavior is explicit and portable across MySQL sessions.

---

# Important Points to Remember

1. Concatenation means joining two or more strings or values.
2. MySQL provides `CONCAT()` for string concatenation.
3. `CONCAT()` can combine strings, numbers and column values.
4. `CONCAT()` returns NULL if any argument is NULL.
5. `CONCAT_WS()` combines values using a separator.
6. `CONCAT_WS()` skips NULL values among the values being joined.
7. The `+` operator is used for arithmetic addition, not string concatenation.
8. In MySQL, `||` normally represents logical OR.
9. MySQL can interpret `||` as concatenation when `PIPES_AS_CONCAT` SQL mode is enabled.
10. Prefer `CONCAT()` for normal MySQL string concatenation.

---

# Interview Questions

### 1. What is concatenation?

Concatenation means combining two or more strings or values into a single string.

### 2. How do we perform string concatenation in MySQL?

We use the `CONCAT()` function.

Example:

```sql
SELECT CONCAT('Hello', 'World');
```

### 3. Can CONCAT() accept more than two arguments?

Yes. `CONCAT()` accepts two or more arguments.

### 4. What happens if one argument of CONCAT() is NULL?

The complete result becomes NULL.

### 5. What is CONCAT_WS()?

`CONCAT_WS()` means Concatenate With Separator. It combines values using a separator specified as the first argument.

### 6. What is the difference between CONCAT() and CONCAT_WS()?

`CONCAT()` joins values directly, whereas `CONCAT_WS()` joins values using a specified separator and skips NULL values among the values being joined.

### 7. Can we use the + operator for string concatenation in MySQL?

No. The `+` operator is used for arithmetic addition.

### 8. What is the default meaning of the || operator in MySQL?

By default, `||` represents logical OR in MySQL.

### 9. How can we use || for string concatenation in MySQL?

We can enable the `PIPES_AS_CONCAT` SQL mode.

### 10. Which function should we prefer for string concatenation in MySQL?

We should generally prefer `CONCAT()` because it clearly represents string concatenation without depending on SQL mode.

---

# One-Line Revision

> Concatenation means joining two or more values into a single string. In MySQL, we generally use `CONCAT()` for concatenation and `CONCAT_WS()` when we need a separator.
