# Single-Row Functions in MySQL

## 1. Introduction

A **Single-Row Function** is a function that processes one row or one input value at a time and returns one result for that row or input.

In MySQL, these functions are commonly called **Scalar Functions**.

A scalar function can process a value from a table column or a value supplied directly in a SQL statement.

If a query processes 10 rows using a scalar function, the function can return 10 corresponding results — one for each row.

### Definition

A Single-Row Function (Scalar Function) is a function that accepts one or more input arguments, performs an operation, and returns a single result for each row or function call.

## 2. General Syntax

```sql
SELECT function_name(argument1, argument2, ...)
FROM table_name;
```

**Explanation:**

- `SELECT` – retrieves the result.
- `function_name` – specifies the function to execute.
- `argument1, argument2, ...` – values or column names supplied to the function.
- `FROM table_name` – specifies the table from which data is retrieved.

The `FROM` clause is not compulsory when we pass values directly to a function.

## 3. How Single-Row Functions Work

Consider an employee table containing five records.

If we apply `UPPER()` to the employee names, MySQL processes each employee name separately and returns its uppercase value.

For example:

| Employee Name | UPPER(Employee Name) |
|---|---|
| Rahul | RAHUL |
| Priya | PRIYA |
| Arjun | ARJUN |
| Sneha | SNEHA |
| Kiran | KIRAN |

Here:

- The function receives one employee name at a time.
- It converts that name into uppercase.
- It returns one result for that employee.
- The same operation is performed for every row.

Therefore, `UPPER()` is a Single-Row Function.

## 4. Practical Example

### Requirement

Create a table containing employee names and convert every employee name into uppercase using a Single-Row Function.

### Step 1: Create a table

```sql
CREATE TABLE SingleRowDemo (
    emp_id INT,
    emp_name VARCHAR(30)
);
```

### Step 2: Insert records

```sql
INSERT INTO SingleRowDemo VALUES
(1, 'Rahul'),
(2, 'Priya'),
(3, 'Arjun'),
(4, 'Sneha'),
(5, 'Kiran');
```

### Step 3: Retrieve the original employee names

```sql
SELECT emp_id, emp_name
FROM SingleRowDemo;
```

**Expected Output:**

| emp_id | emp_name |
|---:|---|
| 1 | Rahul |
| 2 | Priya |
| 3 | Arjun |
| 4 | Sneha |
| 5 | Kiran |

### Step 4: Apply the UPPER() function

```sql
SELECT emp_id, emp_name, UPPER(emp_name) AS uppercase_name
FROM SingleRowDemo;
```

**Expected Output:**

| emp_id | emp_name | uppercase_name |
|---:|---|---|
| 1 | Rahul | RAHUL |
| 2 | Priya | PRIYA |
| 3 | Arjun | ARJUN |
| 4 | Sneha | SNEHA |
| 5 | Kiran | KIRAN |

### Line-by-Line Explanation

**Line 1:**

```sql
SELECT emp_id, emp_name, UPPER(emp_name) AS uppercase_name
```

- `SELECT` retrieves the required columns and calculated result.
- `emp_id` retrieves the employee ID.
- `emp_name` retrieves the original employee name.
- `UPPER(emp_name)` converts the employee name into uppercase.
- `AS uppercase_name` assigns an alias to the calculated result column.

**Line 2:**

```sql
FROM SingleRowDemo;
```

- `FROM` specifies the source table.
- `SingleRowDemo` is the table from which employee records are retrieved.
- The semicolon terminates the SQL statement.

**Important Observation:**

The original `emp_name` values remain unchanged in the table. The `UPPER()` function only returns converted values in the query result.

## 5. Important Characteristics of Single-Row Functions

1. They process one input value or one row at a time.
2. They return one result for each function call.
3. They can accept one or more arguments, depending on the function.
4. They can operate on table columns, expressions, constants, and variables.
5. They can be used in `SELECT`, `WHERE`, `ORDER BY`, and other permitted SQL expressions.
6. They can be nested inside other functions.
7. They generally do not change the original table data when used in a `SELECT` statement.
8. Their return values may be strings, numbers, dates, times, JSON values, or other data types, depending on the function.
9. Their behavior with `NULL` depends on the particular function.
10. They can be used together with aggregate functions where the SQL expression and grouping rules permit it.

## 6. Categories of Single-Row Functions in MySQL

MySQL provides many scalar function families. Single-row functions are not restricted to only two categories.

The following are important families of functions that commonly operate on individual values.

| No. | Function Family | Purpose | Examples |
|---:|---|---|---|
| 1 | String Functions | Perform operations on character strings. | `UPPER()`, `LOWER()`, `CONCAT()` |
| 2 | Numeric and Mathematical Functions | Perform mathematical calculations. | `ABS()`, `ROUND()`, `CEIL()` |
| 3 | Date and Time Functions | Retrieve, calculate, and manipulate date/time values. | `NOW()`, `CURDATE()`, `DATE_ADD()` |
| 4 | Conversion Functions | Convert values from one data type to another. | `CAST()`, `CONVERT()` |
| 5 | Control-Flow Functions | Return results based on conditions. | `IF()`, `IFNULL()` |
| 6 | NULL-Handling Functions | Handle or substitute `NULL` values. | `COALESCE()`, `IFNULL()` |
| 7 | Comparison Functions | Compare two or more expressions. | `GREATEST()`, `LEAST()` |
| 8 | Bit Functions | Perform operations on bit values. | `BIT_COUNT()`, `BIT_AND()`* |
| 9 | JSON Functions | Create, extract, modify, and inspect JSON values. | `JSON_EXTRACT()`, `JSON_OBJECT()` |
| 10 | Information Functions | Return information about the MySQL session, connection, or environment. | `DATABASE()`, `VERSION()` |
| 11 | Encryption and Compression Functions | Perform supported encryption, hashing, and compression operations. | `SHA2()`, `MD5()`, `COMPRESS()` |
| 12 | Other Scalar Functions | Provide additional operations and specialized functionality. | `UUID()`, `INET_ATON()` |

*Important:* Some function families contain functions that do not follow the single-row model. For example, `BIT_AND()` is an aggregate function, whereas `BIT_COUNT()` operates on an individual value.

This table is an overview of commonly encountered families, not a claim that every function in each family is a Single-Row Function.

The dedicated topic files will identify the correct behavior of individual functions.

## 7. Difference Between Single-Row and Multi-Row Functions

| Single-Row Function | Multi-Row Function |
|---|---|
| Processes individual input values or rows. | Processes a collection or group of rows. |
| Returns one result for each function call or processed row. | Returns one result for the group being processed. |
| Commonly called a scalar function. | Commonly called an aggregate function. |
| Can operate on individual column values. | Commonly operates on a set of column values. |
| Examples: `UPPER()`, `LOWER()`, `ROUND()`. | Examples: `SUM()`, `AVG()`, `COUNT()`. |

### Example of a Single-Row Function

```sql
SELECT UPPER(emp_name)
FROM SingleRowDemo;
```

**Expected Output:**

| UPPER(emp_name) |
|---|
| RAHUL |
| PRIYA |
| ARJUN |
| SNEHA |
| KIRAN |

Five input rows produce five corresponding results.

### Example of a Multi-Row Function

```sql
SELECT COUNT(*) AS total_employees
FROM SingleRowDemo;
```

**Expected Output:**

| total_employees |
|---:|
| 5 |

Here, `COUNT()` processes the matching set of rows and returns one aggregate result.

## 8. Important Concept: Aggregate Functions and Window Functions

Do not confuse scalar functions, aggregate functions, and window functions.

### A. Scalar Function

A scalar function returns a result for each individual input or row.

```sql
SELECT emp_name, UPPER(emp_name) AS uppercase_name
FROM SingleRowDemo;
```

**Expected Output:**

| emp_name | uppercase_name |
|---|---|
| Rahul | RAHUL |
| Priya | PRIYA |
| Arjun | ARJUN |
| Sneha | SNEHA |
| Kiran | KIRAN |

### B. Aggregate Function

An aggregate function calculates a result from a set of rows.

```sql
SELECT COUNT(*) AS total_employees
FROM SingleRowDemo;
```

**Expected Output:**

| total_employees |
|---:|
| 5 |

### C. Window Function

A window function calculates a result across a related set of rows while retaining individual rows in the result.

```sql
SELECT
    emp_id,
    emp_name,
    COUNT(*) OVER() AS total_employees
FROM SingleRowDemo;
```

**Expected Output:**

| emp_id | emp_name | total_employees |
|---:|---|---:|
| 1 | Rahul | 5 |
| 2 | Priya | 5 |
| 3 | Arjun | 5 |
| 4 | Sneha | 5 |
| 5 | Kiran | 5 |

Here, `COUNT(*) OVER()` calculates the count across the window and displays that count alongside every employee row.

**Important:** Aggregate functions can also be used as window functions when written with an `OVER()` clause. Window functions are a separate topic and will be explained in detail in the Window Functions file.

## 9. Can We Use Single-Row Functions Without a Table?

Yes. MySQL allows us to call functions directly using `SELECT`, without specifying a table.

### Example 1: UPPER()

```sql
SELECT UPPER('mysql');
```

**Output:**

| UPPER('mysql') |
|---|
| MYSQL |

### Example 2: LOWER()

```sql
SELECT LOWER('MYSQL');
```

**Output:**

| LOWER('MYSQL') |
|---|
| mysql |

### Example 3: ABS()

```sql
SELECT ABS(-25);
```

**Output:**

| ABS(-25) |
|---:|
| 25 |

### Example 4: ROUND()

```sql
SELECT ROUND(25.678, 2);
```

**Output:**

| ROUND(25.678, 2) |
|---:|
| 25.68 |

**Important:** Unlike Oracle SQL, MySQL does not require the `DUAL` table for these simple function calls.

## 10. Can We Use Multiple Single-Row Functions in One Query?

Yes. We can use multiple functions in the same SQL statement.

### Requirement

Convert an employee name into uppercase and find the length of that name.

```sql
SELECT
    emp_name,
    UPPER(emp_name) AS uppercase_name,
    CHAR_LENGTH(emp_name) AS name_length
FROM SingleRowDemo;
```

**Expected Output:**

| emp_name | uppercase_name | name_length |
|---|---|---:|
| Rahul | RAHUL | 5 |
| Priya | PRIYA | 5 |
| Arjun | ARJUN | 5 |
| Sneha | SNEHA | 5 |
| Kiran | KIRAN | 5 |

**Explanation:**

- `emp_name` retrieves the original name.
- `UPPER(emp_name)` converts the name into uppercase.
- `CHAR_LENGTH(emp_name)` returns the number of characters in the name.
- `AS uppercase_name` and `AS name_length` provide readable column headings.

Both functions process each employee's name independently.

## 11. Can We Nest Single-Row Functions?

Yes. One function can be used as the argument of another function. This is called **Function Nesting**.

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
2. The result of `TRIM()` is `mysql`.
3. `UPPER()` converts that result into uppercase.
4. The final result is `MYSQL`.

The inner function executes to produce the value used by the outer function.

## 12. Important Notes

1. Single-Row Functions are also known as Scalar Functions.
2. A scalar function does not necessarily accept only one argument. For example, `ROUND(25.678, 2)` accepts two arguments.
3. A scalar function returns one value per function call, but that value can be returned separately for every row in a query.
4. A function that operates on individual rows is not automatically an aggregate function.
5. Aggregate functions such as `SUM()`, `AVG()`, `MIN()`, `MAX()`, and `COUNT()` are covered under Multi-Row Functions.
6. Aggregate functions can also be used as window functions with `OVER()`.
7. `CASE` is a conditional SQL expression, not a built-in function. It will be discussed with control-flow concepts without incorrectly classifying it as a function.
8. `BIT_AND()`, `BIT_OR()`, and `BIT_XOR()` are aggregate functions; do not classify them as ordinary scalar bit functions.
9. Function names and behavior should be checked against the MySQL version being used.
10. The detailed syntax, arguments, return types, examples, and outputs of each function family will be covered in their respective files.

## 13. Summary

- Single-Row Functions process individual input values or rows.
- They return one result for each function call or processed row.
- They are commonly known as Scalar Functions.
- MySQL supports many function families, including string, numeric, date/time, conversion, control-flow, JSON, and information functions.
- Not every function in a family is necessarily a scalar function.
- Multi-Row Functions calculate results from multiple rows.
- Window Functions calculate across related rows while retaining individual rows in the output.
- MySQL allows functions to be used without a table.
- Multiple functions can be used and nested in a single SQL statement.

**Next Topic:** Multi-Row Functions in MySQL.
