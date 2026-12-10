# HAVING with LIMIT Clause in MySQL

## 1. Introduction

The `LIMIT` clause in MySQL restricts the number of rows returned by a query.

The `HAVING` clause filters groups based on aggregate conditions, while `LIMIT` restricts how many of those filtered groups appear in the final result.

We can combine `GROUP BY`, `HAVING`, `ORDER BY`, and `LIMIT` in a single query.

**General Syntax:**

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING condition
ORDER BY column_name
LIMIT number_of_rows;
```

## 2. Display a Limited Number of Groups

Display only the first two department groups.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 0
ORDER BY DEPT_ID
LIMIT 2;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 21 | 1 |
| 22 | 6 |

**Explanation:**

1. `GROUP BY DEPT_ID` creates department-wise groups.
2. `COUNT(*)` counts employees in each department.
3. `HAVING COUNT(*) > 0` keeps groups containing employees.
4. `ORDER BY DEPT_ID` sorts the groups by department ID.
5. `LIMIT 2` returns only the first two groups.

## 3. Display the Department with the Highest Total Salary

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 0
ORDER BY TOTAL_SALARY DESC
LIMIT 1;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |

**Explanation:**

1. Employees are grouped department-wise.
2. `SUM(SALARY)` calculates the total salary of each department.
3. `HAVING` filters groups whose total salary is greater than zero.
4. `ORDER BY TOTAL_SALARY DESC` sorts the highest total first.
5. `LIMIT 1` returns only the department with the highest total salary.

## 4. Display the Two Departments with the Highest Average Salary

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 0
ORDER BY AVERAGE_SALARY DESC
LIMIT 2;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

**Explanation:**

1. Employees are grouped by department.
2. `AVG(SALARY)` calculates the average salary of each department.
3. `HAVING AVG(SALARY) > 0` filters the groups.
4. `ORDER BY AVERAGE_SALARY DESC` places the highest average first.
5. `LIMIT 2` returns the first two departments.

## 5. Display Two Departments Having Total Salary Greater Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
ORDER BY TOTAL_SALARY DESC
LIMIT 2;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 110 | 128000 |

**Explanation:**

1. Employees are grouped by department.
2. `SUM(SALARY)` calculates each department's total salary.
3. `HAVING SUM(SALARY) > 100000` keeps only departments whose total salary exceeds 100000.
4. `ORDER BY TOTAL_SALARY DESC` sorts the qualifying departments from highest to lowest.
5. `LIMIT 2` returns only two departments.

## 6. LIMIT with Offset

MySQL supports the following syntax:

```sql
LIMIT offset, row_count;
```

- `offset` specifies how many rows to skip.
- `row_count` specifies how many rows to return after skipping.

### Example: Skip the First Department and Display the Next Two Departments

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 0
ORDER BY TOTAL_SALARY DESC
LIMIT 1, 2;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 110 | 128000 |
| 24 | 120000 |

**Explanation:**

The grouped results are sorted in descending order of total salary.

- `1` skips the first row.
- `2` returns the next two rows.

Therefore, department 22 is skipped, and departments 110 and 24 are returned.

## 7. LIMIT with OFFSET Keyword

MySQL also supports the following syntax:

```sql
LIMIT row_count OFFSET offset;
```

This syntax expresses the same operation as `LIMIT offset, row_count`.

### Example: Skip the First Two Departments and Display the Next Two

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 0
ORDER BY TOTAL_SALARY DESC
LIMIT 2 OFFSET 2;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 24 | 120000 |
| 23 | 102500 |

**Explanation:**

- `LIMIT 2` requests two rows.
- `OFFSET 2` skips the first two rows.
- The next two rows are returned.

## 8. LIMIT with HAVING and Multiple Conditions

Display the two departments whose employee count is greater than 2 and average salary is greater than 25000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2
   AND AVG(SALARY) > 25000
ORDER BY AVERAGE_SALARY DESC
LIMIT 2;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500.0000 |
| 110 | 4 | 32000.0000 |

**Explanation:**

1. Employees are grouped by department.
2. `COUNT(*) > 2` keeps departments with more than two employees.
3. `AVG(SALARY) > 25000` keeps departments whose average salary exceeds 25000.
4. `AND` requires both conditions to be true.
5. `ORDER BY AVERAGE_SALARY DESC` sorts the qualifying groups.
6. `LIMIT 2` returns only the first two groups.

## 9. Important Points

1. `HAVING` filters grouped records.
2. `LIMIT` restricts the number of rows in the final result.
3. `ORDER BY` should be used when a particular sorting order is required before applying LIMIT.
4. `LIMIT 1` returns at most one row.
5. `LIMIT 2` returns at most two rows.
6. `LIMIT offset, row_count` skips rows and then returns the requested number.
7. `LIMIT row_count OFFSET offset` is an alternative MySQL syntax.
8. LIMIT is a MySQL-specific extension to SQL syntax and is commonly used for pagination.
9. If multiple rows have the same sorting value, include an additional column in `ORDER BY` to make the result order deterministic.

## 10. Difference Between HAVING and LIMIT

| HAVING | LIMIT |
|---|---|
| Filters groups based on conditions. | Restricts the number of returned rows. |
| Commonly used with GROUP BY. | Can be used with or without GROUP BY. |
| Supports aggregate conditions. | Does not filter using aggregate conditions itself. |
| Appears before ORDER BY and LIMIT. | Appears at the end of a SELECT query. |

## 11. Logical Query Processing Order

For a query using all these clauses, the simplified logical processing sequence is:

1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT
6. ORDER BY
7. LIMIT

**Remember:** SQL's logical processing order is different from the written order of clauses. LIMIT restricts the final rows after the qualifying groups have been selected and sorted.
