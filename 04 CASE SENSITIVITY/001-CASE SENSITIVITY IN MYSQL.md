# Case Sensitivity in MySQL

## 1. Introduction

**Definition:**

Case sensitivity refers to whether uppercase and lowercase letters are treated as the same or as different characters when MySQL processes names and compares values.

For example:

- `MYSQL`
- `MySQL`
- `mysql`

Depending on the type of comparison and MySQL settings, these values may be treated as equal or different.

In MySQL, case sensitivity is not the same for every operation. It depends on:

1. String comparisons and collations.
2. Database and table names.
3. Column and other identifier names.
4. Operating system and MySQL configuration.

## 2. Case Sensitivity in String Comparisons

String comparisons are used when comparing character values stored in columns or supplied as string literals.

In MySQL, string comparisons depend mainly on the **collation**.

A collation defines how strings are compared and sorted.

### 2.1 Case-Insensitive Comparison

A case-insensitive comparison treats uppercase and lowercase versions of a letter as equal.

For example:

```sql
SELECT 'MySQL' = 'mysql';
```

**Output:**

| 'MySQL' = 'mysql' |
|---:|
| 1 |

**Explanation:**

- `'MySQL'` is the first string.
- `'mysql'` is the second string.
- `=` compares both strings.
- The result is `1`, which means TRUE.

In MySQL 8.4, the default character set and collation are `utf8mb4` and `utf8mb4_0900_ai_ci`, respectively, unless they have been changed.

The collation name contains the following parts:

| Part | Meaning |
|---|---|
| `utf8mb4` | Character set |
| `0900` | Unicode Collation Algorithm version |
| `ai` | Accent-insensitive |
| `ci` | Case-insensitive |

Therefore, the default collation performs case-insensitive comparisons.

### 2.2 Case-Sensitive Comparison

A case-sensitive comparison treats uppercase and lowercase letters as different characters.

For example:

```sql
SELECT
    'MySQL' COLLATE utf8mb4_0900_as_cs =
    'mysql' COLLATE utf8mb4_0900_as_cs;
```

**Output:**

| Comparison result |
|---:|
| 0 |

**Explanation:**

- Both strings use the `utf8mb4_0900_as_cs` collation.
- `as` means accent-sensitive.
- `cs` means case-sensitive.
- Since `M` and `m` have different letter cases, the strings are not equal.
- The result is `0`, which means FALSE.

### 2.3 Difference Between Case-Sensitive and Case-Insensitive Comparison

| Case-sensitive | Case-insensitive |
|---|---|
| Uppercase and lowercase letters are treated differently. | Uppercase and lowercase letters are treated as equal when the remaining comparison rules match. |
| `A` and `a` are different. | `A` and `a` are treated as equal. |
| Uses a case-sensitive collation. | Uses a case-insensitive collation. |

## 3. Understanding Collations

A collation determines how character strings are compared and sorted.

MySQL provides different collations for different comparison requirements.

Some common collation suffixes are:

| Suffix | Meaning |
|---|---|
| `_ci` | Case-insensitive |
| `_cs` | Case-sensitive |
| `_ai` | Accent-insensitive |
| `_as` | Accent-sensitive |
| `_bin` | Binary collation |

**Examples:**

- `utf8mb4_0900_ai_ci` – Accent-insensitive and case-insensitive.
- `utf8mb4_0900_as_cs` – Accent-sensitive and case-sensitive.
- `utf8mb4_bin` – Binary comparison based on character encoding bytes.

### 3.1 Checking the Collation of a String

The `COLLATION()` function returns the collation of a string expression.

**Example:**

```sql
SELECT COLLATION('MySQL');
```

The result identifies the collation assigned to the string expression.

### 3.2 Applying a Collation Using COLLATE

The `COLLATE` clause can be used to specify how a string comparison should be performed.

**Syntax:**

```sql
expression COLLATE collation_name
```

**Example 1: Case-insensitive comparison**

```sql
SELECT
    'JAVA' COLLATE utf8mb4_0900_ai_ci =
    'java' COLLATE utf8mb4_0900_ai_ci;
```

**Output:**

| Comparison result |
|---:|
| 1 |

**Example 2: Case-sensitive comparison**

```sql
SELECT
    'JAVA' COLLATE utf8mb4_0900_as_cs =
    'java' COLLATE utf8mb4_0900_as_cs;
```

**Output:**

| Comparison result |
|---:|
| 0 |

**Remember:**

The `COLLATE` clause changes the comparison rules for the expression. It does not change the original stored value.

## 4. Case Sensitivity in Table Data

Consider a table named `student`.

| name | gender |
|---|---|
| Cat | Male |
| Rat | Female |
| Tiger | Female |
| Lion | male |

The result of comparing the `gender` column with a string depends on the collation of that column and the comparison expression.

### Example 1: Case-insensitive comparison

```sql
SELECT *
FROM student
WHERE gender = 'Male';
```

If the `gender` column uses a case-insensitive collation, both `Male` and `male` can match the condition.

**Example output:**

| name | gender |
|---|---|
| Cat | Male |
| Lion | male |

### Example 2: Case-sensitive comparison

```sql
SELECT *
FROM student
WHERE gender COLLATE utf8mb4_0900_as_cs = 'Male';
```

**Output:**

| name | gender |
|---|---|
| Cat | Male |

**Explanation:**

- The `COLLATE` clause applies a case-sensitive collation to the `gender` expression.
- Only the value `Male` matches the specified value.
- The value `male` does not match because its letter case is different.

**Important:** These examples assume that `gender` is a nonbinary character column using a compatible `utf8mb4` character set.

## 5. Case Sensitivity in Database and Table Names

Case sensitivity in database and table names is different from case sensitivity in string comparisons.

It depends on the operating system's file system and the MySQL system variable `lower_case_table_names`.

### 5.1 Windows

On Windows, database and table names are generally case-insensitive.

For example, a table created as:

```sql
CREATE TABLE student (
    id INT,
    name VARCHAR(50)
);
```

Can generally be referenced using:

```sql
SELECT * FROM student;
```

```sql
SELECT * FROM STUDENT;
```

Both refer to the same table under the usual Windows configuration.

### 5.2 Linux and Unix-like Systems

On most Linux and Unix-like systems, database and table names are case-sensitive by default.

For example:

```sql
CREATE TABLE student (
    id INT,
    name VARCHAR(50)
);
```

The following statement refers to the table using the correct case:

```sql
SELECT * FROM student;
```

But the following may fail because the table name uses different letter case:

```sql
SELECT * FROM STUDENT;
```

### 5.3 macOS

On macOS, the default file system is generally case-insensitive, but case-sensitive file systems are also possible.

Therefore, behavior depends on the file system and MySQL configuration.

## 6. Understanding lower_case_table_names

`lower_case_table_names` is a MySQL system variable that controls how database and table names are stored and compared.

It has three possible values:

| Value | Meaning |
|---:|---|
| `0` | Names are stored using the letter case specified when created. Comparisons are case-sensitive. |
| `1` | Names are stored in lowercase. Comparisons are case-insensitive. |
| `2` | Names are stored using the specified letter case, but comparisons are performed in lowercase. |

### 6.1 Checking the Current Setting

```sql
SHOW VARIABLES LIKE 'lower_case_table_names';
```

This query displays the current value of the `lower_case_table_names` system variable.

### 6.2 Important Points

1. The default setting depends on the operating system and file system.
2. The common default on Linux is `0`.
3. The common default on Windows is `1`.
4. The common default on macOS is `2`.
5. The variable must be configured before initializing the MySQL server.
6. Changing it after server initialization is not permitted.
7. Do not change this setting casually because it can affect database and table name compatibility.

## 7. Case Sensitivity in Column Names

Column names are not case-sensitive in MySQL.

For example, consider a table with a column named `name`.

The following queries refer to the same column:

```sql
SELECT name FROM student;
```

```sql
SELECT NAME FROM student;
```

```sql
SELECT Name FROM student;
```

All three queries refer to the same column.

## 8. Case Sensitivity in Table Aliases

Table alias case sensitivity can vary depending on the operating system and MySQL configuration.

For maximum portability, use the same letter case whenever you declare and refer to a table alias.

**Example:**

```sql
SELECT s.name
FROM student AS s;
```

Here, `s` is the table alias.

Use the same alias spelling consistently throughout the query.

## 9. Best Practices

1. Use lowercase names for databases and tables.
2. Use consistent naming conventions for columns and aliases.
3. Do not depend on operating-system-specific case behavior.
4. Choose the appropriate collation based on application requirements.
5. Use a case-sensitive collation when uppercase and lowercase values must be distinguished.
6. Use a case-insensitive collation when uppercase and lowercase values should be treated as equivalent.
7. Check the current collation before assuming how a string comparison will behave.
8. Test database and table names before moving a database between Windows and Linux systems.

## 10. Quick Revision

| Area | MySQL case-sensitivity behavior |
|---|---|
| String comparisons | Depends on collation and operand types. |
| Default MySQL 8.4 string collation | `utf8mb4_0900_ai_ci` |
| Database names | Depends on operating system and `lower_case_table_names`. |
| Table names | Depends on operating system and `lower_case_table_names`. |
| Column names | Not case-sensitive. |
| Column aliases | Not case-sensitive. |
| Table aliases | Can vary by operating system and configuration. |
| Binary strings | Comparisons are based on byte values. |

**Final Revision:**

- Case-sensitive = Uppercase and lowercase are different.
- Case-insensitive = Uppercase and lowercase are treated as equal.
- Collation = Rules used to compare and sort strings.
- `COLLATE` = Specifies a collation for an expression.
- `lower_case_table_names` = Controls database and table name handling.
- Column names = Not case-sensitive in MySQL.

## Official MySQL References

1. [Case Sensitivity in String Searches](https://dev.mysql.com/doc/refman/8.4/en/case-sensitivity.html)
2. [Identifier Case Sensitivity](https://dev.mysql.com/doc/refman/8.4/en/identifier-case-sensitivity.html)
3. [MySQL Server System Variables](https://dev.mysql.com/doc/refman/8.4/en/server-system-variables.html)
