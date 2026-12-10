# GROUP BY WITH ROLLUP IN MYSQL

## 1. Introduction

In MySQL, `WITH ROLLUP` is used with the `GROUP BY` clause to calculate additional summary rows.

It produces:

1. Regular grouped results.
2. Subtotal rows for higher-level groups.
3. A grand total row for the entire result.

For example, suppose we group employee salaries department-wise and job-wise. Normally, `GROUP BY` displays the total salary for each department-and-job combination.

By using `WITH ROLLUP`, MySQL additionally calculates:
- The total salary of each department.
- The grand total salary of all departments.

## 2. Syntax

```sql
SELECT column1, column2, aggregate_function(column3)
FROM table_name
GROUP BY column1, column2 WITH ROLLUP;
```

**Important:** `WITH ROLLUP` is written after the complete list of grouping columns.

## 3. Sample Employee Table

Create the following table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    job VARCHAR(20),
    salary DECIMAL(10,2)
);
```

Insert sample records:

```sql
INSERT INTO employee VALUES
(1, 'Arun', 'HR', 'Manager', 40000),
(2, 'Balu', 'HR', 'Clerk', 20000),
(3, 'Charan', 'HR', 'Clerk', 22000),
(4, 'David', 'IT', 'Developer', 35000),
(5, 'Esha', 'IT', 'Developer', 38000),
(6, 'Farhan', 'IT', 'Manager', 50000),
(7, 'Gita', 'Sales', 'Executive', 28000),
(8, 'Hari', 'Sales', 'Executive', 30000),
(9, 'Isha', 'Sales', 'Manager', 45000);
```

## 4. GROUP BY Without ROLLUP

**Question:** Display the total salary department-wise and job-wise.

**SQL query:**

```sql
SELECT dept, job, SUM(salary) AS total_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | total_salary |
|---|---|---:|
| HR | Clerk | 42000.00 |
| HR | Manager | 40000.00 |
| IT | Developer | 73000.00 |
| IT | Manager | 50000.00 |
| Sales | Executive | 58000.00 |
| Sales | Manager | 45000.00 |

**Explanation:**

1. `GROUP BY dept, job` creates groups using department and job combinations.
2. `SUM(salary)` calculates the total salary for each combination.
3. Each row in the output represents one department-and-job group.

This query does not calculate department subtotals or a grand total.

## 5. GROUP BY WITH ROLLUP

**Question:** Display the total salary department-wise and job-wise, including department subtotals and the grand total.

**SQL query:**

```sql
SELECT dept, job, SUM(salary) AS total_salary
FROM employee
GROUP BY dept, job WITH ROLLUP;
```

**Expected output:**

| dept | job | total_salary |
|---|---|---:|
| HR | Clerk | 42000.00 |
| HR | Manager | 40000.00 |
| HR | NULL | 82000.00 |
| IT | Developer | 73000.00 |
| IT | Manager | 50000.00 |
| IT | NULL | 123000.00 |
| Sales | Executive | 58000.00 |
| Sales | Manager | 45000.00 |
| Sales | NULL | 103000.00 |
| NULL | NULL | 308000.00 |

**Explanation:**

MySQL generates three levels of results:

**Level 1 — Regular grouped results**

These rows contain the total salary for each department-and-job combination.

For example:

| dept | job | total_salary |
|---|---|---:|
| HR | Clerk | 42000.00 |
| HR | Manager | 40000.00 |

**Level 2 — Department subtotals**

MySQL calculates the total salary for each department.

| dept | job | total_salary |
|---|---|---:|
| HR | NULL | 82000.00 |
| IT | NULL | 123000.00 |
| Sales | NULL | 103000.00 |

**Level 3 — Grand total**

MySQL calculates the total salary across all departments.

| dept | job | total_salary |
|---|---|---:|
| NULL | NULL | 308000.00 |

Therefore, `WITH ROLLUP` adds summary rows to the regular grouped results.

## 6. Understand How ROLLUP Calculates Subtotals

Consider this query:

```sql
SELECT dept, job, SUM(salary) AS total_salary
FROM employee
GROUP BY dept, job WITH ROLLUP;
```

The grouping columns are:

1. `dept`
2. `job`

MySQL calculates the following:

**First: Department and job combination**

| dept | job | total_salary |
|---|---|---:|
| HR | Clerk | 42000.00 |
| HR | Manager | 40000.00 |

**Second: Department subtotal**

MySQL removes the job-level grouping and calculates the department total.

HR:

```text
42000 + 40000 = 82000
```

IT:

```text
73000 + 50000 = 123000
```

Sales:

```text
58000 + 45000 = 103000
```

**Third: Grand total**

MySQL calculates the total across all departments:

```text
82000 + 123000 + 103000 = 308000
```

This is the summary calculation performed by `WITH ROLLUP`.

## 7. ROLLUP with a Single Grouping Column

`WITH ROLLUP` can also be used when grouping by only one column.

**Question:** Display the total salary department-wise and the grand total.

**SQL query:**

```sql
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept WITH ROLLUP;
```

**Expected output:**

| dept | total_salary |
|---|---:|
| HR | 82000.00 |
| IT | 123000.00 |
| Sales | 103000.00 |
| NULL | 308000.00 |

**Explanation:**

1. `GROUP BY dept` groups employees department-wise.
2. `SUM(salary)` calculates the total salary for each department.
3. `WITH ROLLUP` adds one grand total row.
4. The `NULL` department value in the final row represents the grand total, not an ordinary department.

## 8. Understanding NULL Values in ROLLUP Results

A `NULL` value in a ROLLUP result can have two meanings:

1. It may be an actual NULL value stored in the table.
2. It may be a NULL introduced by MySQL to represent a subtotal or grand total.

These meanings should not be confused.

MySQL provides the `GROUPING()` function to identify NULL values generated by `WITH ROLLUP`.

### 8.1 GROUPING() Function

`GROUPING()` identifies whether a column value in a ROLLUP result represents a super-aggregate row.

**Syntax:**

```sql
GROUPING(column_name)
```

Return values:

| Return value | Meaning |
|---:|---|
| 0 | The row contains a regular grouping value, including a stored NULL if applicable. |
| 1 | The NULL represents a super-aggregate row generated by ROLLUP. |

### 8.2 Identify Department Subtotals and Grand Total

**SQL query:**

```sql
SELECT
    dept,
    job,
    SUM(salary) AS total_salary,
    GROUPING(dept) AS dept_grouping,
    GROUPING(job) AS job_grouping
FROM employee
GROUP BY dept, job WITH ROLLUP;
```

**Expected output:**

| dept | job | total_salary | dept_grouping | job_grouping |
|---|---|---:|---:|---:|
| HR | Clerk | 42000.00 | 0 | 0 |
| HR | Manager | 40000.00 | 0 | 0 |
| HR | NULL | 82000.00 | 0 | 1 |
| IT | Developer | 73000.00 | 0 | 0 |
| IT | Manager | 50000.00 | 0 | 0 |
| IT | NULL | 123000.00 | 0 | 1 |
| Sales | Executive | 58000.00 | 0 | 0 |
| Sales | Manager | 45000.00 | 0 | 0 |
| Sales | NULL | 103000.00 | 0 | 1 |
| NULL | NULL | 308000.00 | 1 | 1 |

**Explanation:**

- Regular rows return `0` for both grouping expressions.
- Department subtotal rows return `0` for `GROUPING(dept)` and `1` for `GROUPING(job)`.
- The grand total row returns `1` for both expressions.

This allows us to distinguish subtotal and grand total rows from regular rows.

## 9. Display Meaningful Labels Instead of NULL

We can use `CASE` with `GROUPING()` to display readable labels for subtotal and grand total rows.

**SQL query:**

```sql
SELECT
    CASE
        WHEN GROUPING(dept) = 1 THEN 'Grand Total'
        ELSE COALESCE(dept, 'Unknown Department')
    END AS department,
    CASE
        WHEN GROUPING(job) = 1 THEN 'Subtotal'
        ELSE COALESCE(job, 'Unknown Job')
    END AS job,
    SUM(salary) AS total_salary
FROM employee
GROUP BY dept, job WITH ROLLUP;
```

**Expected output for the supplied sample records:**

| department | job | total_salary |
|---|---|---:|
| HR | Clerk | 42000.00 |
| HR | Manager | 40000.00 |
| HR | Subtotal | 82000.00 |
| IT | Developer | 73000.00 |
| IT | Manager | 50000.00 |
| IT | Subtotal | 123000.00 |
| Sales | Executive | 58000.00 |
| Sales | Manager | 45000.00 |
| Sales | Subtotal | 103000.00 |
| Grand Total | Subtotal | 308000.00 |

**Explanation:**

1. `GROUPING(dept) = 1` identifies the grand total row.
2. `GROUPING(job) = 1` identifies department subtotal rows and the grand total row.
3. `CASE` displays meaningful labels instead of generated NULL values.
4. `COALESCE()` provides labels for actual NULL department or job values in regular groups.
5. `SUM(salary)` calculates the totals.

## 10. Important Rules to Remember

1. `WITH ROLLUP` is used with `GROUP BY`.
2. It produces additional subtotal and grand total rows.
3. With one grouping column, it produces a grand total row.
4. With multiple grouping columns, it produces subtotals for higher-level grouping prefixes and a grand total.
5. The order of grouping columns determines the subtotal hierarchy.
6. `GROUPING()` identifies NULL values generated by ROLLUP.
7. `GROUPING()` returns `1` for a super-aggregate row and `0` for a regular grouping value.
8. `WITH ROLLUP` does not create permanent records in the table.
9. The result order should not be treated as a guaranteed presentation order.
10. MySQL does not support combining `WITH ROLLUP` with `ORDER BY` in the same grouped query. If a particular presentation order is required, use an outer query or another appropriate query structure.
11. `WITH ROLLUP` is a reporting feature for generating hierarchical summaries.

## 11. Difference Between GROUP BY and GROUP BY WITH ROLLUP

| GROUP BY | GROUP BY WITH ROLLUP |
|---|---|
| Produces regular grouped results. | Produces grouped results and additional summary rows. |
| Does not automatically calculate subtotals. | Calculates subtotals for higher-level grouping columns. |
| Does not automatically calculate a grand total. | Calculates a grand total. |
| Suitable for ordinary grouping. | Useful for hierarchical reports and summaries. |

## 12. Interview Questions and Answers

**Q1. What is WITH ROLLUP in MySQL?**

`WITH ROLLUP` is an extension of `GROUP BY` that generates additional subtotal and grand total rows.

**Q2. What is the purpose of WITH ROLLUP?**

It is used to generate hierarchical summary reports without writing separate queries for every subtotal and grand total.

**Q3. Can we use WITH ROLLUP with a single column?**

Yes. It generates the grouped results and a grand total row.

**Q4. Can we use WITH ROLLUP with multiple columns?**

Yes. It generates subtotals based on the grouping-column hierarchy and a grand total.

**Q5. What does NULL represent in ROLLUP output?**

A NULL can represent a subtotal or grand total generated by ROLLUP, or it can be an actual NULL value stored in the table.

**Q6. What is the purpose of the GROUPING() function?**

It identifies whether a NULL in a ROLLUP result represents a super-aggregate row.

**Q7. What does GROUPING() return?**

It returns `1` for a super-aggregate row and `0` for a regular grouping value.

**Q8. Does WITH ROLLUP modify the original table?**

No. It only adds summary rows to the query result.

**Q9. Can we use aggregate functions with WITH ROLLUP?**

Yes. Functions such as `SUM()`, `COUNT()`, `AVG()`, `MIN()`, and `MAX()` can be used.

**Q10. Can we use ORDER BY with WITH ROLLUP in MySQL?**

No. MySQL does not support `ORDER BY` in the same grouped query with `WITH ROLLUP`. Use an outer query when a custom presentation order is required.
