# HAVING with Aggregate Functions in MySQL

## 1. Introduction

Aggregate functions perform calculations on multiple records and return a single result for each group.

The `HAVING` clause is commonly used with aggregate functions to filter groups based on their calculated results.

The aggregate functions frequently used with `HAVING` are:

| Aggregate Function | Purpose |
|---|---|
| `COUNT()` | Counts records or non-NULL values. |
| `SUM()` | Calculates the total of numeric values. |
| `AVG()` | Calculates the average of numeric values. |
| `MIN()` | Returns the minimum value. |
| `MAX()` | Returns the maximum value. |

**Example requirements:**

- Display departments having more than three employees.
- Display departments whose total salary is greater than 100000.
- Display departments whose average salary is greater than 30000.
- Display departments whose minimum salary is less than 15000.
- Display departments whose maximum salary is greater than 50000.

All examples in this document use the existing `EMP`, `DEPT`, and `J_GRADE` tables from `06 TABLES USED FOR QUERIES`.

No additional tables or sample records are created.

## 2. General Syntax

```sql
SELECT grouping_column,
       AGGREGATE_FUNCTION(column_name) AS alias_name
FROM table_name
GROUP BY grouping_column
HAVING AGGREGATE_FUNCTION(column_name) condition;
```

**Explanation:**

1. `SELECT` specifies the columns and calculated results to display.
2. `FROM` specifies the source table.
3. `GROUP BY` divides records into groups.
4. The aggregate function calculates a value for each group.
5. `HAVING` checks the calculated aggregate value.
6. Only groups satisfying the condition are returned.

## 3. Using COUNT() with HAVING

The `COUNT()` function is used to count records or non-NULL values.

### Example 1: Display Departments Having More Than Three Employees

**Requirement:**

Display department IDs having more than three employees.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

**Explanation:**

1. `GROUP BY DEPT_ID` groups employees department-wise.
2. `COUNT(*)` counts all employee records in each department.
3. `HAVING COUNT(*) > 3` filters departments having more than three employees.
4. Departments 22, 23, and 110 satisfy the condition.

### Example 2: Display Departments Having Exactly Four Employees

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) = 4
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 23 | 4 |
| 110 | 4 |

**Explanation:**

The equality operator checks whether the employee count is exactly four.

Therefore, departments 23 and 110 are returned.

### Example 3: Display Departments Having At Least Three Employees

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) >= 3
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

The `>=` operator includes departments having exactly three employees as well as those having more than three.

### Example 4: Display Departments Having Fewer Than Four Employees

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) < 4
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 21 | 1 |
| 24 | 3 |
| 25 | 1 |

The `<` operator excludes departments having four or more employees.

## 4. Using SUM() with HAVING

The `SUM()` function calculates the total of numeric values in each group.

### Example 1: Display Departments Whose Total Salary Is Greater Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

**Explanation:**

1. Employees are grouped department-wise.
2. `SUM(SALARY)` calculates the total salary for each department.
3. `HAVING SUM(SALARY) > 100000` filters the department groups.
4. Only departments having a total salary greater than 100000 are returned.

### Example 2: Display Departments Whose Total Salary Is Less Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) < 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 25 | 18000 |

Only departments whose total salary is less than 100000 are displayed.

### Example 3: Display Departments Whose Total Salary Is Between 100000 and 200000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) BETWEEN 100000 AND 200000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

`BETWEEN` includes both boundary values.

### Example 4: Display Departments Whose Total Salary Is Not Equal to 120000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) <> 120000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 25 | 18000 |
| 110 | 128000 |

Department 24 is excluded because its total salary is exactly 120000.

## 5. Using AVG() with HAVING

The `AVG()` function calculates the average of non-NULL numeric values in each group.

### Example 1: Display Departments Whose Average Salary Is Greater Than 30000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

**Explanation:**

The average salary is calculated separately for each department.

Only departments whose average salary is greater than 30000 are displayed.

### Example 2: Display Departments Whose Average Salary Is Less Than 30000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) < 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 23 | 25625.0000 |
| 25 | 18000.0000 |

### Example 3: Display Departments Whose Average Salary Is Between 25000 and 45000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) BETWEEN 25000 AND 45000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 23 | 25625.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

Both boundary values are included in the specified range.

## 6. Using MIN() with HAVING

The `MIN()` function returns the smallest non-NULL value in each group.

### Example 1: Display Departments Whose Lowest Salary Is Less Than 15000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS LOWEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 15000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | LOWEST_SALARY |
|---:|---:|
| 23 | 12000 |
| 24 | 12000 |
| 110 | 9500 |

**Explanation:**

1. Employees are grouped by department.
2. `MIN(SALARY)` identifies the lowest salary in each department.
3. `HAVING MIN(SALARY) < 15000` filters the groups.
4. Only departments having a lowest salary below 15000 are returned.

### Example 2: Display Departments Whose Lowest Salary Is Greater Than 15000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS LOWEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) > 15000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | LOWEST_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 28500 |
| 25 | 18000 |

Only departments whose minimum salary is greater than 15000 are returned.

## 7. Using MAX() with HAVING

The `MAX()` function returns the largest non-NULL value in each group.

### Example 1: Display Departments Whose Highest Salary Is Greater Than 50000

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) > 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | HIGHEST_SALARY |
|---:|---:|
| 22 | 85000 |
| 24 | 55000 |
| 110 | 53000 |

### Example 2: Display Departments Whose Highest Salary Is Less Than 50000

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) < 50000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | HIGHEST_SALARY |
|---:|---:|
| 21 | 34000 |
| 23 | 46000 |
| 25 | 18000 |

Only departments whose maximum salary is less than 50000 are returned.

## 8. Using Multiple Aggregate Functions in SELECT

We can use multiple aggregate functions in the same SELECT statement.

This allows us to calculate several values for each group.

### Example

Display the employee count, total salary, average salary, minimum salary, and maximum salary of every department.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY,
       MIN(SALARY) AS LOWEST_SALARY,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY | AVERAGE_SALARY | LOWEST_SALARY | HIGHEST_SALARY |
|---:|---:|---:|---:|---:|---:|
| 21 | 1 | 34000 | 34000.0000 | 34000 | 34000 |
| 22 | 6 | 273000 | 45500.0000 | 28500 | 85000 |
| 23 | 4 | 102500 | 25625.0000 | 12000 | 46000 |
| 24 | 3 | 120000 | 40000.0000 | 12000 | 55000 |
| 25 | 1 | 18000 | 18000.0000 | 18000 | 18000 |
| 110 | 4 | 128000 | 32000.0000 | 9500 | 53000 |

**Explanation:**

- `COUNT(*)` counts employees in each department.
- `SUM(SALARY)` calculates total salary.
- `AVG(SALARY)` calculates average salary.
- `MIN(SALARY)` finds the lowest salary.
- `MAX(SALARY)` finds the highest salary.

All five aggregate functions operate on the same department-wise groups.

## 9. Using Multiple Aggregate Functions in HAVING

We can use more than one aggregate function in the `HAVING` condition.

### Example 1: Filter Using COUNT() and SUM()

**Requirement:**

Display departments having more than three employees and total salary greater than 100000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3
AND SUM(SALARY) > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 6 | 273000 |
| 23 | 4 | 102500 |
| 110 | 4 | 128000 |

**Explanation:**

Both conditions must be true:

1. Employee count must be greater than three.
2. Total salary must be greater than 100000.

### Example 2: Filter Using COUNT() and AVG()

**Requirement:**

Display departments having more than two employees and average salary greater than 30000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2
AND AVG(SALARY) > 30000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500.0000 |
| 24 | 3 | 40000.0000 |
| 110 | 4 | 32000.0000 |

### Example 3: Filter Using MIN() and MAX()

**Requirement:**

Display departments whose lowest salary is less than 15000 and highest salary is greater than 40000.

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS LOWEST_SALARY,
       MAX(SALARY) AS HIGHEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 15000
AND MAX(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | LOWEST_SALARY | HIGHEST_SALARY |
|---:|---:|---:|
| 23 | 12000 | 46000 |
| 24 | 12000 | 55000 |
| 110 | 9500 | 53000 |

### Example 4: Filter Using SUM() and AVG()

**Requirement:**

Display departments whose total salary is greater than 100000 or average salary is greater than 40000.

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
OR AVG(SALARY) > 40000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 273000 | 45500.0000 |
| 23 | 102500 | 25625.0000 |
| 24 | 120000 | 40000.0000 |
| 110 | 128000 | 32000.0000 |

**Explanation:**

The `OR` operator requires at least one condition to be true.

- Departments 22, 23, and 110 satisfy the total-salary condition.
- Department 24 satisfies the total-salary condition.
- No department is required to satisfy both conditions.

## 10. Using Aggregate Aliases in HAVING

MySQL allows us to use SELECT-list aliases in the `HAVING` clause.

### Example

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING EMPLOYEE_COUNT > 3
AND TOTAL_SALARY > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 6 | 273000 |
| 23 | 4 | 102500 |
| 110 | 4 | 128000 |

**Explanation:**

- `EMPLOYEE_COUNT` is an alias for `COUNT(*)`.
- `TOTAL_SALARY` is an alias for `SUM(SALARY)`.
- MySQL permits these aliases in the `HAVING` condition.

Using aliases can make aggregate conditions easier to read.

## 11. Using COUNT(DISTINCT) with HAVING

`COUNT(DISTINCT column_name)` counts the distinct non-NULL values of a column within each group.

### Example

Display departments having more than one distinct job designation.

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 1
ORDER BY DEPT_ID;
```

**Explanation:**

1. Employees are grouped department-wise.
2. `COUNT(DISTINCT JOB_ID)` counts different job designations in each department.
3. `HAVING COUNT(DISTINCT JOB_ID) > 1` keeps departments having more than one distinct job designation.

The exact output depends on the existing `JOB_ID` values in the EMP table.

**Important:** `COUNT(DISTINCT JOB_ID)` ignores NULL values. If a department has only NULL values in `JOB_ID`, its distinct count is zero.

## 12. Using HAVING with Joined Tables and Aggregate Functions

We can combine `HAVING` with aggregate functions after joining `EMP` and `DEPT`.

### Example

Display department names, employee counts, and total salaries for departments having more than three employees.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT,
       SUM(E.SALARY) AS TOTAL_SALARY
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 3
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---|---:|---:|
| 22 | Shipping | 6 | 273000 |
| 23 | IT | 4 | 102500 |
| 110 | Acc | 4 | 128000 |

**Explanation:**

1. `INNER JOIN` combines matching records from `EMP` and `DEPT`.
2. `GROUP BY` groups employees by department.
3. `COUNT(E.EMP_ID)` counts employees in each department.
4. `SUM(E.SALARY)` calculates the department-wise total salary.
5. `HAVING COUNT(E.EMP_ID) > 3` filters the groups.

## 13. Important Points About Aggregate Functions with HAVING

1. Aggregate functions calculate values for groups.
2. `COUNT(*)` counts all rows in a group.
3. `COUNT(column_name)` counts only non-NULL values.
4. `SUM(column_name)` calculates the sum of non-NULL numeric values.
5. `AVG(column_name)` calculates the average of non-NULL numeric values.
6. `MIN(column_name)` returns the smallest non-NULL value.
7. `MAX(column_name)` returns the largest non-NULL value.
8. Multiple aggregate functions can be used in one SELECT statement.
9. Multiple aggregate conditions can be combined in HAVING.
10. MySQL allows SELECT-list aliases in HAVING.
11. `COUNT(DISTINCT column_name)` counts distinct non-NULL values.
12. When aggregate functions receive no non-NULL values, `SUM()`, `AVG()`, `MIN()`, and `MAX()` return NULL; `COUNT()` returns zero.
13. `HAVING` can filter groups based on aggregate results.
14. `WHERE` should generally be used for filtering individual records before grouping.

## 14. Common Mistakes

### Mistake 1: Using COUNT() in WHERE

Incorrect:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE COUNT(*) > 3
GROUP BY DEPT_ID;
```

This is incorrect because aggregate functions cannot be used directly in the `WHERE` condition.

Correct:

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

### Mistake 2: Forgetting GROUP BY

Incorrect:

```sql
SELECT DEPT_ID,
       SUM(SALARY)
FROM EMP;
```

With `ONLY_FULL_GROUP_BY` enabled, selecting `DEPT_ID` alongside an aggregate without grouping it causes an error.

Correct:

```sql
SELECT DEPT_ID,
       SUM(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

### Mistake 3: Confusing COUNT(*) and COUNT(column_name)

`COUNT(*)` counts all rows.

`COUNT(column_name)` counts only rows where the specified column is not NULL.

For counting employee records, `COUNT(*)` is appropriate when each row represents one employee.

### Mistake 4: Using AND When OR Is Required

Consider the requirement:

Display departments having more than three employees or total salary greater than 100000.

Incorrect:

```sql
HAVING COUNT(*) > 3
AND SUM(SALARY) > 100000
```

Correct:

```sql
HAVING COUNT(*) > 3
OR SUM(SALARY) > 100000
```

Use `OR` when either condition is sufficient.

## 15. Practice Questions

Write MySQL queries using the existing `EMP`, `DEPT`, and `J_GRADE` tables.

1. Display departments having more than five employees using `COUNT()`.
2. Display departments having fewer than three employees using `COUNT()`.
3. Display departments whose total salary is greater than 150000 using `SUM()`.
4. Display departments whose total salary is between 100000 and 200000 using `SUM()`.
5. Display departments whose average salary is greater than 35000 using `AVG()`.
6. Display departments whose average salary is less than 25000 using `AVG()`.
7. Display departments whose lowest salary is less than 10000 using `MIN()`.
8. Display departments whose highest salary is greater than 60000 using `MAX()`.
9. Display departments having more than three employees and total salary greater than 100000.
10. Display departments having more than two employees and average salary greater than 30000.
11. Display departments whose minimum salary is less than 15000 and maximum salary is greater than 40000.
12. Display departments whose total salary is greater than 100000 or average salary is greater than 40000.
13. Display departments having more than one distinct job designation.
14. Display department names and total salaries for departments having more than three employees using `EMP` and `DEPT`.
15. Display all aggregate calculations department-wise and filter departments whose total salary is greater than 100000.

## 16. Interview Questions and Answers

**Q1. Which aggregate functions are commonly used with HAVING?**

`COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()` are commonly used with HAVING.

**Q2. Can we use multiple aggregate functions in one query?**

Yes. Multiple aggregate functions can be used in the same SELECT statement.

**Q3. Can we use multiple aggregate functions in the HAVING condition?**

Yes. Multiple aggregate conditions can be combined using logical operators.

**Q4. What is the difference between COUNT(*) and COUNT(column_name)?**

`COUNT(*)` counts all rows, whereas `COUNT(column_name)` counts only non-NULL values in the specified column.

**Q5. Does SUM() include NULL values?**

No. `SUM()` ignores NULL values.

**Q6. Does AVG() include NULL values?**

No. `AVG()` ignores NULL values when calculating the average.

**Q7. What does MIN() return?**

`MIN()` returns the smallest non-NULL value in the group.

**Q8. What does MAX() return?**

`MAX()` returns the largest non-NULL value in the group.

**Q9. Can we use aggregate aliases in HAVING?**

Yes. MySQL permits SELECT-list aliases in the HAVING clause.

**Q10. Can we use COUNT(DISTINCT column_name) in HAVING?**

Yes. It counts distinct non-NULL values within each group and can be used in a HAVING condition.

**Q11. What happens when SUM() receives only NULL values?**

`SUM()` returns NULL when there are no non-NULL values to sum.

**Q12. What happens when COUNT() receives no matching rows?**

`COUNT()` returns zero for an empty group or a group with no non-NULL values in the counted column.

**Q13. Can we use aggregate functions with HAVING after a JOIN?**

Yes. We can join tables, group the joined records, calculate aggregate values, and filter the groups using HAVING.

**Q14. Can we use aggregate functions directly in WHERE?**

No. Aggregate functions cannot be used directly in WHERE conditions. Use HAVING for filtering aggregate results.

**Q15. Why do we use GROUP BY with aggregate functions?**

`GROUP BY` divides records into groups so that aggregate functions can calculate separate results for each group.
