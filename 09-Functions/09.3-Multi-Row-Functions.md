# Multi-Row Functions in MySQL

## 1. Introduction

A **Multi-Row Function** is a function that processes multiple rows of data and returns a single result for the rows being processed.

In MySQL, these functions are commonly known as **Aggregate Functions**.

Aggregate functions perform calculations on a collection of values, such as finding the total, average, minimum, maximum, or number of records.

### Definition

A Multi-Row Function (Aggregate Function) is a function that processes a set of rows or values and returns a single result for the entire set or for each group of rows.

## 2. General Syntax

```sql
SELECT aggregate_function(column_name)
FROM table_name;
```

**Explanation:**

- `SELECT` – retrieves the calculated result.
- `aggregate_function()` – specifies the aggregate function.
- `column_name` – specifies the column whose values are processed.
- `FROM` – specifies the source table.
- `table_name` – specifies the table name.

An aggregate function can also be used with `GROUP BY` to calculate a separate result for each group.

## 3. How Multi-Row Functions Work

Consider the following employee salary records:

| emp_id | emp_name | salary |
|---:|---|---:|
| 1 | Rahul | 30000 |
| 2 | Priya | 40000 |
| 3 | Arjun | 50000 |
| 4 | Sneha | 60000 |
| 5 | Kiran | 70000 |

Suppose we want to calculate the total salary of all five employees.

The `SUM()` function processes all five salary values and returns one result.

\[
30000+40000+50000+60000+70000=250000
\]

Therefore, the total salary is `250000`.

Unlike a scalar function, which produces an individual result for each row, an aggregate function produces one result for the entire set of rows being processed.

## 4. Practical Example

### Step 1: Create a table

```sql
CREATE TABLE MultiRowDemo (
    emp_id INT,
    emp_name VARCHAR(30),
    department_id INT,
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2)
);
```

### Step 2: Insert records

```sql
INSERT INTO MultiRowDemo VALUES
(1, 'Rahul', 10, 30000, 3000),
(2, 'Priya', 10, 40000, 4000),
(3, 'Arjun', 10, 50000, NULL),
(4, 'Sneha', 20, 60000, 6000),
(5, 'Kiran', 20, 70000, 7000);
```

### Step 3: Retrieve all records

```sql
SELECT *
FROM MultiRowDemo;
```

**Expected Output:**

| emp_id | emp_name | department_id | salary | bonus |
|---:|---|---:|---:|---:|
| 1 | Rahul | 10 | 30000.00 | 3000.00 |
| 2 | Priya | 10 | 40000.00 | 4000.00 |
| 3 | Arjun | 10 | 50000.00 | NULL |
| 4 | Sneha | 20 | 60000.00 | 6000.00 |
| 5 | Kiran | 20 | 70000.00 | 7000.00 |

We will use this table for the following examples.

## 5. Types of Aggregate Functions in MySQL

MySQL provides several aggregate functions for performing calculations on multiple rows.

| No. | Function | Purpose |
|---:|---|---|
| 1 | `COUNT()` | Counts rows or non-NULL values. |
| 2 | `SUM()` | Calculates the sum of values. |
| 3 | `AVG()` | Calculates the average of values. |
| 4 | `MIN()` | Returns the minimum value. |
| 5 | `MAX()` | Returns the maximum value. |
| 6 | `GROUP_CONCAT()` | Combines values from multiple rows into a string. |
| 7 | `BIT_AND()` | Performs a bitwise AND operation across values. |
| 8 | `BIT_OR()` | Performs a bitwise OR operation across values. |
| 9 | `BIT_XOR()` | Performs a bitwise XOR operation across values. |
| 10 | `STD()` | Calculates the population standard deviation. |
| 11 | `STDDEV()` | Calculates the population standard deviation. |
| 12 | `STDDEV_POP()` | Calculates the population standard deviation. |
| 13 | `STDDEV_SAMP()` | Calculates the sample standard deviation. |
| 14 | `VAR_POP()` | Calculates the population variance. |
| 15 | `VAR_SAMP()` | Calculates the sample variance. |
| 16 | `VARIANCE()` | Calculates the population variance. |
| 17 | `JSON_ARRAYAGG()` | Aggregates values into a JSON array. |
| 18 | `JSON_OBJECTAGG()` | Aggregates key-value pairs into a JSON object. |

**Important:**

- `STD()` and `STDDEV()` are synonyms for `STDDEV_POP()`.
- `VARIANCE()` is a synonym for `VAR_POP()`.
- Some functions have version-specific behavior or availability. Check the MySQL version before using them.
- The detailed syntax and practical examples of individual functions will be covered in their respective function-family topics where applicable.

## 6. Important Aggregate Functions with Examples

### 6.1 COUNT()

**Definition:**

`COUNT()` is used to count the number of rows or the number of non-NULL values in a specified column.

It supports different forms.

#### A. COUNT(*)

Counts all rows returned by the query, including rows containing `NULL` values.

**Requirement:** Find the total number of employees.

```sql
SELECT COUNT(*) AS total_employees
FROM MultiRowDemo;
```

**Expected Output:**

| total_employees |
|---:|
| 5 |

**Explanation:**

- `COUNT(*)` counts all five records.
- It does not ignore a row merely because one of its columns contains `NULL`.

#### B. COUNT(column_name)

Counts only the non-NULL values in the specified column.

**Requirement:** Count the number of employees who have a bonus value.

```sql
SELECT COUNT(bonus) AS employees_with_bonus
FROM MultiRowDemo;
```

**Expected Output:**

| employees_with_bonus |
|---:|
| 4 |

**Explanation:**

- The `bonus` column contains five rows.
- Four rows have actual bonus values.
- One row contains `NULL`.
- Therefore, `COUNT(bonus)` returns `4`.

#### C. COUNT(DISTINCT column_name)

Counts the number of unique, non-NULL values in a column.

**Requirement:** Find the number of different departments.

```sql
SELECT COUNT(DISTINCT department_id) AS total_departments
FROM MultiRowDemo;
```

**Expected Output:**

| total_departments |
|---:|
| 2 |

**Explanation:**

The department IDs are `10` and `20`. There are two unique department IDs.

### 6.2 SUM()

**Definition:**

`SUM()` calculates the total of numeric values in a specified column.

**Requirement:** Find the total salary of all employees.

```sql
SELECT SUM(salary) AS total_salary
FROM MultiRowDemo;
```

**Expected Output:**

| total_salary |
|---:|
| 250000.00 |

**Explanation:**

\[
30000+40000+50000+60000+70000=250000
\]

`SUM()` ignores `NULL` values in its input column.

### 6.3 AVG()

**Definition:**

`AVG()` calculates the average of numeric values in a specified column.

**Requirement:** Find the average salary of all employees.

```sql
SELECT AVG(salary) AS average_salary
FROM MultiRowDemo;
```

**Expected Output:**

| average_salary |
|---:|
| 50000.000000 |

**Explanation:**

\[
AVG=\frac{30000+40000+50000+60000+70000}{5}
\]

\[
AVG=50000
\]

`AVG()` ignores `NULL` values when calculating the average.

### 6.4 MIN()

**Definition:**

`MIN()` returns the minimum value from the specified set of values.

**Requirement:** Find the lowest employee salary.

```sql
SELECT MIN(salary) AS minimum_salary
FROM MultiRowDemo;
```

**Expected Output:**

| minimum_salary |
|---:|
| 30000.00 |

### 6.5 MAX()

**Definition:**

`MAX()` returns the maximum value from the specified set of values.

**Requirement:** Find the highest employee salary.

```sql
SELECT MAX(salary) AS maximum_salary
FROM MultiRowDemo;
```

**Expected Output:**

| maximum_salary |
|---:|
| 70000.00 |

**Important:** `MIN()` and `MAX()` can also operate on non-numeric values, such as strings and dates. The comparison follows the applicable data type and collation rules.

### 6.6 GROUP_CONCAT()

**Definition:**

`GROUP_CONCAT()` combines values from multiple rows into a single string.

**Requirement:** Display all employee names in one comma-separated string.

```sql
SELECT GROUP_CONCAT(emp_name) AS employee_names
FROM MultiRowDemo;
```

**Expected Output:**

| employee_names |
|---|
| Rahul,Priya,Arjun,Sneha,Kiran |

**Explanation:**

- `GROUP_CONCAT(emp_name)` collects employee names.
- It combines them into one string.
- The default separator is a comma.

We can also specify a separator and ordering:

```sql
SELECT
    GROUP_CONCAT(emp_name ORDER BY emp_name ASC SEPARATOR ' | ') AS employee_names
FROM MultiRowDemo;
```

**Expected Output:**

| employee_names |
|---|
| Arjun \| Kiran \| Priya \| Rahul \| Sneha |

**Important:** The maximum length of the result is controlled by `group_concat_max_len`. The result can be truncated if it exceeds the configured limit.

### 6.7 BIT_AND()

**Definition:**

`BIT_AND()` performs a bitwise AND operation across the values in a group.

It is an aggregate function, not an ordinary scalar bit function.

**Example:**

```sql
SELECT BIT_AND(value) AS bitwise_and_result
FROM (
    SELECT 6 AS value
    UNION ALL
    SELECT 3
) AS sample_values;
```

**Expected Output:**

| bitwise_and_result |
|---:|
| 2 |

**Explanation:**

Binary representation:

- 6 = `110`
- 3 = `011`

Bitwise AND:

```text
  110
  011
  ---
  010
```

The decimal value of `010` is `2`.

### 6.8 BIT_OR()

**Definition:**

`BIT_OR()` performs a bitwise OR operation across the values in a group.

**Example:**

```sql
SELECT BIT_OR(value) AS bitwise_or_result
FROM (
    SELECT 6 AS value
    UNION ALL
    SELECT 3
) AS sample_values;
```

**Expected Output:**

| bitwise_or_result |
|---:|
| 7 |

**Explanation:**

```text
  110
  011
  ---
  111
```

The decimal value of `111` is `7`.

### 6.9 BIT_XOR()

**Definition:**

`BIT_XOR()` performs a bitwise XOR operation across the values in a group.

**Example:**

```sql
SELECT BIT_XOR(value) AS bitwise_xor_result
FROM (
    SELECT 6 AS value
    UNION ALL
    SELECT 3
) AS sample_values;
```

**Expected Output:**

| bitwise_xor_result |
|---:|
| 5 |

**Explanation:**

```text
  110
  011
  ---
  101
```

The decimal value of `101` is `5`.

### 6.10 Standard Deviation Functions

Standard deviation measures how spread out values are around their average.

MySQL provides:

- `STDDEV_POP()` – population standard deviation.
- `STDDEV_SAMP()` – sample standard deviation.
- `STD()` and `STDDEV()` – synonyms for population standard deviation.

**Example:**

```sql
SELECT STDDEV_POP(salary) AS population_stddev
FROM MultiRowDemo;
```

This returns the population standard deviation of the employee salaries.

### 6.11 Variance Functions

Variance measures how far values are spread out from their average, using squared differences.

MySQL provides:

- `VAR_POP()` – population variance.
- `VAR_SAMP()` – sample variance.
- `VARIANCE()` – synonym for population variance.

**Example:**

```sql
SELECT VAR_POP(salary) AS population_variance
FROM MultiRowDemo;
```

This returns the population variance of the employee salaries.

### 6.12 JSON_ARRAYAGG()

**Definition:**

`JSON_ARRAYAGG()` collects values from multiple rows and returns them as a JSON array.

**Example:**

```sql
SELECT JSON_ARRAYAGG(emp_name) AS employee_names
FROM MultiRowDemo;
```

**Possible Output:**

```json
["Rahul", "Priya", "Arjun", "Sneha", "Kiran"]
```

The order of elements is not guaranteed unless the applicable MySQL version and query syntax provide an ordering mechanism.

### 6.13 JSON_OBJECTAGG()

**Definition:**

`JSON_OBJECTAGG()` collects key-value pairs from multiple rows and returns a JSON object.

**Example:**

```sql
SELECT JSON_OBJECTAGG(emp_id, emp_name) AS employee_details
FROM MultiRowDemo;
```

**Possible Output:**

```json
{
  "1": "Rahul",
  "2": "Priya",
  "3": "Arjun",
  "4": "Sneha",
  "5": "Kiran"
}
```

**Important:** The output is a JSON object. JSON object key order is not guaranteed. If duplicate keys occur, the resulting value for a key follows MySQL's duplicate-key handling behavior.

## 7. Important Rules for Aggregate Functions

### Rule 1: Aggregate Functions Ignore NULL Values

Most aggregate functions ignore `NULL` values when processing a column.

For example:

```sql
SELECT COUNT(bonus) AS bonus_count,
       SUM(bonus) AS total_bonus,
       AVG(bonus) AS average_bonus
FROM MultiRowDemo;
```

**Expected Output:**

| bonus_count | total_bonus | average_bonus |
|---:|---:|---:|
| 4 | 20000.00 | 5000.000000 |

The `NULL` bonus is not counted or included in the sum and average.

**Exception:** `COUNT(*)` counts rows regardless of NULL values in their columns.

### Rule 2: Aggregate Functions Can Be Used Without GROUP BY

When an aggregate function is used without `GROUP BY`, it calculates a result for the entire set of rows selected by the query.

```sql
SELECT SUM(salary) AS total_salary
FROM MultiRowDemo;
```

**Output:**

| total_salary |
|---:|
| 250000.00 |

### Rule 3: Aggregate Functions Can Be Used with GROUP BY

`GROUP BY` divides rows into groups based on one or more columns.

An aggregate function can then calculate a separate result for each group.

**Requirement:** Find the total salary department-wise.

```sql
SELECT
    department_id,
    SUM(salary) AS total_salary
FROM MultiRowDemo
GROUP BY department_id
ORDER BY department_id;
```

**Expected Output:**

| department_id | total_salary |
|---:|---:|
| 10 | 120000.00 |
| 20 | 130000.00 |

**Explanation:**

- Department `10` contains Rahul, Priya, and Arjun.
- Their total salary is `30000 + 40000 + 50000 = 120000`.
- Department `20` contains Sneha and Kiran.
- Their total salary is `60000 + 70000 = 130000`.

### Rule 4: Aggregate Functions Can Be Used with HAVING

`HAVING` filters groups based on a condition, often involving aggregate results.

**Requirement:** Display departments whose total salary is greater than 120000.

```sql
SELECT
    department_id,
    SUM(salary) AS total_salary
FROM MultiRowDemo
GROUP BY department_id
HAVING SUM(salary) > 120000;
```

**Expected Output:**

| department_id | total_salary |
|---:|---:|
| 20 | 130000.00 |

Department `10` is excluded because its total salary is exactly `120000`, not greater than `120000`.

### Rule 5: Aggregate Functions and WHERE

`WHERE` filters individual rows before grouping and aggregation.

**Requirement:** Calculate the total salary of employees whose salary is at least 40000.

```sql
SELECT SUM(salary) AS total_salary
FROM MultiRowDemo
WHERE salary >= 40000;
```

**Expected Output:**

| total_salary |
|---:|
| 220000.00 |

The salaries included are `40000`, `50000`, `60000`, and `70000`.

### Rule 6: DISTINCT Can Be Used with Aggregate Functions

`DISTINCT` removes duplicate values before the aggregate calculation.

**Example:**

```sql
SELECT COUNT(DISTINCT department_id) AS unique_departments
FROM MultiRowDemo;
```

**Output:**

| unique_departments |
|---:|
| 2 |

### Rule 7: Aggregate Functions and Empty Results

When no rows match a query:

- `COUNT()` returns `0`.
- Most other aggregate functions return `NULL`.
- `GROUP_CONCAT()` returns `NULL` when there are no non-NULL values to concatenate.

**Example:**

```sql
SELECT
    COUNT(*) AS total_rows,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM MultiRowDemo
WHERE department_id = 99;
```

**Expected Output:**

| total_rows | total_salary | average_salary | minimum_salary | maximum_salary |
|---:|---|---|---|---|
| 0 | NULL | NULL | NULL | NULL |

## 8. Can We Use Aggregate Functions Without a Table?

Yes. MySQL allows aggregate functions to be used with values supplied through a derived table.

**Example:**

```sql
SELECT SUM(value) AS total
FROM (
    SELECT 10 AS value
    UNION ALL
    SELECT 20
    UNION ALL
    SELECT 30
) AS sample_values;
```

**Expected Output:**

| total |
|---:|
| 60 |

Here, the derived table supplies three rows, and `SUM()` calculates their total.

## 9. Difference Between Single-Row and Multi-Row Functions

| Single-Row Functions | Multi-Row Functions |
|---|---|
| Also known as Scalar Functions. | Also known as Aggregate Functions. |
| Process individual input values or rows. | Process multiple rows or values. |
| Return one result per function call or processed row. | Return one result for the entire group being processed. |
| Commonly used for individual value manipulation. | Commonly used for calculations across records. |
| Examples: `UPPER()`, `LOWER()`, `ROUND()`. | Examples: `SUM()`, `AVG()`, `COUNT()`. |
| Can be used in a query that returns many rows. | Can return one result for the entire set or one result per group. |

## 10. Aggregate Functions vs Window Functions

An aggregate function normally reduces a set of rows into one result per group.

However, MySQL also supports aggregate functions as window functions by using the `OVER()` clause.

### Example A: Ordinary Aggregate Function

```sql
SELECT SUM(salary) AS total_salary
FROM MultiRowDemo;
```

**Output:**

| total_salary |
|---:|
| 250000.00 |

One result is returned for the entire selected set.

### Example B: Aggregate Function Used as a Window Function

```sql
SELECT
    emp_id,
    emp_name,
    salary,
    SUM(salary) OVER() AS total_salary
FROM MultiRowDemo;
```

**Expected Output:**

| emp_id | emp_name | salary | total_salary |
|---:|---|---:|---:|
| 1 | Rahul | 30000.00 | 250000.00 |
| 2 | Priya | 40000.00 | 250000.00 |
| 3 | Arjun | 50000.00 | 250000.00 |
| 4 | Sneha | 60000.00 | 250000.00 |
| 5 | Kiran | 70000.00 | 250000.00 |

**Explanation:**

- `SUM(salary)` calculates the total salary.
- `OVER()` makes it a window calculation.
- The total is displayed alongside every employee record.
- Individual employee rows are retained.

**Important:** Window functions will be explained separately in the Window Functions topic.

## 11. Important Notes

1. Multi-Row Functions are commonly called Aggregate Functions.
2. They process multiple values or rows and return a result for the set or group.
3. `COUNT(*)` counts all rows, including rows containing `NULL`.
4. `COUNT(column_name)` counts only non-NULL values.
5. `COUNT(DISTINCT column_name)` counts unique, non-NULL values.
6. Most aggregate functions ignore `NULL` values.
7. `SUM()` calculates the total of numeric values.
8. `AVG()` calculates the average of non-NULL numeric values.
9. `MIN()` returns the minimum value.
10. `MAX()` returns the maximum value.
11. `GROUP_CONCAT()` combines multiple values into a string.
12. `GROUP BY` produces separate aggregate results for each group.
13. `WHERE` filters individual rows before aggregation.
14. `HAVING` filters groups after aggregation.
15. Aggregate functions can be used as window functions with `OVER()`.
16. Aggregate functions and scalar functions are different concepts, even though both can appear in the same SQL statement.
17. MySQL's `ONLY_FULL_GROUP_BY` SQL mode affects which non-aggregated columns can appear in grouped queries. When this mode is enabled, selected non-aggregated columns generally need to be grouped or functionally dependent on the grouping columns.
18. Aggregate results should not be assumed to have a particular row order unless an appropriate `ORDER BY` is specified.

## 12. Summary

- Multi-Row Functions are also known as Aggregate Functions.
- They process multiple rows or values.
- They return one result for the entire set or for each group.
- Important aggregate functions include `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()`.
- MySQL also provides statistical, bitwise, string aggregation, and JSON aggregation functions.
- Aggregate functions generally ignore `NULL` values, with `COUNT(*)` being an important exception.
- Aggregate functions can be used with `WHERE`, `GROUP BY`, and `HAVING`, subject to their SQL roles.
- Aggregate functions can also be used as window functions with `OVER()`.
