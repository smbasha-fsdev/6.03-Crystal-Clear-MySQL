# Window Functions in MySQL

## 1. Introduction

Window functions in MySQL perform calculations across a set of related rows without combining those rows into a single result row.

They calculate a value for each row based on a group of rows called a **window**.

Unlike aggregate functions used with `GROUP BY`, window functions preserve individual rows in the result.

### Understanding with an Example

Consider an employee table:

| emp_id | emp_name | department | salary |
|---:|---|---|---:|
| 101 | Rahul | IT | 50000 |
| 102 | Priya | HR | 40000 |
| 103 | Arjun | IT | 60000 |
| 104 | Sneha | HR | 45000 |
| 105 | Kiran | IT | 55000 |

Suppose we want to display every employee along with the average salary of their department.

Using `GROUP BY`:

```sql
SELECT
    department,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department;
```

**Output**

| department | average_salary |
|---|---:|
| HR | 42500 |
| IT | 55000 |

This returns one row per department.

Using a window function:

```sql
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS average_salary
FROM employees;
```

**Output**

| emp_id | emp_name | department | salary | average_salary |
|---:|---|---|---:|---:|
| 101 | Rahul | IT | 50000 | 55000 |
| 102 | Priya | HR | 40000 | 42500 |
| 103 | Arjun | IT | 60000 | 55000 |
| 104 | Sneha | HR | 45000 | 42500 |
| 105 | Kiran | IT | 55000 | 55000 |

**Explanation**

- `PARTITION BY department` divides employees into department-wise groups.
- `AVG(salary)` calculates the average salary within each department.
- `OVER()` specifies that the calculation is a window calculation.
- Every employee remains in the output.

## 2. What Is a Window?

A window is the set of rows used by a window function to calculate a value for the current row.

A window can contain:

- All rows in a result set.
- Rows belonging to the same partition.
- A specified range of rows around the current row.

Window functions can calculate rankings, running totals, averages, row numbers, and other values.

## 3. Syntax of Window Functions

```sql
function_name(expression)
OVER (
    PARTITION BY column_name
    ORDER BY column_name
    frame_clause
);
```

The clauses are explained below.

| Clause | Purpose |
|---|---|
| `OVER()` | Defines the window used by the function |
| `PARTITION BY` | Divides rows into separate groups |
| `ORDER BY` | Specifies the order of rows within the window |
| Frame clause | Defines the rows included in the calculation relative to the current row |

**Important:** `PARTITION BY`, `ORDER BY`, and the frame clause are optional depending on the window function and the required calculation.

## 4. OVER() Clause

### Definition

The `OVER()` clause identifies the window over which a window function operates.

A function becomes a window function when it is used with an `OVER()` clause.

### Example

```sql
SELECT
    emp_name,
    salary,
    SUM(salary) OVER () AS total_salary
FROM employees;
```

**Output**

| emp_name | salary | total_salary |
|---|---:|---:|
| Rahul | 50000 | 250000 |
| Priya | 40000 | 250000 |
| Arjun | 60000 | 250000 |
| Sneha | 45000 | 250000 |
| Kiran | 55000 | 250000 |

### Explanation

1. `SUM(salary)` calculates the total salary.
2. `OVER()` makes it a window calculation.
3. No partition is specified, so all rows belong to one window.
4. The total is displayed alongside every employee.

## 5. PARTITION BY Clause

### Definition

The `PARTITION BY` clause divides the result set into separate groups called partitions.

The window function performs its calculation independently within each partition.

### Syntax

```sql
function_name(expression)
OVER (
    PARTITION BY column_name
);
```

### Example

```sql
SELECT
    emp_name,
    department,
    salary,
    SUM(salary) OVER (
        PARTITION BY department
    ) AS department_total
FROM employees;
```

**Output**

| emp_name | department | salary | department_total |
|---|---|---:|---:|
| Rahul | IT | 50000 | 165000 |
| Priya | HR | 40000 | 85000 |
| Arjun | IT | 60000 | 165000 |
| Sneha | HR | 45000 | 85000 |
| Kiran | IT | 55000 | 165000 |

### Explanation

1. Employees are divided into IT and HR partitions.
2. The total salary is calculated separately in each department.
3. Each employee receives the total of their own department.
4. All employee rows are retained.

## 6. ORDER BY Clause Inside OVER()

### Definition

The `ORDER BY` clause inside `OVER()` specifies the order in which rows are processed by the window function.

It is commonly used for ranking functions, running totals, and navigation functions.

### Example

```sql
SELECT
    emp_name,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS row_num
FROM employees;
```

**Output**

| emp_name | salary | row_num |
|---|---:|---:|
| Arjun | 60000 | 1 |
| Kiran | 55000 | 2 |
| Rahul | 50000 | 3 |
| Sneha | 45000 | 4 |
| Priya | 40000 | 5 |

### Explanation

1. `ORDER BY salary DESC` sorts salaries from highest to lowest inside the window.
2. `ROW_NUMBER()` assigns a unique sequential number to each row.
3. The highest salary receives row number `1`.

**Important:** The `ORDER BY` inside `OVER()` controls the calculation order. It does not guarantee the final display order of the query. Use an outer `ORDER BY` when you need a particular output order.

## 7. Ranking Window Functions

Ranking functions assign positions to rows based on their values.

MySQL provides the following ranking functions:

1. `ROW_NUMBER()`
2. `RANK()`
3. `DENSE_RANK()`
4. `PERCENT_RANK()`
5. `CUME_DIST()`
6. `NTILE()`

Consider this salary data:

| emp_id | emp_name | salary |
|---:|---|---:|
| 101 | Rahul | 60000 |
| 102 | Priya | 50000 |
| 103 | Arjun | 50000 |
| 104 | Sneha | 40000 |
| 105 | Kiran | 30000 |

## 8. ROW_NUMBER() Function

### Definition

The `ROW_NUMBER()` function assigns a unique sequential number to each row in a window.

The numbering starts from `1`.

Even when multiple rows have the same value, each row receives a different number.

### Syntax

```sql
ROW_NUMBER() OVER (
    ORDER BY column_name
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC, emp_id
    ) AS row_num
FROM employees;
```

**Output**

| emp_name | salary | row_num |
|---|---:|---:|
| Rahul | 60000 | 1 |
| Priya | 50000 | 2 |
| Arjun | 50000 | 3 |
| Sneha | 40000 | 4 |
| Kiran | 30000 | 5 |

### Explanation

1. Employees are sorted by salary in descending order.
2. `emp_id` provides a tie-breaker when salaries are equal.
3. `ROW_NUMBER()` assigns a unique number to each row.
4. No two rows receive the same row number.

**Important:** If the ordering columns do not uniquely identify rows, the order among tied rows may be nondeterministic.

## 9. RANK() Function

### Definition

The `RANK()` function assigns a rank to each row based on the specified ordering.

Rows with equal values receive the same rank.

After a tie, the next rank is skipped.

### Syntax

```sql
RANK() OVER (
    ORDER BY column_name DESC
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS employee_rank
FROM employees;
```

**Output**

| emp_name | salary | employee_rank |
|---|---:|---:|
| Rahul | 60000 | 1 |
| Priya | 50000 | 2 |
| Arjun | 50000 | 2 |
| Sneha | 40000 | 4 |
| Kiran | 30000 | 5 |

### Explanation

1. Rahul receives rank `1`.
2. Priya and Arjun have equal salaries, so both receive rank `2`.
3. The next rank is `4`, because rank `3` is skipped.
4. Sneha receives rank `4`.

## 10. DENSE_RANK() Function

### Definition

The `DENSE_RANK()` function assigns ranks to rows based on the specified ordering.

Rows with equal values receive the same rank.

Unlike `RANK()`, it does not skip the next rank after a tie.

### Syntax

```sql
DENSE_RANK() OVER (
    ORDER BY column_name DESC
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS employee_rank
FROM employees;
```

**Output**

| emp_name | salary | employee_rank |
|---|---:|---:|
| Rahul | 60000 | 1 |
| Priya | 50000 | 2 |
| Arjun | 50000 | 2 |
| Sneha | 40000 | 3 |
| Kiran | 30000 | 4 |

### Explanation

1. Rahul receives rank `1`.
2. Priya and Arjun receive rank `2`.
3. Sneha receives rank `3`.
4. Kiran receives rank `4`.
5. No rank is skipped.

## 11. Difference Between ROW_NUMBER(), RANK(), and DENSE_RANK()

| Salary | ROW_NUMBER() | RANK() | DENSE_RANK() |
|---:|---:|---:|---:|
| 60000 | 1 | 1 | 1 |
| 50000 | 2 | 2 | 2 |
| 50000 | 3 | 2 | 2 |
| 40000 | 4 | 4 | 3 |
| 30000 | 5 | 5 | 4 |

| Function | Handles ties | Skips ranks |
|---|---|---|
| `ROW_NUMBER()` | Gives each row a different number | No |
| `RANK()` | Same rank for tied values | Yes |
| `DENSE_RANK()` | Same rank for tied values | No |

## 12. PERCENT_RANK() Function

### Definition

The `PERCENT_RANK()` function calculates the relative rank of a row within its partition.

It returns a value between `0` and `1`.

### Formula

\[
\text{PERCENT\_RANK} =
\frac{\text{RANK} - 1}{\text{Number of rows} - 1}
\]

If the partition contains only one row, the result is `0`.

### Syntax

```sql
PERCENT_RANK() OVER (
    ORDER BY column_name
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    PERCENT_RANK() OVER (
        ORDER BY salary
    ) AS percent_rank
FROM employees;
```

**Output**

| emp_name | salary | percent_rank |
|---|---:|---:|
| Kiran | 30000 | 0.0000 |
| Sneha | 40000 | 0.2500 |
| Priya | 50000 | 0.5000 |
| Arjun | 50000 | 0.5000 |
| Rahul | 60000 | 1.0000 |

### Explanation

There are five rows.

For the lowest salary:

\[
\frac{1-1}{5-1}=0
\]

For the next salary:

\[
\frac{2-1}{5-1}=0.25
\]

For the tied salary:

\[
\frac{3-1}{5-1}=0.5
\]

For the highest salary:

\[
\frac{5-1}{5-1}=1
\]

## 13. CUME_DIST() Function

### Definition

The `CUME_DIST()` function calculates the cumulative distribution of a row within a partition.

It returns the fraction of rows whose ordering values are less than or equal to the current row's ordering value.

### Formula

\[
\text{CUME\_DIST} =
\frac{\text{Number of rows preceding or tied with current row}}
{\text{Total number of rows}}
\]

### Syntax

```sql
CUME_DIST() OVER (
    ORDER BY column_name
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    CUME_DIST() OVER (
        ORDER BY salary
    ) AS cumulative_distribution
FROM employees;
```

**Output**

| emp_name | salary | cumulative_distribution |
|---|---:|---:|
| Kiran | 30000 | 0.2000 |
| Sneha | 40000 | 0.4000 |
| Priya | 50000 | 0.8000 |
| Arjun | 50000 | 0.8000 |
| Rahul | 60000 | 1.0000 |

### Explanation

There are five rows.

- For salary `30000`, one row is less than or equal to the current value: `1 / 5 = 0.2`.
- For salary `40000`, two rows are less than or equal to the current value: `2 / 5 = 0.4`.
- For salary `50000`, four rows are less than or equal to the current value: `4 / 5 = 0.8`.
- For salary `60000`, all five rows are less than or equal to the current value: `5 / 5 = 1.0`.

Tied rows receive the same cumulative distribution.

## 14. NTILE() Function

### Definition

The `NTILE()` function divides rows in a window into a specified number of approximately equal groups, called buckets.

It assigns a bucket number to each row.

### Syntax

```sql
NTILE(number_of_buckets) OVER (
    ORDER BY column_name
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    NTILE(2) OVER (
        ORDER BY salary DESC
    ) AS salary_group
FROM employees;
```

**Output**

| emp_name | salary | salary_group |
|---|---:|---:|
| Rahul | 60000 | 1 |
| Priya | 50000 | 1 |
| Arjun | 50000 | 1 |
| Sneha | 40000 | 2 |
| Kiran | 30000 | 2 |

### Explanation

1. `NTILE(2)` divides the rows into two buckets.
2. Rows are ordered by salary in descending order.
3. Five rows are divided as evenly as possible.
4. The first bucket receives three rows.
5. The second bucket receives two rows.

When rows cannot be divided equally, earlier buckets receive the extra rows.

## 15. Aggregate Window Functions

Aggregate functions can also be used as window functions by adding an `OVER()` clause.

Important aggregate window functions include:

- `SUM()`
- `AVG()`
- `COUNT()`
- `MIN()`
- `MAX()`

Unlike ordinary aggregation with `GROUP BY`, these functions can return a calculated value for every input row.

### 15.1 SUM() as a Window Function

**Definition**

`SUM()` calculates the total of values in the specified window.

**Example**

```sql
SELECT
    emp_name,
    department,
    salary,
    SUM(salary) OVER (
        PARTITION BY department
    ) AS department_total
FROM employees;
```

**Output**

| emp_name | department | salary | department_total |
|---|---|---:|---:|
| Rahul | IT | 60000 | 170000 |
| Priya | HR | 50000 | 50000 |
| Arjun | IT | 50000 | 170000 |
| Sneha | HR | 40000 | 50000 |
| Kiran | IT | 60000 | 170000 |

The total salary is calculated separately for each department.

### 15.2 AVG() as a Window Function

**Definition**

`AVG()` calculates the average of values in the specified window.

**Example**

```sql
SELECT
    emp_name,
    department,
    salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS department_average
FROM employees;
```

**Output**

| emp_name | department | salary | department_average |
|---|---|---:|---:|
| Rahul | IT | 60000 | 56666.67 |
| Priya | HR | 50000 | 45000.00 |
| Arjun | IT | 50000 | 56666.67 |
| Sneha | HR | 40000 | 45000.00 |
| Kiran | IT | 60000 | 56666.67 |

### 15.3 COUNT() as a Window Function

**Definition**

`COUNT()` counts rows or non-NULL values in the specified window.

**Example**

```sql
SELECT
    emp_name,
    department,
    COUNT(*) OVER (
        PARTITION BY department
    ) AS department_employee_count
FROM employees;
```

**Output**

| emp_name | department | department_employee_count |
|---|---|---:|
| Rahul | IT | 3 |
| Priya | HR | 2 |
| Arjun | IT | 3 |
| Sneha | HR | 2 |
| Kiran | IT | 3 |

### 15.4 MIN() as a Window Function

**Definition**

`MIN()` returns the smallest value in the specified window.

**Example**

```sql
SELECT
    emp_name,
    department,
    salary,
    MIN(salary) OVER (
        PARTITION BY department
    ) AS minimum_salary
FROM employees;
```

**Output**

| emp_name | department | salary | minimum_salary |
|---|---|---:|---:|
| Rahul | IT | 60000 | 50000 |
| Priya | HR | 50000 | 40000 |
| Arjun | IT | 50000 | 50000 |
| Sneha | HR | 40000 | 40000 |
| Kiran | IT | 60000 | 50000 |

### 15.5 MAX() as a Window Function

**Definition**

`MAX()` returns the largest value in the specified window.

**Example**

```sql
SELECT
    emp_name,
    department,
    salary,
    MAX(salary) OVER (
        PARTITION BY department
    ) AS maximum_salary
FROM employees;
```

**Output**

| emp_name | department | salary | maximum_salary |
|---|---|---:|---:|
| Rahul | IT | 60000 | 60000 |
| Priya | HR | 50000 | 50000 |
| Arjun | IT | 50000 | 60000 |
| Sneha | HR | 40000 | 50000 |
| Kiran | IT | 60000 | 60000 |

## 16. Value Window Functions

Value window functions retrieve values from particular rows in a window.

Important functions include:

1. `FIRST_VALUE()`
2. `LAST_VALUE()`
3. `NTH_VALUE()`

## 17. FIRST_VALUE() Function

### Definition

The `FIRST_VALUE()` function returns the value from the first row of the window frame.

### Syntax

```sql
FIRST_VALUE(expression) OVER (
    PARTITION BY column_name
    ORDER BY column_name
    frame_clause
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    FIRST_VALUE(emp_name) OVER (
        ORDER BY salary DESC
    ) AS highest_paid_employee
FROM employees;
```

**Output**

| emp_name | salary | highest_paid_employee |
|---|---:|---|
| Rahul | 60000 | Rahul |
| Priya | 50000 | Rahul |
| Arjun | 50000 | Rahul |
| Sneha | 40000 | Rahul |
| Kiran | 30000 | Rahul |

### Explanation

1. Rows are ordered by salary from highest to lowest.
2. Rahul is the first row.
3. `FIRST_VALUE(emp_name)` retrieves the employee name from that first row.
4. The value is displayed for every row in the window.

## 18. LAST_VALUE() Function

### Definition

The `LAST_VALUE()` function returns the value from the last row of the current window frame.

### Syntax

```sql
LAST_VALUE(expression) OVER (
    PARTITION BY column_name
    ORDER BY column_name
    frame_clause
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    LAST_VALUE(emp_name) OVER (
        ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS lowest_paid_employee
FROM employees;
```

**Output**

| emp_name | salary | lowest_paid_employee |
|---|---:|---|
| Rahul | 60000 | Kiran |
| Priya | 50000 | Kiran |
| Arjun | 50000 | Kiran |
| Sneha | 40000 | Kiran |
| Kiran | 30000 | Kiran |

### Explanation

1. Rows are ordered by salary in descending order.
2. `UNBOUNDED PRECEDING` starts the frame at the first row.
3. `UNBOUNDED FOLLOWING` extends the frame to the last row.
4. Kiran is the last row in that frame.
5. `LAST_VALUE()` returns Kiran for every row.

**Important:** `LAST_VALUE()` can produce unexpected results if the frame is not specified. The default frame with an `ORDER BY` generally ends at the current row's peer group, not at the last row of the entire partition.

## 19. NTH_VALUE() Function

### Definition

The `NTH_VALUE()` function returns the value from the specified position within the current window frame.

The position starts from `1`.

### Syntax

```sql
NTH_VALUE(expression, N) OVER (
    PARTITION BY column_name
    ORDER BY column_name
    frame_clause
);
```

### Example

```sql
SELECT
    emp_name,
    salary,
    NTH_VALUE(emp_name, 2) OVER (
        ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS second_employee
FROM employees;
```

**Output**

| emp_name | salary | second_employee |
|---|---:|---|
| Rahul | 60000 | Priya |
| Priya | 50000 | Priya |
| Arjun | 50000 | Priya |
| Sneha | 40000 | Priya |
| Kiran | 30000 | Priya |

### Explanation

1. Rows are sorted by salary in descending order.
2. The complete partition is included in the frame.
3. `NTH_VALUE(emp_name, 2)` retrieves the second row's employee name.
4. The second employee is Priya.
5. The value is returned for every row.

## 20. Navigation Window Functions

Navigation functions retrieve values from other rows relative to the current row.

Important functions include:

1. `LAG()`
2. `LEAD()`

## 21. LAG() Function

### Definition

The `LAG()` function retrieves a value from a preceding row in the same window.

It allows us to compare the current row with an earlier row.

### Syntax

```sql
LAG(
    expression,
    offset,
    default_value
) OVER (
    PARTITION BY column_name
    ORDER BY column_name
);
```

Arguments:

- `expression` – the value to retrieve.
- `offset` – how many rows before the current row to look.
- `default_value` – the value returned when the requested preceding row does not exist.

The offset defaults to `1`, and the default value is `NULL` when omitted.

### Example

```sql
SELECT
    emp_name,
    salary,
    LAG(salary) OVER (
        ORDER BY emp_id
    ) AS previous_salary
FROM employees;
```

**Output**

| emp_name | salary | previous_salary |
|---|---:|---:|
| Rahul | 60000 | NULL |
| Priya | 50000 | 60000 |
| Arjun | 50000 | 50000 |
| Sneha | 40000 | 50000 |
| Kiran | 30000 | 40000 |

### Explanation

1. Rows are ordered by employee ID.
2. `LAG(salary)` retrieves the salary from the previous row.
3. Rahul has no preceding row, so the result is `NULL`.
4. Priya receives Rahul's salary.
5. Arjun receives Priya's salary, and so on.

### Example with Offset

```sql
SELECT
    emp_name,
    salary,
    LAG(salary, 2) OVER (
        ORDER BY emp_id
    ) AS salary_two_rows_before
FROM employees;
```

**Output**

| emp_name | salary | salary_two_rows_before |
|---|---:|---:|
| Rahul | 60000 | NULL |
| Priya | 50000 | NULL |
| Arjun | 50000 | 60000 |
| Sneha | 40000 | 50000 |
| Kiran | 30000 | 50000 |

The function retrieves the salary from two rows before the current row.

### Example with Default Value

```sql
SELECT
    emp_name,
    salary,
    LAG(salary, 1, 0) OVER (
        ORDER BY emp_id
    ) AS previous_salary
FROM employees;
```

**Output**

| emp_name | salary | previous_salary |
|---|---:|---:|
| Rahul | 60000 | 0 |
| Priya | 50000 | 60000 |
| Arjun | 50000 | 50000 |
| Sneha | 40000 | 50000 |
| Kiran | 30000 | 40000 |

The first row has no previous row, so the specified default value `0` is returned.

## 22. LEAD() Function

### Definition

The `LEAD()` function retrieves a value from a following row in the same window.

It allows us to compare the current row with a later row.

### Syntax

```sql
LEAD(
    expression,
    offset,
    default_value
) OVER (
    PARTITION BY column_name
    ORDER BY column_name
);
```

Arguments:

- `expression` – the value to retrieve.
- `offset` – how many rows after the current row to look.
- `default_value` – the value returned when the requested following row does not exist.

The offset defaults to `1`, and the default value is `NULL` when omitted.

### Example

```sql
SELECT
    emp_name,
    salary,
    LEAD(salary) OVER (
        ORDER BY emp_id
    ) AS next_salary
FROM employees;
```

**Output**

| emp_name | salary | next_salary |
|---|---:|---:|
| Rahul | 60000 | 50000 |
| Priya | 50000 | 50000 |
| Arjun | 50000 | 40000 |
| Sneha | 40000 | 30000 |
| Kiran | 30000 | NULL |

### Explanation

1. Rows are ordered by employee ID.
2. `LEAD(salary)` retrieves the salary from the next row.
3. Rahul receives Priya's salary.
4. Priya receives Arjun's salary.
5. Kiran has no following row, so the result is `NULL`.

### Example with Offset

```sql
SELECT
    emp_name,
    salary,
    LEAD(salary, 2) OVER (
        ORDER BY emp_id
    ) AS salary_two_rows_after
FROM employees;
```

**Output**

| emp_name | salary | salary_two_rows_after |
|---|---:|---:|
| Rahul | 60000 | 50000 |
| Priya | 50000 | 40000 |
| Arjun | 50000 | 30000 |
| Sneha | 40000 | NULL |
| Kiran | 30000 | NULL |

## 23. Difference Between LAG() and LEAD()

| LAG() | LEAD() |
|---|---|
| Retrieves a value from a preceding row | Retrieves a value from a following row |
| Looks backwards | Looks forwards |
| Useful for comparing with previous records | Useful for comparing with upcoming records |

## 24. Window Frame Clause

### Definition

A window frame specifies which rows within a partition are included in the calculation for the current row.

It is commonly used with aggregate and value window functions.

### Syntax

```sql
function_name(expression) OVER (
    PARTITION BY column_name
    ORDER BY column_name
    ROWS BETWEEN frame_start AND frame_end
);
```

The frame determines the range of rows used by the function.

### Important Frame Boundaries

| Boundary | Meaning |
|---|---|
| `UNBOUNDED PRECEDING` | Starts from the first row of the partition |
| `N PRECEDING` | Starts or ends a specified number of rows before the current row |
| `CURRENT ROW` | Refers to the current row or its peer group, depending on the frame unit |
| `N FOLLOWING` | Starts or ends a specified number of rows after the current row |
| `UNBOUNDED FOLLOWING` | Extends to the last row of the partition |

### Frame Units

MySQL supports these frame units:

- `ROWS`
- `RANGE`

### 24.1 ROWS Frame

**Definition**

The `ROWS` frame identifies rows by their physical positions relative to the current row in the ordered partition.

### Example: Running Total

```sql
SELECT
    emp_name,
    salary,
    SUM(salary) OVER (
        ORDER BY emp_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM employees;
```

**Output**

| emp_name | salary | running_total |
|---|---:|---:|
| Rahul | 60000 | 60000 |
| Priya | 50000 | 110000 |
| Arjun | 50000 | 160000 |
| Sneha | 40000 | 200000 |
| Kiran | 30000 | 230000 |

### Explanation

1. Rows are ordered by employee ID.
2. `UNBOUNDED PRECEDING` starts from the first row.
3. `CURRENT ROW` ends the frame at the current row.
4. `SUM()` calculates the cumulative salary up to that row.
5. The result is a running total.

### 24.2 RANGE Frame

**Definition**

The `RANGE` frame identifies rows based on their ordering values and peer groups.

Rows with equal ordering values are treated as peers.

### Example

```sql
SELECT
    emp_name,
    salary,
    SUM(salary) OVER (
        ORDER BY salary
        RANGE BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_salary
FROM employees;
```

**Output**

| emp_name | salary | cumulative_salary |
|---|---:|---:|
| Kiran | 30000 | 30000 |
| Sneha | 40000 | 70000 |
| Priya | 50000 | 170000 |
| Arjun | 50000 | 170000 |
| Rahul | 60000 | 230000 |

### Explanation

1. Rows are ordered by salary in ascending order.
2. The frame starts at the first row.
3. The frame ends at the current row's ordering value.
4. Both employees with salary `50000` are peers.
5. Both tied rows receive the same cumulative total.

### Difference Between ROWS and RANGE

| ROWS | RANGE |
|---|---|
| Uses physical row positions | Uses ordering values and peer groups |
| Can distinguish rows with equal ordering values | Includes peer rows with equal ordering values at the frame boundary |
| Useful for row-by-row running calculations | Useful for value-based cumulative calculations |

## 25. Named Windows

### Definition

A named window allows a window definition to be assigned a name and reused by multiple window functions in the same query.

MySQL uses the `WINDOW` clause to define named windows.

### Syntax

```sql
SELECT
    column_name,
    function_name() OVER window_name
FROM table_name
WINDOW window_name AS (
    PARTITION BY column_name
    ORDER BY column_name
);
```

### Example

```sql
SELECT
    emp_name,
    department,
    salary,
    RANK() OVER department_window AS salary_rank,
    AVG(salary) OVER department_window AS department_average
FROM employees
WINDOW department_window AS (
    PARTITION BY department
    ORDER BY salary DESC
);
```

**Explanation**

1. `department_window` defines the window.
2. `PARTITION BY department` separates employees by department.
3. `ORDER BY salary DESC` orders employees by salary within each department.
4. Both window functions reuse the named window definition.

**Important:** A named window can be reused, but MySQL has restrictions on extending or overriding named window definitions. Define the complete required partitioning and ordering in the named window.

## 26. Using Multiple Window Functions in One Query

Multiple window functions can be used in the same `SELECT` statement.

### Example

```sql
SELECT
    emp_name,
    department,
    salary,

    ROW_NUMBER() OVER (
        PARTITION BY department
        ORDER BY salary DESC, emp_id
    ) AS row_num,

    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank,

    AVG(salary) OVER (
        PARTITION BY department
    ) AS department_average

FROM employees;
```

This query:

1. Divides employees by department.
2. Assigns a unique row number within each department.
3. Assigns salary ranks within each department.
4. Calculates the average salary of each department.
5. Displays all calculations alongside the original employee records.

## 27. Filtering Window Function Results

Window functions cannot normally be used directly in the `WHERE` clause of the same query block because `WHERE` is evaluated before window functions.

To filter based on a window function result, use a subquery or a Common Table Expression (CTE).

### Example: Finding the Highest-Paid Employee

```sql
SELECT *
FROM (
    SELECT
        emp_name,
        department,
        salary,
        RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
) AS ranked_employees
WHERE salary_rank = 1;
```

**Explanation**

1. The inner query calculates the salary rank in each department.
2. The outer query filters the calculated results.
3. `salary_rank = 1` returns the highest-paid employee or employees in each department.
4. If multiple employees share the highest salary, all tied employees are returned.

## 28. Difference Between Aggregate Functions and Window Functions

| Aggregate Functions with GROUP BY | Window Functions |
|---|---|
| Combine rows into groups | Preserve individual rows |
| Usually return one result per group | Return a result for each row |
| Use `GROUP BY` to create groups | Use `OVER()` to define windows |
| Useful for department-wise totals | Useful for department-wise totals alongside employee details |
| Cannot directly provide row-by-row ranking | Provide ranking and row-by-row calculations |

## 29. Important Window Function Rules

1. MySQL supports window functions beginning with MySQL 8.0.
2. Every window function requires an `OVER()` clause.
3. `PARTITION BY` divides rows into independent windows.
4. `ORDER BY` inside `OVER()` controls the calculation order.
5. Window ordering does not automatically order the final result.
6. Window functions preserve the rows of the query result.
7. Ranking functions assign positions based on ordering.
8. Aggregate functions can be used as window functions.
9. `LAG()` retrieves values from preceding rows.
10. `LEAD()` retrieves values from following rows.
11. `FIRST_VALUE()`, `LAST_VALUE()`, and `NTH_VALUE()` retrieve values from the window frame.
12. The frame clause controls which rows are considered for frame-sensitive calculations.
13. A window function cannot be used directly in the `WHERE` clause of the same query block.
14. Use a subquery or CTE to filter based on a window function result.
15. Use a unique tie-breaker in `ORDER BY` when deterministic row numbering is required.

## 30. Window Functions Summary

| Category | Functions |
|---|---|
| Ranking | `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()` |
| Distribution | `PERCENT_RANK()`, `CUME_DIST()`, `NTILE()` |
| Aggregate | `SUM()`, `AVG()`, `COUNT()`, `MIN()`, `MAX()` |
| Value | `FIRST_VALUE()`, `LAST_VALUE()`, `NTH_VALUE()` |
| Navigation | `LAG()`, `LEAD()` |

## 31. Important Interview Questions

**1. What is a window function in MySQL?**

A window function performs calculations across related rows while preserving individual rows in the result.

**2. What is the purpose of the OVER() clause?**

It defines the window over which a window function operates.

**3. What is the difference between GROUP BY and PARTITION BY?**

`GROUP BY` combines rows into groups, whereas `PARTITION BY` divides rows into windows without removing individual rows.

**4. What is the difference between ROW_NUMBER(), RANK(), and DENSE_RANK()?**

`ROW_NUMBER()` assigns a unique number to every row. `RANK()` gives tied rows the same rank and skips subsequent ranks. `DENSE_RANK()` gives tied rows the same rank without skipping ranks.

**5. What is PERCENT_RANK()?**

It calculates the relative rank of a row using the formula `(rank - 1) / (number of rows - 1)`.

**6. What is CUME_DIST()?**

It calculates the fraction of rows whose ordering values are less than or equal to the current row's value.

**7. What is NTILE()?**

It divides rows into a specified number of approximately equal buckets.

**8. What is the difference between LAG() and LEAD()?**

`LAG()` retrieves a value from a preceding row, while `LEAD()` retrieves a value from a following row.

**9. What is the purpose of FIRST_VALUE()?**

It returns the value from the first row of the current window frame.

**10. What is the purpose of LAST_VALUE()?**

It returns the value from the last row of the current window frame.

**11. What is the purpose of NTH_VALUE()?**

It returns the value from a specified position in the current window frame.

**12. What is a window frame?**

A window frame defines the rows included in a calculation relative to the current row.

**13. What is the difference between ROWS and RANGE?**

`ROWS` uses physical row positions, while `RANGE` uses ordering values and peer groups.

**14. Can aggregate functions be used as window functions?**

Yes. Functions such as `SUM()`, `AVG()`, `COUNT()`, `MIN()`, and `MAX()` can be used with `OVER()`.

**15. Can we use window functions in the WHERE clause?**

Not directly in the same query block. Use a subquery or CTE to filter the calculated results.

**16. What are named windows?**

Named windows are reusable window definitions declared using the `WINDOW` clause.

**17. From which MySQL version are window functions supported?**

Window functions are supported beginning with MySQL 8.0.

**18. Do window functions remove duplicate rows?**

No. Window functions preserve the rows in the query result. Their output values may be identical for multiple rows.

## 32. Practical Applications of Window Functions

Window functions are useful in many real-world situations:

| Requirement | Suitable Function |
|---|---|
| Assign unique row numbers | `ROW_NUMBER()` |
| Rank employees by salary | `RANK()` |
| Rank without gaps | `DENSE_RANK()` |
| Calculate relative ranking | `PERCENT_RANK()` |
| Calculate cumulative distribution | `CUME_DIST()` |
| Divide employees into groups | `NTILE()` |
| Calculate running totals | `SUM() OVER()` |
| Calculate department averages | `AVG() OVER()` |
| Compare with previous records | `LAG()` |
| Compare with upcoming records | `LEAD()` |
| Retrieve the first value | `FIRST_VALUE()` |
| Retrieve the last value | `LAST_VALUE()` |
| Retrieve a value at a particular position | `NTH_VALUE()` |

**Reference:** MySQL 8.4 Reference Manual – Window Functions.
