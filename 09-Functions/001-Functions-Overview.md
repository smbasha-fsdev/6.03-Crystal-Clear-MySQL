# Functions Overview in MySQL

## 1. What is a Function in MySQL?

A **function** is a predefined operation that performs a specific task and returns a result.

Functions help us perform different operations on data without writing the complete logic ourselves.

We can use functions to:

- Perform calculations on numeric values.
- Manipulate characters and strings.
- Work with dates and times.
- Handle NULL values.
- Convert one data type into another.
- Compare values.
- Perform aggregate calculations.
- Process JSON data.
- Perform conditional operations.
- Perform many other database operations.

### Examples

```sql
SELECT UPPER('mysql');
```

**Output:**

| UPPER('mysql') |
|---|
| MYSQL |

```sql
SELECT ROUND(125.678, 2);
```

**Output:**

| ROUND(125.678, 2) |
|---:|
| 125.68 |

```sql
SELECT CURDATE();
```

**Purpose:** Returns the current date.

The actual output depends on the date when the query is executed.

---

## 2. Basic Syntax of a Function

### Syntax

```sql
SELECT function_name(argument1, argument2, ...);
```

**Explanation:**

- `SELECT` is used to retrieve the result.
- `function_name` specifies the function to execute.
- Arguments are the values or expressions supplied to the function.
- Some functions require arguments, while others do not.

### Example 1 – Function with an argument

```sql
SELECT UPPER('hello') AS result;
```

**Output:**

| result |
|---|
| HELLO |

### Example 2 – Function with multiple arguments

```sql
SELECT ROUND(125.678, 2) AS result;
```

**Output:**

| result |
|---:|
| 125.68 |

Here:
- First argument: `125.678` – number to round.
- Second argument: `2` – number of decimal places.

### Example 3 – Function without arguments

```sql
SELECT NOW() AS current_date_time;
```

Returns the current date and time of the MySQL session.

---

## 3. Types and Categories of Functions in MySQL

MySQL provides many built-in functions. They are organized into different function families according to the operations they perform.

For learning purposes, we will study the following categories separately.

```text
                         MYSQL FUNCTIONS
                                |
       ┌────────────────────────┼─────────────────────────┐
       |                        |                         |
       ↓                        ↓                         ↓
  STRING FUNCTIONS       NUMERIC FUNCTIONS        DATE AND TIME
                                                      FUNCTIONS
       |                        |                         |
       └────────────────────────┼─────────────────────────┘
                                |
       ┌────────────────────────┼─────────────────────────┐
       |                        |                         |
       ↓                        ↓                         ↓
 CONVERSION FUNCTIONS    CONTROL FLOW FUNCTIONS   NULL-HANDLING
                                                     FUNCTIONS
       |                        |                         |
       └────────────────────────┼─────────────────────────┘
                                |
       ┌────────────────────────┼─────────────────────────┐
       |                        |                         |
       ↓                        ↓                         ↓
 COMPARISON FUNCTIONS    AGGREGATE FUNCTIONS       WINDOW FUNCTIONS
       |                        |                         |
       └────────────────────────┼─────────────────────────┘
                                |
       ┌────────────────────────┼─────────────────────────┐
       |                        |                         |
       ↓                        ↓                         ↓
  BIT FUNCTIONS           JSON FUNCTIONS          FULL-TEXT FUNCTIONS
       |                        |                         |
       └────────────────────────┼─────────────────────────┘
                                |
       ┌────────────────────────┼─────────────────────────┐
       |                        |                         |
       ↓                        ↓                         ↓
 SPATIAL FUNCTIONS     ENCRYPTION FUNCTIONS     INFORMATION FUNCTIONS
                                |
                                ↓
                       OTHER MYSQL FUNCTIONS
```

This is a learning roadmap, not a strict hierarchy defined by MySQL. Some functions can belong to more than one conceptual category.

---

## 4. String Functions

**String Functions** are used to perform operations on character and string values.

They help us:
- Convert text into uppercase or lowercase.
- Find the length of a string.
- Join multiple strings.
- Extract a part of a string.
- Remove spaces.
- Replace characters or words.
- Search for characters within a string.

### Important examples

| Function | Purpose |
|---|---|
| `UPPER()` | Converts text into uppercase |
| `LOWER()` | Converts text into lowercase |
| `LENGTH()` | Returns the length in bytes |
| `CHAR_LENGTH()` | Returns the number of characters |
| `CONCAT()` | Joins strings |
| `CONCAT_WS()` | Joins strings using a separator |
| `SUBSTRING()` | Extracts part of a string |
| `LEFT()` | Returns characters from the left |
| `RIGHT()` | Returns characters from the right |
| `TRIM()` | Removes specified leading and trailing characters |
| `LTRIM()` | Removes leading spaces |
| `RTRIM()` | Removes trailing spaces |
| `REPLACE()` | Replaces occurrences of a substring |
| `INSTR()` | Finds the position of a substring |
| `LOCATE()` | Finds the position of a substring |
| `REVERSE()` | Reverses a string |
| `REPEAT()` | Repeats a string |
| `LPAD()` | Pads a string on the left |
| `RPAD()` | Pads a string on the right |

### Example

```sql
SELECT UPPER('mysql') AS result;
```

**Output:**

| result |
|---|
| MYSQL |

Detailed explanations, syntax, arguments, examples and outputs will be provided in the String Functions file.

---

## 5. Numeric Functions

**Numeric Functions** are used to perform mathematical operations on numeric values.

They help us:
- Round numbers.
- Find absolute values.
- Find the smallest or largest integer near a number.
- Calculate powers and square roots.
- Calculate remainders.
- Perform trigonometric operations.
- Generate random numbers.

### Important examples

| Function | Purpose |
|---|---|
| `ABS()` | Returns the absolute value |
| `CEIL()` / `CEILING()` | Returns the smallest integer greater than or equal to a value |
| `FLOOR()` | Returns the largest integer less than or equal to a value |
| `ROUND()` | Rounds a number |
| `TRUNCATE()` | Removes decimal places without rounding |
| `MOD()` | Returns the remainder |
| `POWER()` | Calculates a power |
| `SQRT()` | Calculates the square root |
| `SIGN()` | Returns the sign of a number |
| `RAND()` | Generates a random number |
| `PI()` | Returns the value of pi |
| `EXP()` | Calculates the exponential value |
| `LOG()` | Calculates a logarithm |
| `LOG10()` | Calculates a base-10 logarithm |
| `GREATEST()` | Returns the greatest argument |
| `LEAST()` | Returns the smallest argument |

### Example

```sql
SELECT ROUND(125.678, 2) AS result;
```

**Output:**

| result |
|---:|
| 125.68 |

---

## 6. Date and Time Functions

**Date and Time Functions** are used to work with date, time, datetime and timestamp values.

They help us:
- Retrieve the current date and time.
- Extract year, month and day.
- Extract hours, minutes and seconds.
- Add or subtract time intervals.
- Calculate the difference between dates.
- Format dates.
- Convert date and time values.
- Find the last day of a month.
- Work with timestamps and time zones.

### Important examples

| Function | Purpose |
|---|---|
| `CURDATE()` | Returns the current date |
| `CURRENT_DATE()` | Returns the current date |
| `NOW()` | Returns the current date and time |
| `CURRENT_TIMESTAMP()` | Returns the current timestamp |
| `CURTIME()` | Returns the current time |
| `LOCALTIME()` | Returns the current date and time |
| `LOCALTIMESTAMP()` | Returns the current date and time |
| `SYSDATE()` | Returns the date and time when the function executes |
| `DATE()` | Extracts the date part |
| `TIME()` | Extracts the time part |
| `YEAR()` | Extracts the year |
| `MONTH()` | Extracts the month |
| `DAY()` | Extracts the day of the month |
| `HOUR()` | Extracts the hour |
| `MINUTE()` | Extracts the minute |
| `SECOND()` | Extracts the second |
| `DAYNAME()` | Returns the weekday name |
| `MONTHNAME()` | Returns the month name |
| `DAYOFWEEK()` | Returns the weekday number |
| `DAYOFYEAR()` | Returns the day number within the year |
| `DATEDIFF()` | Calculates the difference in days |
| `TIMEDIFF()` | Calculates the difference between time values |
| `DATE_ADD()` | Adds an interval to a date |
| `DATE_SUB()` | Subtracts an interval from a date |
| `ADDDATE()` | Adds an interval to a date |
| `SUBDATE()` | Subtracts an interval from a date |
| `LAST_DAY()` | Returns the last day of a month |
| `DATE_FORMAT()` | Formats a date |
| `STR_TO_DATE()` | Converts a string into a date |
| `TIMESTAMPDIFF()` | Calculates a difference in a specified unit |
| `TIMESTAMPADD()` | Adds an interval to a datetime value |
| `EXTRACT()` | Extracts a specified date or time part |
| `UNIX_TIMESTAMP()` | Returns a Unix timestamp |
| `FROM_UNIXTIME()` | Converts a Unix timestamp into a date/time value |

### Example

```sql
SELECT CURDATE() AS today;
```

Returns the current date.

**Important:** Date and time functions form their own functional category in our learning material. Many of them are scalar functions because they return a result for each evaluated row.

---

## 7. Conversion Functions

**Conversion Functions** are used to convert values from one data type into another.

They help us convert:
- Strings into numbers.
- Numbers into strings.
- Values into date or time types.
- Values into other supported data types.

### Important examples

| Function | Purpose |
|---|---|
| `CAST()` | Converts a value into a specified data type |
| `CONVERT()` | Converts a value into a specified data type |
| `BINARY` | Cast operator used to produce a binary string |

### Example

```sql
SELECT CAST('100' AS UNSIGNED) AS result;
```

**Output:**

| result |
|---:|
| 100 |

Here, the string `'100'` is converted into an unsigned integer.

---

## 8. Control Flow Functions

**Control Flow Functions** are used to return results based on conditions.

They help us implement conditional logic inside SQL queries.

### Important examples

| Function | Purpose |
|---|---|
| `IF()` | Returns one value when a condition is true and another when false |
| `IFNULL()` | Returns an alternative value when the first value is NULL |
| `NULLIF()` | Returns NULL when two expressions are equal |
| `CASE` | Returns a result based on matching conditions |

### Example

```sql
SELECT IF(10 > 5, 'YES', 'NO') AS result;
```

**Output:**

| result |
|---|
| YES |

**Note:** `CASE` is a SQL expression, not a function in the strict sense. We will study it alongside control-flow functionality because it performs conditional result selection.

---

## 9. NULL-Handling Functions

**NULL-Handling Functions** help us work with NULL values and provide alternative results when values are missing.

### Important examples

| Function | Purpose |
|---|---|
| `IFNULL()` | Returns an alternative value when the first argument is NULL |
| `COALESCE()` | Returns the first non-NULL argument |
| `NULLIF()` | Returns NULL when two expressions are equal |
| `ISNULL()` | Tests whether an expression is NULL |

### Example

```sql
SELECT IFNULL(NULL, 100) AS result;
```

**Output:**

| result |
|---:|
| 100 |

**Important:** Some functions, such as `IFNULL()` and `NULLIF()`, can be discussed under both control-flow and NULL-handling concepts. We will explain them fully without duplicating their entire documentation.

---

## 10. Comparison Functions

**Comparison Functions** are used to compare values and return comparison results.

### Important examples

| Function | Purpose |
|---|---|
| `GREATEST()` | Returns the greatest value among the arguments |
| `LEAST()` | Returns the smallest value among the arguments |
| `STRCMP()` | Compares two strings |
| `INTERVAL()` | Returns the index of the interval containing a value |

### Example

```sql
SELECT GREATEST(10, 25, 15) AS result;
```

**Output:**

| result |
|---:|
| 25 |

**Note:** SQL comparison operators such as `=`, `!=`, `>`, `<`, `>=` and `<=` are operators, not functions. They are documented in the Operators folder.

---

## 11. Aggregate Functions

**Aggregate Functions** process a set of values and return a summary result.

They are also commonly called **Multiple-Row Functions** or **Group Functions** in SQL training.

### Important examples

| Function | Purpose |
|---|---|
| `COUNT()` | Counts rows or non-NULL values |
| `SUM()` | Calculates the sum |
| `AVG()` | Calculates the average |
| `MAX()` | Returns the maximum value |
| `MIN()` | Returns the minimum value |
| `GROUP_CONCAT()` | Combines values from a group into a string |
| `BIT_AND()` | Performs bitwise AND aggregation |
| `BIT_OR()` | Performs bitwise OR aggregation |
| `BIT_XOR()` | Performs bitwise XOR aggregation |
| `JSON_ARRAYAGG()` | Aggregates values into a JSON array |
| `JSON_OBJECTAGG()` | Aggregates key-value pairs into a JSON object |
| `STD()` | Calculates population standard deviation |
| `STDDEV()` | Calculates population standard deviation |
| `STDDEV_POP()` | Calculates population standard deviation |
| `STDDEV_SAMP()` | Calculates sample standard deviation |
| `VAR_POP()` | Calculates population variance |
| `VAR_SAMP()` | Calculates sample variance |
| `VARIANCE()` | Calculates population variance |

### Example

```sql
SELECT SUM(salary) AS total_salary
FROM emp;
```

Calculates the total of non-NULL salary values in the EMP table.

### Aggregate functions with GROUP BY

```sql
SELECT dept_id, AVG(salary) AS average_salary
FROM emp
GROUP BY dept_id;
```

Calculates the average salary separately for each department.

**Important:** Aggregate functions are covered separately from scalar functions because they summarize multiple rows.

---

## 12. Window Functions

**Window Functions** perform calculations across a set of related rows while retaining the individual rows in the result.

Unlike ordinary aggregate queries that can return one row per group, window functions can return a calculated value for every row.

### Important examples

| Function | Purpose |
|---|---|
| `ROW_NUMBER()` | Assigns a unique sequential row number |
| `RANK()` | Assigns a rank with gaps for ties |
| `DENSE_RANK()` | Assigns a rank without gaps |
| `NTILE()` | Divides rows into a specified number of groups |
| `LAG()` | Accesses a value from a preceding row |
| `LEAD()` | Accesses a value from a following row |
| `FIRST_VALUE()` | Returns the first value in a window frame |
| `LAST_VALUE()` | Returns the last value in a window frame |
| `NTH_VALUE()` | Returns the Nth value in a window frame |
| `CUME_DIST()` | Calculates cumulative distribution |
| `PERCENT_RANK()` | Calculates relative rank |

Aggregate functions such as `SUM()`, `AVG()`, `COUNT()`, `MIN()` and `MAX()` can also be used as window functions with an `OVER()` clause.

### Example

```sql
SELECT
    f_name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM emp;
```

This query assigns a sequential row number according to descending salary.

**Important:** Window functions are not simply another name for aggregate functions. They are a separate feature with their own syntax and behavior.

---

## 13. Bit Functions

**Bit Functions** perform operations on binary or bit values.

### Important examples

| Function | Purpose |
|---|---|
| `BIT_COUNT()` | Counts the number of set bits |
| `BIN()` | Returns a binary representation |
| `OCT()` | Returns an octal representation |
| `HEX()` | Returns a hexadecimal representation |
| `CONV()` | Converts a number between number bases |

MySQL also supports bitwise operators. Those operators are different from functions and will be explained in the appropriate topic.

### Example

```sql
SELECT BIN(10) AS result;
```

**Output:**

| result |
|---|
| 1010 |

---

## 14. JSON Functions

**JSON Functions** are used to create, read, search, modify and process JSON documents.

### Important examples

| Function | Purpose |
|---|---|
| `JSON_OBJECT()` | Creates a JSON object |
| `JSON_ARRAY()` | Creates a JSON array |
| `JSON_EXTRACT()` | Extracts data from a JSON document |
| `JSON_VALUE()` | Extracts a scalar value |
| `JSON_CONTAINS()` | Checks whether a JSON document contains a value |
| `JSON_CONTAINS_PATH()` | Checks whether a path exists |
| `JSON_KEYS()` | Returns the keys of a JSON object |
| `JSON_LENGTH()` | Returns the number of elements |
| `JSON_TYPE()` | Returns the JSON value type |
| `JSON_VALID()` | Checks whether a string contains valid JSON |
| `JSON_SET()` | Inserts or updates values |
| `JSON_INSERT()` | Inserts values without replacing existing values |
| `JSON_REPLACE()` | Replaces existing values |
| `JSON_REMOVE()` | Removes values |
| `JSON_MERGE_PATCH()` | Merges JSON documents using merge-patch behavior |
| `JSON_ARRAY_APPEND()` | Appends values to a JSON array |
| `JSON_ARRAY_INSERT()` | Inserts values into a JSON array |
| `JSON_SEARCH()` | Searches for a string in a JSON document |
| `JSON_UNQUOTE()` | Removes quotes from a JSON string value |
| `JSON_PRETTY()` | Formats JSON for readable display |

### Example

```sql
SELECT JSON_OBJECT('name', 'John', 'age', 25) AS result;
```

**Output:**

```json
{"name": "John", "age": 25}
```

---

## 15. Full-Text Search Functions

MySQL provides functions that support full-text search operations on suitable text columns and indexes.

### Important examples

| Function | Purpose |
|---|---|
| `MATCH()` | Identifies text columns to search |
| `AGAINST()` | Specifies the search expression and search mode |

### Example syntax

```sql
SELECT column_name
FROM table_name
WHERE MATCH(column_name)
AGAINST ('search text');
```

**Important:** Full-text search requires an appropriate FULLTEXT index and supported storage-engine and column configurations.

---

## 16. Spatial Functions

**Spatial Functions** work with geometric and geographic data.

They are useful for applications involving:
- Locations.
- Points.
- Lines.
- Polygons.
- Distances.
- Spatial relationships.
- Geographic coordinates.

### Important examples

| Function | Purpose |
|---|---|
| `ST_GeomFromText()` | Creates a geometry from WKT text |
| `ST_AsText()` | Converts geometry into WKT text |
| `ST_PointFromText()` | Creates a point from WKT text |
| `ST_Distance()` | Calculates distance between geometries |
| `ST_Contains()` | Checks whether one geometry contains another |
| `ST_Within()` | Checks whether one geometry is within another |
| `ST_Intersects()` | Checks whether geometries intersect |
| `ST_Area()` | Calculates area |
| `ST_Length()` | Calculates length |
| `ST_IsValid()` | Checks geometry validity |

### Example

```sql
SELECT ST_AsText(ST_GeomFromText('POINT(10 20)')) AS result;
```

**Output:**

| result |
|---|
| POINT(10 20) |

---

## 17. Encryption and Compression Functions

MySQL provides functions for encryption, hashing and data compression.

### Important examples

| Function | Purpose |
|---|---|
| `MD5()` | Calculates an MD5 digest |
| `SHA1()` | Calculates a SHA-1 digest |
| `SHA2()` | Calculates a SHA-2 digest |
| `AES_ENCRYPT()` | Encrypts data using AES |
| `AES_DECRYPT()` | Decrypts AES-encrypted data |
| `COMPRESS()` | Compresses a string |
| `UNCOMPRESS()` | Decompresses compressed data |
| `UNCOMPRESSED_LENGTH()` | Returns the original uncompressed length |

**Important security note:**

- MD5 and SHA-1 are not suitable for secure password storage.
- Passwords should be stored using an appropriate password-hashing mechanism, not ordinary general-purpose hash functions.
- Encryption functions require careful key management.

---

## 18. Information Functions

**Information Functions** return information about the current MySQL connection, session, server or execution environment.

### Important examples

| Function | Purpose |
|---|---|
| `DATABASE()` | Returns the current database |
| `SCHEMA()` | Returns the current database |
| `USER()` | Returns the current MySQL user and host |
| `CURRENT_USER()` | Returns the authenticated account |
| `SESSION_USER()` | Returns the session user |
| `SYSTEM_USER()` | Returns the system user |
| `VERSION()` | Returns the MySQL server version |
| `CONNECTION_ID()` | Returns the connection identifier |
| `LAST_INSERT_ID()` | Returns the most recently generated AUTO_INCREMENT value for the connection |
| `ROW_COUNT()` | Returns the number of rows affected or returned by the preceding statement, according to statement type |

### Example

```sql
SELECT VERSION() AS mysql_version;
```

Returns the MySQL server version.

---

## 19. Other MySQL Functions

MySQL provides additional function families and specialized functions.

Some examples include:

| Category | Examples | Purpose |
|---|---|---|
| Locking functions | `GET_LOCK()`, `RELEASE_LOCK()`, `IS_FREE_LOCK()` | Work with named locks |
| Replication functions | `SOURCE_POS_WAIT()`, `WAIT_FOR_EXECUTED_GTID_SET()` | Support replication-related operations |
| GTID functions | `GTID_SUBSET()`, `GTID_SUBTRACT()` | Work with GTID sets |
| Performance Schema functions | `FORMAT_PICO_TIME()` | Support performance-related reporting |
| Miscellaneous functions | `UUID()`, `UUID_SHORT()`, `INET_ATON()`, `INET_NTOA()` | Provide various utility operations |

These are specialized functions. We will cover relevant functions and their use cases in the appropriate documentation.

---

## 20. Single-Row Functions and Multiple-Row Functions

In SQL training, functions are also commonly explained according to how they operate on rows.

This is a useful conceptual classification, but it is **not the complete list of MySQL function families**.

### 20.1 Single-Row Functions

A **Single-Row Function** produces a result for each row processed by the query.

These are commonly called **Scalar Functions**.

Examples:

- `UPPER()`
- `LOWER()`
- `ROUND()`
- `ABS()`
- `CURDATE()`
- `DATE()`
- `IFNULL()`
- `CAST()`

**Example:**

```sql
SELECT f_name, UPPER(f_name) AS upper_name
FROM emp;
```

The function is applied to the first name in each returned row.

### 20.2 Multiple-Row Functions

A **Multiple-Row Function** processes values from multiple rows and returns a summarized result.

These are commonly called **Aggregate Functions** or **Group Functions**.

Examples:

- `COUNT()`
- `SUM()`
- `AVG()`
- `MAX()`
- `MIN()`

**Example:**

```sql
SELECT AVG(salary) AS average_salary
FROM emp;
```

The function calculates the average salary across the matching employee rows.

### 20.3 Difference Between Single-Row and Multiple-Row Functions

| Single-Row Functions | Multiple-Row Functions |
|---|---|
| Also called scalar functions | Also called aggregate functions |
| Produce a result for each evaluated row | Summarize values across multiple rows |
| Commonly operate on individual values | Commonly operate on a set of values |
| Examples: `UPPER()`, `ROUND()` | Examples: `COUNT()`, `SUM()` |

**Important:** Date and time functions, string functions, numeric functions and conversion functions are functional families. Many of their members are scalar functions. Therefore, these categories are not mutually exclusive.

---

## 21. Difference Between Aggregate Functions and Window Functions

| Aggregate Functions | Window Functions |
|---|---|
| Summarize a set of values | Calculate results across a related set of rows |
| Can return one result for the whole result set | Can retain individual rows in the result |
| Commonly used with `GROUP BY` | Use the `OVER()` clause |
| Examples: `SUM()`, `AVG()`, `COUNT()` | Examples: `ROW_NUMBER()`, `RANK()`, `LAG()` |

### Aggregate example

```sql
SELECT dept_id, AVG(salary) AS average_salary
FROM emp
GROUP BY dept_id;
```

This returns one result row per department group.

### Window example

```sql
SELECT
    f_name,
    dept_id,
    salary,
    AVG(salary) OVER (PARTITION BY dept_id) AS department_average
FROM emp;
```

This retains the employee rows and displays the department average alongside each employee.

---

## 22. Where Can We Use Functions in SQL Queries?

Functions can be used in different parts of SQL queries, depending on the function and the purpose.

### 22.1 Functions in SELECT

```sql
SELECT UPPER(f_name) AS employee_name
FROM emp;
```

### 22.2 Functions in WHERE

```sql
SELECT f_name, salary
FROM emp
WHERE ROUND(salary, 0) > 30000;
```

### 22.3 Functions in ORDER BY

```sql
SELECT f_name, salary
FROM emp
ORDER BY ROUND(salary, 0) DESC;
```

### 22.4 Functions in GROUP BY

```sql
SELECT YEAR(hire_date) AS hire_year, COUNT(*) AS total_employees
FROM emp
GROUP BY YEAR(hire_date);
```

### 22.5 Functions in HAVING

```sql
SELECT dept_id, AVG(salary) AS average_salary
FROM emp
GROUP BY dept_id
HAVING AVG(salary) > 30000;
```

**Important:** Aggregate functions are generally used in `SELECT` and `HAVING`, not directly in `WHERE`. To filter rows based on an aggregate result, use `HAVING` or an appropriate subquery.

---

## 23. Nested Functions

A function can be used inside another function. This is called **function nesting** or a **nested function**.

### Example

```sql
SELECT UPPER(TRIM('  mysql  ')) AS result;
```

**Output:**

| result |
|---|
| MYSQL |

**Explanation:**

1. `TRIM('  mysql  ')` removes leading and trailing spaces.
2. The result of `TRIM()` is passed to `UPPER()`.
3. `UPPER()` converts the resulting text into uppercase.
4. The final result is `MYSQL`.

Functions can also be nested more than two levels when the argument types and function requirements are valid.

---

## 24. Important Points to Remember

1. A function is a predefined operation that returns a result.
2. MySQL provides many built-in function families.
3. String functions manipulate character data.
4. Numeric functions perform mathematical operations.
5. Date and time functions work with temporal values.
6. Conversion functions convert values between data types.
7. Control-flow functions perform conditional operations.
8. NULL-handling functions help process NULL values.
9. Comparison functions compare values.
10. Aggregate functions summarize values across rows.
11. Window functions perform calculations across related rows while retaining individual rows.
12. JSON functions work with JSON documents.
13. Full-text functions support text searching.
14. Spatial functions work with geometric data.
15. Encryption and compression functions provide specialized data operations.
16. Information functions return information about the server, session or connection.
17. Single-row and multiple-row are useful learning concepts, not the complete MySQL function classification.
18. Some functions belong to more than one conceptual category.
19. Functions can be used in different parts of SQL queries.
20. Functions can be nested inside other functions.
21. Function behavior may depend on data types, SQL modes, collations, session settings and MySQL version.

---

## 25. Interview Questions and Answers

### Q1. What is a function in MySQL?

**Answer:**

A function is a predefined operation that performs a specific task and returns a result.

### Q2. Does MySQL have only two categories of functions?

**Answer:**

No. MySQL provides many function families, such as string, numeric, date and time, conversion, aggregate, window, JSON, spatial and other functions.

Single-row and multiple-row are also commonly used concepts for explaining how functions operate on rows, but they are not the complete classification of MySQL functions.

### Q3. What are scalar functions?

**Answer:**

Scalar functions operate on individual values and generally return a result for each evaluated row.

Examples: `UPPER()`, `LOWER()` and `ROUND()`.

### Q4. What are aggregate functions?

**Answer:**

Aggregate functions process a set of values and return a summarized result.

Examples: `COUNT()`, `SUM()`, `AVG()`, `MAX()` and `MIN()`.

### Q5. What are date and time functions?

**Answer:**

Date and time functions are used to retrieve, extract, calculate, format and manipulate date and time values.

Examples: `CURDATE()`, `NOW()`, `YEAR()`, `MONTH()`, `DATEDIFF()` and `DATE_ADD()`.

### Q6. What is the difference between aggregate and window functions?

**Answer:**

Aggregate functions summarize values and can reduce multiple rows into a group result. Window functions calculate values across related rows while retaining the individual rows in the result.

### Q7. What are nested functions?

**Answer:**

Nested functions are functions used inside other functions.

Example:

```sql
SELECT UPPER(TRIM('  mysql  '));
```

### Q8. Can functions be used in the WHERE clause?

**Answer:**

Yes. Scalar functions can be used in the `WHERE` clause to evaluate conditions.

Example:

```sql
SELECT f_name
FROM emp
WHERE UPPER(f_name) = 'JOHN';
```

### Q9. Can aggregate functions be used directly in WHERE?

**Answer:**

Generally, aggregate functions cannot be used directly in the `WHERE` clause because `WHERE` filters individual rows before grouping. Use `HAVING` to filter groups based on aggregate results.

### Q10. What is the purpose of JSON functions?

**Answer:**

JSON functions are used to create, extract, search, modify and process JSON data.

### Q11. What is the purpose of conversion functions?

**Answer:**

Conversion functions convert values from one data type into another data type.

Examples: `CAST()` and `CONVERT()`.

### Q12. What is the purpose of information functions?

**Answer:**

Information functions return details about the current database, connection, user, session or MySQL server.

Examples: `DATABASE()`, `USER()`, `VERSION()` and `CONNECTION_ID()`.

---

## 26. Function Documentation Roadmap

The following files will cover the MySQL function topics in detail.

| File | Topic |
|---|---|
| 09.1 | Functions Overview |
| 09.2 | Single-Row Functions |
| 09.3 | Multi-Row Functions |
| 09.4 | String Functions |
| 09.5 | Numeric Functions |
| 09.6 | Date and Time Functions |
| 09.7 | Conversion Functions |
| 09.8 | Control Flow Functions |
| 09.9 | NULL-Handling Functions |
| 09.10 | Comparison Functions |
| 09.11 | Bit Functions |
| 09.12 | JSON Functions |
| 09.13 | Window Functions |
| 09.14 | Full-Text Search Functions |
| 09.15 | Spatial Functions |
| 09.16 | Encryption and Compression Functions |
| 09.17 | Information Functions |
| 09.18 | Other MySQL Functions |

**Important:** This roadmap separates function families for easier learning. Some functions overlap conceptually, and the detailed files will explain those relationships. We will also check the applicable MySQL version and document function-specific requirements and limitations.

### Final Reminder

```text
MYSQL FUNCTIONS

1. String Functions
2. Numeric Functions
3. Date and Time Functions
4. Conversion Functions
5. Control Flow Functions
6. NULL-Handling Functions
7. Comparison Functions
8. Aggregate Functions
9. Window Functions
10. Bit Functions
11. JSON Functions
12. Full-Text Search Functions
13. Spatial Functions
14. Encryption and Compression Functions
15. Information Functions
16. Other MySQL Functions

Single-Row / Scalar Functions
Multiple-Row / Aggregate Functions

These describe how functions operate on rows;
they do not replace the individual MySQL function families.
```
