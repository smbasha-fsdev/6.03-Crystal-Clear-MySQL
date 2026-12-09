# GROUP BY WITH MULTIPLE AGGREGATE FUNCTIONS IN MYSQL

## 1. Introduction

In MySQL, we can use multiple aggregate functions in a single `SELECT` statement with the `GROUP BY` clause.

This allows us to calculate different summary values for each group in one query.

Common aggregate functions include:

- `COUNT()` – Counts rows or non-NULL values.
- `SUM()` – Calculates the total.
- `AVG()` – Calculates the average.
- `MAX()` – Returns the maximum value.
- `MIN()` – Returns the minimum value.

For example, we can display the employee count, total salary, average salary, highest salary, and lowest salary for every department using a single query.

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

## 3. Use COUNT() and SUM() Together

**Question:** Display the employee count and total salary in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary |
|---|---:|---:|
| HR | 3 | 82000.00 |
| IT | 3 | 123000.00 |
| Sales | 3 | 103000.00 |

**Explanation:**

1. `dept` identifies each department.
2. `COUNT(*)` counts all employees in each department.
3. `SUM(salary)` calculates the total salary in each department.
4. `GROUP BY dept` forms separate department groups.
5. Both aggregate functions calculate their results independently for every group.

## 4. Use COUNT() and AVG() Together

**Question:** Display the number of employees and average salary in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | average_salary |
|---|---:|---:|
| HR | 3 | 27333.3333 |
| IT | 3 | 41000.0000 |
| Sales | 3 | 34333.3333 |

**Explanation:**

- `COUNT(*)` counts employees in each department.
- `AVG(salary)` calculates the average salary in each department.
- `GROUP BY dept` creates the department-wise groups.

## 5. Use MAX() and MIN() Together

**Question:** Display the highest and lowest salaries in each department.

**SQL query:**

```sql
SELECT dept,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | highest_salary | lowest_salary |
|---|---:|---:|
| HR | 40000.00 | 20000.00 |
| IT | 50000.00 | 35000.00 |
| Sales | 45000.00 | 28000.00 |

**Explanation:**

- `MAX(salary)` returns the highest salary in each department.
- `MIN(salary)` returns the lowest salary in each department.
- `GROUP BY dept` calculates these values separately for every department.

## 6. Use All Five Aggregate Functions Together

**Question:** Display the employee count, total salary, average salary, highest salary, and lowest salary in each department.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM employee
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary | average_salary | highest_salary | lowest_salary |
|---|---:|---:|---:|---:|---:|
| HR | 3 | 82000.00 | 27333.3333 | 40000.00 | 20000.00 |
| IT | 3 | 123000.00 | 41000.0000 | 50000.00 | 35000.00 |
| Sales | 3 | 103000.00 | 34333.3333 | 45000.00 | 28000.00 |

**Explanation:**

1. `COUNT(*)` counts employees in each department.
2. `SUM(salary)` calculates the total salary.
3. `AVG(salary)` calculates the average salary.
4. `MAX(salary)` identifies the highest salary.
5. `MIN(salary)` identifies the lowest salary.
6. `GROUP BY dept` performs all these calculations separately for each department.

**Important:** We do not need to write five separate queries. Multiple aggregate functions can be included in the same grouped query.

## 7. Multiple Aggregate Functions with Multiple Grouping Columns

We can calculate multiple aggregate values for groups formed using more than one column.

**Question:** Display the employee count, total salary, and average salary for every department-and-job combination.

**SQL query:**

```sql
SELECT dept,
       job,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept, job;
```

**Expected output:**

| dept | job | employee_count | total_salary | average_salary |
|---|---|---:|---:|---:|
| HR | Clerk | 2 | 42000.00 | 21000.0000 |
| HR | Manager | 1 | 40000.00 | 40000.0000 |
| IT | Developer | 2 | 73000.00 | 36500.0000 |
| IT | Manager | 1 | 50000.00 | 50000.0000 |
| Sales | Executive | 2 | 58000.00 | 29000.0000 |
| Sales | Manager | 1 | 45000.00 | 45000.0000 |

**Explanation:**

1. `dept` and `job` identify the grouping columns.
2. `COUNT(*)` counts employees in each department-and-job combination.
3. `SUM(salary)` calculates the total salary for each combination.
4. `AVG(salary)` calculates the average salary for each combination.
5. `GROUP BY dept, job` creates a separate group for every unique combination.

## 8. Multiple Aggregate Functions with WHERE

We can filter individual rows before calculating multiple aggregate values for each group.

**Question:** Display the employee count, total salary, and average salary in each department, considering only employees whose salary is greater than 30000.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary
FROM employee
WHERE salary > 30000
GROUP BY dept;
```

**Expected output:**

| dept | employee_count | total_salary | average_salary |
|---|---:|---:|---:|
| HR | 1 | 40000.00 | 40000.0000 |
| IT | 3 | 123000.00 | 41000.0000 |
| Sales | 1 | 45000.00 | 45000.0000 |

**Explanation:**

1. `WHERE salary > 30000` filters employee records.
2. `GROUP BY dept` groups the remaining records department-wise.
3. `COUNT(*)` counts the remaining employees in each department.
4. `SUM(salary)` calculates their total salary.
5. `AVG(salary)` calculates their average salary.

All aggregate calculations use only the rows that satisfy the `WHERE` condition.

## 9. Multiple Aggregate Functions with HAVING

We can use `HAVING` to filter groups based on aggregate results.

**Question:** Display departments whose total salary is greater than 100000, along with employee count and average salary.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept
HAVING SUM(salary) > 100000;
```

**Expected output:**

| dept | employee_count | total_salary | average_salary |
|---|---:|---:|---:|
| IT | 3 | 123000.00 | 41000.0000 |
| Sales | 3 | 103000.00 | 34333.3333 |

**Explanation:**

1. `GROUP BY dept` creates department-wise groups.
2. `COUNT(*)`, `SUM(salary)`, and `AVG(salary)` calculate aggregate results.
3. `HAVING SUM(salary) > 100000` retains only departments whose total salary exceeds 100000.
4. HR is excluded because its total salary is 82000.

## 10. Multiple Aggregate Functions with ORDER BY

We can sort grouped results using one of the aggregate calculations.

**Question:** Display the employee count, total salary, and average salary in each department. Sort departments by average salary from highest to lowest.

**SQL query:**

```sql
SELECT dept,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary
FROM employee
GROUP BY dept
ORDER BY average_salary DESC;
```

**Expected output:**

| dept | employee_count | total_salary | average_salary |
|---|---:|---:|---:|
| IT | 3 | 123000.00 | 41000.0000 |
| Sales | 3 | 103000.00 | 34333.3333 |
| HR | 3 | 82000.00 | 27333.3333 |

**Explanation:**

1. `GROUP BY dept` creates department-wise groups.
2. The aggregate functions calculate the requested summary values.
3. `ORDER BY average_salary DESC` sorts the groups using the calculated average salary.

## 11. Important Rules to Remember

1. We can use multiple aggregate functions in one `SELECT` statement.
2. Each aggregate function calculates its result separately for every group.
3. `COUNT(*)` counts rows, including rows containing NULL values.
4. `COUNT(column_name)` ignores NULL values in that column.
5. `SUM()`, `AVG()`, `MIN()`, and `MAX()` ignore NULL values in their input column.
6. If a group has no non-NULL values for an aggregate input, `SUM()`, `AVG()`, `MIN()`, and `MAX()` return NULL.
7. `WHERE` filters rows before grouping.
8. `HAVING` filters groups after aggregate calculations.
9. `ORDER BY` sorts the final grouped result.
10. We can group by one or multiple columns.
11. When `ONLY_FULL_GROUP_BY` is enabled, selected non-aggregated columns must be valid grouping expressions or otherwise functionally dependent on the grouping columns.
12. Aggregate functions cannot generally be nested directly inside other aggregate functions at the same query level.

## 12. Interview Questions and Answers

**Q1. Can we use multiple aggregate functions with GROUP BY?**

Yes. We can use `COUNT()`, `SUM()`, `AVG()`, `MAX()`, and `MIN()` together in one grouped query.

**Q2. Do we need to write separate queries for each aggregate function?**

No. Multiple aggregate functions can be included in the same `SELECT` statement.

**Q3. Can we use multiple aggregate functions with multiple grouping columns?**

Yes. We can group by multiple columns and calculate several aggregate values for each group.

**Q4. Can we use WHERE with multiple aggregate functions?**

Yes. `WHERE` filters individual rows before grouping and aggregate calculations.

**Q5. Can we use HAVING with multiple aggregate functions?**

Yes. `HAVING` can filter groups using aggregate conditions.

**Q6. Can we sort grouped results using an aggregate result?**

Yes. We can use an aggregate expression or its select-list alias in `ORDER BY`.

**Q7. What is the difference between COUNT(*) and COUNT(column_name)?**

`COUNT(*)` counts all rows, whereas `COUNT(column_name)` counts only rows where that column is not NULL.

**Q8. What happens when an aggregate function receives only NULL values in a group?**

`COUNT(column_name)` returns 0. `SUM()`, `AVG()`, `MIN()`, and `MAX()` return NULL when there are no non-NULL input values.

**Q9. Can we use aggregate functions without GROUP BY?**

Yes. Without `GROUP BY`, an aggregate query generally calculates one result for the entire set of rows.

**Q10. What is the advantage of using multiple aggregate functions in one query?**

It reduces the need for separate queries and provides several summary calculations for each group in a single result.
