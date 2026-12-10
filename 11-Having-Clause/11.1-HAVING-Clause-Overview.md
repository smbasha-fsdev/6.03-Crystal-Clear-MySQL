# HAVING Clause in MySQL – Complete Overview

## 1. Introduction

The `HAVING` clause in MySQL is used to filter groups of records based on specified conditions.

It is mainly used with the `GROUP BY` clause and aggregate functions such as:

- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`

The `HAVING` clause filters groups after the grouping and aggregate calculations have been performed.

**Definition:**

The `HAVING` clause is used to filter groups of records based on a specified condition, particularly when aggregate functions are involved.

## 2. Tables Used in This Document

All examples in this document use the existing practice tables from the `06 Tables Used for Queries` folder.

The three established tables are:

1. `EMP` – Contains employee information.
2. `DEPT` – Contains department information.
3. `J_GRADE` – Contains salary-grade information.

### EMP Table

Important columns used in this document:

| Column | Description |
|---|---|
| EMP_ID | Employee ID |
| F_NAME | Employee first name |
| L_NAME | Employee last name |
| JOB_ID | Employee job designation |
| SALARY | Employee salary |
| DEPT_ID | Department ID |

The EMP table contains 19 employee records.

### DEPT Table

Important columns:

| Column | Description |
|---|---|
| DEPT_ID | Department ID |
| DEPT_NAME | Department name |
| MANAGER_ID | Department manager ID |
| LOC_ID | Location ID |

The DEPT table contains 9 department records.

### J_GRADE Table

Columns:

| Column | Description |
|---|---|
| GRADE | Salary grade |
| LOW_SAL | Lower salary limit |
| HIGH_SAL | Upper salary limit |

The J_GRADE table contains 7 salary grades.

**Important:** These tables are already created and populated in the practice database. Do not create additional tables for the examples in this documentation.

## 3. Why Do We Need the HAVING Clause?

Consider the existing `EMP` table.

Suppose we want to:

1. Calculate the total salary of each department.
2. Display only those departments whose total salary is greater than 100000.

First, we calculate the department-wise total salary.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 21 | 34000 |
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 25 | 18000 |
| 110 | 128000 |

Now, suppose we want only departments whose total salary is greater than 100000.

We cannot directly use an aggregate function such as `SUM()` in the `WHERE` condition.

For this requirement, we use the `HAVING` clause.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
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

1. `FROM EMP` retrieves records from the EMP table.
2. `GROUP BY DEPT_ID` groups employees department-wise.
3. `SUM(SALARY)` calculates the total salary of each department.
4. `HAVING SUM(SALARY) > 100000` filters the groups.
5. Only departments satisfying the condition are displayed.
6. `ORDER BY DEPT_ID` sorts the resulting groups by department ID.

## 4. Syntax of HAVING Clause

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING condition;
```

**Explanation:**

- `SELECT`: Specifies the columns and calculated results to display.
- `FROM`: Specifies the table from which records are retrieved.
- `GROUP BY`: Groups records based on one or more columns.
- `HAVING`: Filters the groups based on a condition.
- `condition`: Specifies the condition that each group must satisfy.

## 5. Logical Processing Order of HAVING

For a typical grouped SELECT query, the logical processing order is:

1. `FROM`
2. `WHERE`
3. `GROUP BY`
4. Aggregate calculations
5. `HAVING`
6. `SELECT`
7. `DISTINCT`
8. `ORDER BY`
9. `LIMIT`

**Important:**

- `WHERE` filters individual records before grouping.
- `HAVING` filters groups after grouping and aggregate calculations.

This is the logical processing order. The MySQL optimizer may use a different physical execution plan.

## 6. Difference Between WHERE and HAVING

Both `WHERE` and `HAVING` are used to filter data, but they work at different stages.

| WHERE | HAVING |
|---|---|
| Filters individual records. | Filters groups of records. |
| Applied before grouping. | Applied after grouping. |
| Commonly used with ordinary column conditions. | Commonly used with aggregate conditions. |
| Cannot directly use aggregate functions in its condition. | Can use aggregate functions in its condition. |
| Can be used without `GROUP BY`. | Can also be used without `GROUP BY`. |
| Reduces records before grouping. | Reduces groups after grouping. |

### Example Using WHERE

Display employees whose salary is greater than 40000.

```sql
SELECT EMP_ID, F_NAME, JOB_ID, SALARY, DEPT_ID
FROM EMP
WHERE SALARY > 40000
ORDER BY EMP_ID;
```

**Output:**

| EMP_ID | F_NAME | JOB_ID | SALARY | DEPT_ID |
|---:|---|---|---:|---:|
| 2 | Prabhakaran | AD_VP | 45000 | 22 |
| 3 | DEEP | AD_VP | 55000 | 24 |
| 7 | Shashi | ST_MAN | 85000 | 22 |
| 10 | Adam | ST_CLERK | 53000 | 110 |
| 11 | Meghana | ST_CLERK | 53000 | 24 |
| 13 | Braven | SA_REP | 45500 | 22 |
| 14 | Mamatha | SA_REP | 46000 | 23 |

Here, `WHERE` filters individual employee records.

### Example Using HAVING

Display departments whose average salary is greater than 30000.

```sql
SELECT DEPT_ID, AVG(SALARY) AS AVERAGE_SALARY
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

Here, `HAVING` filters department-wise groups based on their average salaries.

## 7. Can We Use HAVING Without GROUP BY?

Yes.

In MySQL, the `HAVING` clause can be used without an explicit `GROUP BY` clause.

When a query uses aggregate functions without `GROUP BY`, the entire selected set of rows is treated as one group.

### Example

Display the total salary of all employees only if the total salary is greater than 600000.

```sql
SELECT SUM(SALARY) AS TOTAL_SALARY
FROM EMP
HAVING SUM(SALARY) > 600000;
```

**Output:**

| TOTAL_SALARY |
|---:|
| 675500 |

**Explanation:**

1. `SUM(SALARY)` calculates the total salary of all 19 employees.
2. The total salary is 675500.
3. `HAVING SUM(SALARY) > 600000` checks the aggregate result.
4. Since the condition is true, the result is displayed.

If the condition were false, the query would return an empty result.

## 8. Can We Use HAVING Without Aggregate Functions in Its Condition?

Yes.

The `HAVING` clause can also filter groups using ordinary grouping columns without using an aggregate function in the condition.

### Example

Display the employee count of department 22.

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING DEPT_ID = 22;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |

Here, `HAVING` filters the grouped department result using the department ID.

However, when filtering individual records before grouping, using `WHERE` is generally more appropriate.

## 9. Can We Use Aggregate Functions in HAVING?

Yes.

Aggregate functions are commonly used inside the `HAVING` condition.

### Example 1: Using COUNT()

Display departments having more than three employees.

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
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

### Example 2: Using SUM()

Display departments whose total salary is greater than 100000.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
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

### Example 3: Using AVG()

Display departments whose average salary is greater than 30000.

```sql
SELECT DEPT_ID, AVG(SALARY) AS AVERAGE_SALARY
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

### Example 4: Using MAX()

Display departments whose highest salary is greater than 50000.

```sql
SELECT DEPT_ID, MAX(SALARY) AS HIGHEST_SALARY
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

### Example 5: Using MIN()

Display departments whose lowest salary is less than 20000.

```sql
SELECT DEPT_ID, MIN(SALARY) AS LOWEST_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 20000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | LOWEST_SALARY |
|---:|---:|
| 23 | 12000 |
| 24 | 12000 |
| 25 | 18000 |
| 110 | 9500 |

## 10. Can We Use Multiple Conditions in HAVING?

Yes.

We can combine multiple conditions in the `HAVING` clause using logical operators such as:

- `AND`
- `OR`
- `NOT`

### Example

Display departments having more than two employees and total salary greater than 100000.

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2
AND SUM(SALARY) > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | TOTAL_SALARY |
|---:|---:|---:|
| 22 | 6 | 273000 |
| 23 | 4 | 102500 |
| 24 | 3 | 120000 |
| 110 | 4 | 128000 |

Both conditions must be true for a department to appear.

## 11. Can We Use ORDER BY with HAVING?

Yes.

We can use `ORDER BY` after `HAVING` to sort the filtered groups.

### Example

Display departments whose total salary is greater than 100000 and sort them by total salary in descending order.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
ORDER BY TOTAL_SALARY DESC;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 110 | 128000 |
| 24 | 120000 |
| 23 | 102500 |

## 12. Can We Use LIMIT with HAVING?

Yes.

We can use `LIMIT` after `HAVING` and `ORDER BY` to restrict the number of groups returned.

### Example

Display the department having the highest total salary.

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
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

## 13. Can We Use Column Aliases in HAVING?

Yes.

MySQL permits the use of a SELECT-list alias in the `HAVING` clause.

### Example

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING TOTAL_SALARY > 100000
ORDER BY DEPT_ID;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

Here, `TOTAL_SALARY` is an alias for `SUM(SALARY)`.

Using the alias makes the query easier to read.

## 14. Using HAVING with EMP and DEPT Tables

The `EMP` table contains `DEPT_ID`, and the `DEPT` table also contains `DEPT_ID`.

We can join these tables to display department names along with aggregate results.

### Example

Display department names having more than two employees.

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT
FROM DEPT D
INNER JOIN EMP E
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 2
ORDER BY D.DEPT_ID;
```

**Output:**

| DEPT_ID | DEPT_NAME | EMPLOYEE_COUNT |
|---:|---|---:|
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 24 | Sales | 3 |
| 110 | Acc | 4 |

**Explanation:**

1. `DEPT D` selects the department table and assigns alias `D`.
2. `EMP E` selects the employee table and assigns alias `E`.
3. `INNER JOIN` combines matching department and employee records.
4. `ON D.DEPT_ID = E.DEPT_ID` matches employees with their departments.
5. `GROUP BY` creates one group for each department.
6. `COUNT(E.EMP_ID)` counts employees in each department.
7. `HAVING COUNT(E.EMP_ID) > 2` keeps departments having more than two employees.
8. `ORDER BY` sorts the result by department ID.

## 15. Important Rules of HAVING Clause

1. `HAVING` is commonly used with `GROUP BY`.
2. `HAVING` filters groups rather than individual records.
3. Aggregate functions can be used in the `HAVING` condition.
4. `HAVING` can be used without an explicit `GROUP BY`.
5. `HAVING` can be used without an aggregate function in its condition.
6. Multiple conditions can be combined using `AND`, `OR`, and `NOT`.
7. `ORDER BY` can be used after `HAVING`.
8. `LIMIT` can be used after `HAVING` and `ORDER BY`.
9. MySQL permits SELECT-list aliases in `HAVING`.
10. When a query groups records, selected nonaggregated columns must satisfy MySQL's grouping rules, particularly when `ONLY_FULL_GROUP_BY` is enabled.
11. Conditions that filter individual rows should generally be written in `WHERE` rather than `HAVING`.
12. `HAVING` conditions involving aggregate functions are evaluated against calculated group results.

## 16. Common Mistakes While Using HAVING

### Mistake 1: Using Aggregate Functions in WHERE

Incorrect:

```sql
SELECT DEPT_ID, SUM(SALARY)
FROM EMP
WHERE SUM(SALARY) > 100000
GROUP BY DEPT_ID;
```

This produces an error because aggregate functions cannot be used directly in the `WHERE` condition.

Correct:

```sql
SELECT DEPT_ID, SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000;
```

### Mistake 2: Using HAVING Instead of WHERE for Individual Records

Less appropriate:

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING DEPT_ID = 22;
```

More appropriate:

```sql
SELECT DEPT_ID, COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE DEPT_ID = 22
GROUP BY DEPT_ID;
```

Both queries return the same group, but `WHERE` filters individual records before grouping.

### Mistake 3: Forgetting GROUP BY

Suppose we want department-wise total salaries.

Incorrect:

```sql
SELECT DEPT_ID, SUM(SALARY)
FROM EMP;
```

With `ONLY_FULL_GROUP_BY` enabled, this query produces an error because `DEPT_ID` is neither aggregated nor functionally dependent on the aggregate query's grouping.

Correct:

```sql
SELECT DEPT_ID, SUM(SALARY)
FROM EMP
GROUP BY DEPT_ID;
```

## 17. Summary

| Concept | Explanation |
|---|---|
| HAVING | Filters groups of records. |
| GROUP BY | Creates groups based on specified columns. |
| WHERE | Filters individual records before grouping. |
| COUNT() | Counts records or non-NULL values. |
| SUM() | Calculates the total of numeric values. |
| AVG() | Calculates the average of numeric values. |
| MIN() | Finds the minimum value. |
| MAX() | Finds the maximum value. |
| HAVING without GROUP BY | Can filter an implicit aggregate group. |
| HAVING with ORDER BY | Filters groups and sorts the remaining results. |
| HAVING with LIMIT | Restricts the number of returned groups. |
| HAVING with aliases | MySQL permits SELECT-list aliases in HAVING. |

## 18. Interview Questions and Answers

**Q1. What is the HAVING clause in MySQL?**

The `HAVING` clause is used to filter grouped records based on specified conditions. It is commonly used with `GROUP BY` and aggregate functions.

**Q2. Why do we use HAVING?**

We use `HAVING` when we need to filter groups based on calculated aggregate values such as total salary, average salary, or employee count.

**Q3. What is the difference between WHERE and HAVING?**

`WHERE` filters individual records before grouping, whereas `HAVING` filters groups after grouping and aggregate calculations.

**Q4. Can we use aggregate functions in WHERE?**

No. Aggregate functions cannot be directly used in the `WHERE` condition. We use `HAVING` to filter based on aggregate results.

**Q5. Can we use HAVING without GROUP BY?**

Yes. MySQL allows `HAVING` without an explicit `GROUP BY`. When aggregate functions are used, the selected rows are treated as one group.

**Q6. Can we use HAVING without aggregate functions?**

Yes. We can use `HAVING` with grouping columns even when the condition does not contain an aggregate function.

**Q7. Can we use multiple conditions in HAVING?**

Yes. We can combine conditions using `AND`, `OR`, and `NOT`.

**Q8. Can we use ORDER BY with HAVING?**

Yes. `ORDER BY` is written after `HAVING` to sort the filtered groups.

**Q9. Can we use LIMIT with HAVING?**

Yes. `LIMIT` can be used after `HAVING` and `ORDER BY` to restrict the number of returned rows.

**Q10. Can we use column aliases in HAVING?**

Yes. MySQL permits SELECT-list aliases in the `HAVING` clause.

**Q11. Which clause is processed first: WHERE or HAVING?**

In logical query processing, `WHERE` is applied before grouping, whereas `HAVING` is applied after grouping and aggregate calculations.

**Q12. Is HAVING mandatory whenever GROUP BY is used?**

No. `HAVING` is optional. We use it only when we need to filter grouped results.

**Q13. Can we use GROUP BY without HAVING?**

Yes. We can group records without filtering the resulting groups.

**Q14. Can we use HAVING with JOIN?**

Yes. We can join multiple tables, group the resulting records, and use `HAVING` to filter the groups.

**Q15. Can we use subqueries inside HAVING?**

Yes. Subqueries can be used in `HAVING` conditions to compare group-level aggregate values with other calculated values.
