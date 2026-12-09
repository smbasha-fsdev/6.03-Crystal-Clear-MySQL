# GROUP BY WITH COUNT(DISTINCT) IN MYSQL

## 1. Introduction

In MySQL, `COUNT(DISTINCT ...)` is used to count unique, non-NULL values.

When combined with `GROUP BY`, it helps us count the number of unique values separately within each group.

For example, suppose an employee table contains department names and job titles. We can use:

```sql
SELECT dept, COUNT(DISTINCT job)
FROM employee
GROUP BY dept;
```

This query counts the number of different job titles available in each department.

## 2. Sample Employee Table

The following examples use this table:

```sql
CREATE TABLE employee (
    eid INT PRIMARY KEY,
    fname VARCHAR(30),
    dept VARCHAR(20),
    job VARCHAR(20),
    salary DECIMAL(10,2)
);
```

**Insert sample records:**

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

## 3. Difference Between COUNT(*) and COUNT(DISTINCT column)

Consider the following query:

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | unique_job_count |
|---|---:|---:|
| HR | 3 | 2 |
| IT | 3 | 2 |
| Sales | 3 | 2 |

**Explanation:**

- `COUNT(*)` counts all rows in each department.
- `COUNT(DISTINCT job)` counts different non-NULL job values in each department.
- Repeated job titles are counted only once within their department.

For example, HR has three employees:

| fname | job |
|---|---|
| Arun | Manager |
| Balu | Clerk |
| Charan | Clerk |

`COUNT(*)` returns 3 because there are three employee records.

`COUNT(DISTINCT job)` returns 2 because there are only two unique job titles: Manager and Clerk.

## 4. Count Unique Job Titles Department-Wise

**Question:** Display the number of unique job titles in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_job_count |
|---|---:|
| HR | 2 |
| IT | 2 |
| Sales | 2 |

**Explanation:**

1. `SELECT dept` displays the department.
2. `COUNT(DISTINCT job)` counts unique job titles.
3. `FROM employee` reads employee records.
4. `GROUP BY dept` creates separate department groups.
5. The distinct count is calculated independently for every department.

## 5. Count Unique Salaries Department-Wise

**Question:** Display the number of different salary values in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(DISTINCT salary) AS unique_salary_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | unique_salary_count |
|---|---:|
| HR | 3 |
| IT | 3 |
| Sales | 3 |

**Explanation:**

1. `COUNT(DISTINCT salary)` counts different salary values.
2. `GROUP BY dept` creates department-wise groups.
3. Each department's distinct salary count is calculated separately.

If two employees in the same department receive the same salary, that salary value is counted only once.

## 6. Count Unique Jobs and Calculate Total Employees

**Question:** Display the total number of employees and the number of unique job titles in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | unique_job_count |
|---|---:|---:|
| HR | 3 | 2 |
| IT | 3 | 2 |
| Sales | 3 | 2 |

**Explanation:**

- `COUNT(*)` counts all employees in each department.
- `COUNT(DISTINCT job)` counts unique job titles in each department.
- Both calculations are performed separately for each department group.

## 7. COUNT(DISTINCT) with Multiple Columns

MySQL supports counting distinct combinations of multiple expressions.

**Syntax:**

```sql
COUNT(DISTINCT expression1, expression2, ...)
```

**Question:** Count the unique department-and-job combinations in the employee table.

**SQL query:**

```sql
SELECT COUNT(DISTINCT dept, job) AS unique_combinations
FROM employee;
```

**Expected output:**

| unique_combinations |
|---:|
| 6 |

**Explanation:**

MySQL considers the combination of `dept` and `job` as a single distinct combination.

The six combinations are:

| dept | job |
|---|---|
| HR | Manager |
| HR | Clerk |
| IT | Developer |
| IT | Manager |
| Sales | Executive |
| Sales | Manager |

Repeated combinations are counted only once.

**Important:** In MySQL, the multiple-expression form of `COUNT(DISTINCT ...)` counts only combinations in which none of the specified expressions is `NULL`.

## 8. COUNT(DISTINCT) with GROUP BY on Multiple Columns

**Question:** Count unique employee names for each department and job combination.

**SQL query:**

```sql
SELECT dept,
       job,
       COUNT(DISTINCT fname) AS unique_employee_names
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | unique_employee_names |
|---|---|---:|
| HR | Manager | 1 |
| HR | Clerk | 2 |
| IT | Developer | 2 |
| IT | Manager | 1 |
| Sales | Executive | 2 |
| Sales | Manager | 1 |

**Explanation:**

1. `dept` and `job` are selected.
2. `COUNT(DISTINCT fname)` counts unique employee names in each group.
3. `GROUP BY dept, job` forms groups based on both columns.
4. MySQL calculates the distinct name count separately for each department-and-job combination.

## 9. COUNT(DISTINCT) Ignores NULL Values

`COUNT(DISTINCT column_name)` does not count NULL values.

Consider the following table:

| eid | dept | job |
|---:|---|---|
| 1 | HR | Manager |
| 2 | HR | Clerk |
| 3 | HR | Clerk |
| 4 | HR | NULL |
| 5 | IT | Developer |
| 6 | IT | NULL |
| 7 | IT | Manager |

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS total_rows,
       COUNT(job) AS non_null_jobs,
       COUNT(DISTINCT job) AS unique_jobs
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | total_rows | non_null_jobs | unique_jobs |
|---|---:|---:|---:|
| HR | 4 | 3 | 2 |
| IT | 3 | 2 | 2 |

**Explanation:**

- `COUNT(*)` counts every row, including rows containing NULL.
- `COUNT(job)` counts only non-NULL job values.
- `COUNT(DISTINCT job)` counts unique non-NULL job values.

For HR:

- Total rows = 4
- Non-NULL job values = 3
- Unique job values = 2

## 10. COUNT(DISTINCT) with WHERE

We can combine `WHERE`, `GROUP BY`, and `COUNT(DISTINCT)`.

**Question:** Count unique job titles department-wise, considering only employees whose salary is greater than 30000.

**SQL query:**

```sql
SELECT dept,
       COUNT(DISTINCT job) AS unique_job_count
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

**Expected output:**

| dept | unique_job_count |
|---|---:|
| HR | 1 |
| IT | 2 |
| Sales | 1 |

**Explanation:**

1. `WHERE salary > 30000` filters employee records.
2. `GROUP BY dept` groups the remaining records department-wise.
3. `COUNT(DISTINCT job)` counts unique job titles in each filtered department group.

## 11. Important Points to Remember

1. `COUNT(*)` counts all rows.
2. `COUNT(column_name)` counts non-NULL values.
3. `COUNT(DISTINCT column_name)` counts unique non-NULL values.
4. Duplicate values are counted only once within each group.
5. `COUNT(DISTINCT ...)` can be combined with `GROUP BY`.
6. MySQL supports multiple expressions in `COUNT(DISTINCT ...)`.
7. In the multiple-expression form, a combination is counted only when none of its expressions is NULL.
8. We can use `COUNT(DISTINCT)` with `WHERE` to filter rows before grouping.
9. We can use multiple aggregate functions in the same grouped query.
10. String comparisons and distinctness follow the applicable collation rules. Therefore, values differing only by letter case may be considered equal under a case-insensitive collation.

## 12. Interview Questions and Answers

**Q1. What is COUNT(DISTINCT) in MySQL?**

It is an aggregate function expression that counts unique, non-NULL values.

**Q2. What is the difference between COUNT(*) and COUNT(DISTINCT column)?**

`COUNT(*)` counts all rows, whereas `COUNT(DISTINCT column)` counts unique non-NULL values.

**Q3. Can we use COUNT(DISTINCT) with GROUP BY?**

Yes. It counts unique values separately within each group.

**Q4. Does COUNT(DISTINCT column) count NULL?**

No. NULL values are ignored.

**Q5. Can COUNT(DISTINCT) accept multiple columns in MySQL?**

Yes. For example:

```sql
SELECT COUNT(DISTINCT dept, job)
FROM employee;
```

This counts unique department-and-job combinations, excluding combinations containing NULL in either expression.

**Q6. Can we use WHERE with COUNT(DISTINCT) and GROUP BY?**

Yes. `WHERE` filters rows first, `GROUP BY` creates groups, and `COUNT(DISTINCT)` counts unique values within each group.

**Q7. Are duplicate values counted separately in COUNT(DISTINCT)?**

No. Each distinct value is counted only once within the applicable group.

**Q8. Can we use COUNT(*) and COUNT(DISTINCT) in the same query?**

Yes. We can calculate the total number of rows and the number of unique values in the same grouped query.
