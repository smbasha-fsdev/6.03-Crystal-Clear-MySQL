# HAVING Practice Queries and Interview Programs in MySQL

## 1. Introduction

The `HAVING` clause is used to filter groups created by `GROUP BY`.

It is commonly used with aggregate functions such as:

- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`

This file contains practical SQL queries and interview-oriented problems using the existing `EMP` and `DEPT` tables.

## 2. Basic HAVING Practice Queries

### Example 1: Display Departments Having More Than 3 Employees

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 3;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 110 | 4 |

**Explanation:**

1. GROUP BY creates department-wise groups.
2. COUNT(*) counts employees in each department.
3. HAVING keeps departments having more than three employees.

### Example 2: Display Departments Having an Average Salary Greater Than 30000

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > 30000;
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 21 | 34000.0000 |
| 22 | 45500.0000 |
| 24 | 40000.0000 |
| 110 | 32000.0000 |

### Example 3: Display Departments Having Total Salary Greater Than 100000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 102500 |
| 24 | 120000 |
| 110 | 128000 |

### Example 4: Display Departments Having a Minimum Salary Less Than 15000

```sql
SELECT DEPT_ID,
       MIN(SALARY) AS MINIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MIN(SALARY) < 15000;
```

**Output:**

| DEPT_ID | MINIMUM_SALARY |
|---:|---:|
| 23 | 12000 |
| 24 | 12000 |
| 110 | 9500 |

### Example 5: Display Departments Having a Maximum Salary Greater Than 50000

```sql
SELECT DEPT_ID,
       MAX(SALARY) AS MAXIMUM_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING MAX(SALARY) > 50000;
```

**Output:**

| DEPT_ID | MAXIMUM_SALARY |
|---:|---:|
| 22 | 85000 |
| 24 | 55000 |
| 110 | 53000 |

## 3. HAVING with Multiple Conditions

### Example 6: Display Departments Having More Than 2 Employees and an Average Salary Greater Than 30000

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(*) > 2
   AND AVG(SALARY) > 30000;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 6 | 45500.0000 |
| 24 | 3 | 40000.0000 |
| 110 | 4 | 32000.0000 |

**Explanation:**

Both conditions must be satisfied:

1. Employee count must be greater than 2.
2. Average salary must be greater than 30000.

### Example 7: Display Departments Having Total Salary Greater Than 100000 OR Average Salary Greater Than 40000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 100000
    OR AVG(SALARY) > 40000;
```

**Output:**

| DEPT_ID | TOTAL_SALARY | AVERAGE_SALARY |
|---:|---:|---:|
| 22 | 273000 | 45500.0000 |
| 23 | 102500 | 25625.0000 |
| 24 | 120000 | 40000.0000 |
| 110 | 128000 | 32000.0000 |

**Explanation:**

OR requires at least one condition to be true.

- Department 22 satisfies both conditions.
- Departments 23, 24, and 110 satisfy the total salary condition.
- Therefore, all four departments are returned.

## 4. WHERE and HAVING Practice Queries

### Example 8: Display Departments Having at Least 2 Employees Earning More Than 30000

```sql
SELECT DEPT_ID,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMP
WHERE SALARY > 30000
GROUP BY DEPT_ID
HAVING COUNT(*) >= 2;
```

**Output:**

| DEPT_ID | EMPLOYEE_COUNT |
|---:|---:|
| 22 | 4 |
| 24 | 2 |
| 110 | 2 |

**Explanation:**

1. WHERE filters employees whose salary is greater than 30000.
2. GROUP BY creates department-wise groups from the remaining employees.
3. COUNT(*) counts the qualifying employees in each department.
4. HAVING keeps departments having at least two qualifying employees.

### Example 9: Display Departments Having a Total Salary Greater Than 50000 After Filtering Employees Earning More Than 20000

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
WHERE SALARY > 20000
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 50000;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 23 | 71000 |
| 24 | 108000 |
| 110 | 118500 |

**Explanation:**

1. WHERE removes employees earning 20000 or less.
2. GROUP BY groups the remaining employees by department.
3. SUM() calculates the total salary of each remaining group.
4. HAVING keeps groups whose total exceeds 50000.

## 5. HAVING with COUNT() and DISTINCT

### Example 10: Display Departments Having More Than 2 Distinct Job IDs

```sql
SELECT DEPT_ID,
       COUNT(DISTINCT JOB_ID) AS DISTINCT_JOB_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(DISTINCT JOB_ID) > 2;
```

**Output:**

| DEPT_ID | DISTINCT_JOB_COUNT |
|---:|---:|
| 22 | 6 |
| 23 | 4 |
| 24 | 3 |
| 110 | 4 |

**Explanation:**

1. Employees are grouped by department.
2. COUNT(DISTINCT JOB_ID) counts unique job IDs in each department.
3. HAVING keeps departments having more than two distinct job IDs.

## 6. HAVING with CASE and Conditional Aggregation

### Example 11: Display Departments Having at Least 2 Employees Earning 40000 or More

```sql
SELECT DEPT_ID,
       COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) AS HIGH_SALARY_COUNT
FROM EMP
GROUP BY DEPT_ID
HAVING COUNT(CASE
                 WHEN SALARY >= 40000 THEN 1
             END) >= 2;
```

**Output:**

| DEPT_ID | HIGH_SALARY_COUNT |
|---:|---:|
| 22 | 3 |
| 24 | 2 |

**Explanation:**

1. CASE returns 1 when salary is at least 40000.
2. Otherwise, CASE returns NULL.
3. COUNT() counts only non-NULL values.
4. HAVING keeps departments with at least two qualifying employees.

## 7. HAVING with JOIN

### Example 12: Display Department Names Having More Than 3 Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT
FROM DEPT D
INNER JOIN EMP E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) > 3;
```

**Output:**

| DEPT_ID | DEPT_NAME | EMPLOYEE_COUNT |
|---:|---|---:|
| 22 | Shipping | 6 |
| 23 | IT | 4 |
| 110 | Acc | 4 |

**Explanation:**

1. INNER JOIN combines matching records from DEPT and EMP.
2. GROUP BY groups employees by department.
3. COUNT(E.EMP_ID) counts employees in each department.
4. HAVING keeps departments having more than three employees.

### Example 13: Display Departments That Do Not Have Any Employees

```sql
SELECT D.DEPT_ID,
       D.DEPT_NAME,
       COUNT(E.EMP_ID) AS EMPLOYEE_COUNT
FROM DEPT D
LEFT JOIN EMP E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
HAVING COUNT(E.EMP_ID) = 0;
```

**Output:**

| DEPT_ID | DEPT_NAME | EMPLOYEE_COUNT |
|---:|---|---:|
| 20 | Admin | 0 |
| 26 | Admin | 0 |
| 190 | Contracting | 0 |

**Explanation:**

1. LEFT JOIN returns all departments, including those without matching employees.
2. COUNT(E.EMP_ID) counts only non-NULL employee IDs.
3. Departments without matching employees have a count of zero.
4. HAVING selects those departments.

## 8. HAVING with Subqueries

### Example 14: Display Departments Having an Average Salary Greater Than the Overall Employee Average

```sql
SELECT DEPT_ID,
       AVG(SALARY) AS AVERAGE_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING AVG(SALARY) > (
    SELECT AVG(SALARY)
    FROM EMP
);
```

**Output:**

| DEPT_ID | AVERAGE_SALARY |
|---:|---:|
| 22 | 45500.0000 |
| 24 | 40000.0000 |

**Explanation:**

1. The subquery calculates the overall average salary.
2. The outer query calculates the average salary department-wise.
3. HAVING compares each department's average with the overall average.
4. Only departments whose average is greater are returned.

## 9. HAVING with ORDER BY and LIMIT

### Example 15: Display the Top 3 Departments Based on Total Salary

```sql
SELECT DEPT_ID,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
GROUP BY DEPT_ID
HAVING SUM(SALARY) > 0
ORDER BY TOTAL_SALARY DESC
LIMIT 3;
```

**Output:**

| DEPT_ID | TOTAL_SALARY |
|---:|---:|
| 22 | 273000 |
| 110 | 128000 |
| 24 | 120000 |

**Explanation:**

1. GROUP BY creates department-wise groups.
2. SUM() calculates total salary for each department.
3. HAVING keeps groups whose total salary is greater than zero.
4. ORDER BY sorts departments from highest to lowest total salary.
5. LIMIT 3 returns only the first three departments.

## 10. HAVING without GROUP BY

### Example 16: Display the Overall Employee Count and Total Salary If the Employee Count Is Greater Than 10

```sql
SELECT COUNT(*) AS TOTAL_EMPLOYEES,
       SUM(SALARY) AS TOTAL_SALARY
FROM EMP
HAVING COUNT(*) > 10;
```

**Output:**

| TOTAL_EMPLOYEES | TOTAL_SALARY |
|---:|---:|
| 19 | 675500 |

**Explanation:**

1. There is no GROUP BY clause.
2. All employees are treated as one group.
3. COUNT(*) calculates the total number of employees.
4. SUM(SALARY) calculates the total salary.
5. HAVING checks whether the employee count is greater than 10.

## 11. Interview Questions and Answers

### Question 1: What is the purpose of the HAVING clause?

**Answer:**

The HAVING clause filters groups created by GROUP BY based on specified conditions. It is commonly used with aggregate functions.

### Question 2: What is the difference between WHERE and HAVING?

**Answer:**

| WHERE | HAVING |
|---|---|
| Filters individual rows. | Filters groups. |
| Applied before GROUP BY. | Applied after GROUP BY. |
| Cannot directly use aggregate functions in its condition. | Can use aggregate functions in its condition. |
| Can be used without GROUP BY. | Can also be used without GROUP BY in an aggregate query. |

### Question 3: Can we use HAVING without GROUP BY?

**Answer:**

Yes. When an aggregate query does not contain GROUP BY, all selected rows are treated as one group. HAVING filters that aggregate result.

### Question 4: Can we use WHERE and HAVING together?

**Answer:**

Yes. WHERE filters individual rows before grouping, and HAVING filters the resulting groups after aggregation.

### Question 5: Can we use multiple conditions in HAVING?

**Answer:**

Yes. We can combine conditions using logical operators such as AND, OR, and NOT.

### Question 6: Can we use aggregate functions in HAVING?

**Answer:**

Yes. Common aggregate functions used in HAVING include COUNT(), SUM(), AVG(), MIN(), and MAX().

### Question 7: Can we use aliases in HAVING in MySQL?

**Answer:**

Yes. MySQL allows SELECT-list aliases to be referenced in HAVING.

### Question 8: Can we use ORDER BY and LIMIT with HAVING?

**Answer:**

Yes. ORDER BY sorts the qualifying groups, and LIMIT restricts the number of rows returned.

### Question 9: What happens when the HAVING condition is false?

**Answer:**

The group that does not satisfy the HAVING condition is excluded from the result. In an aggregate query without GROUP BY, a false HAVING condition produces an empty result set.

### Question 10: Can we use HAVING with JOIN?

**Answer:**

Yes. We can join tables, group the matching records, and use HAVING to filter the resulting groups.

## 12. Important Revision Points

1. GROUP BY creates groups.
2. HAVING filters groups.
3. WHERE filters individual rows before grouping.
4. COUNT(*) counts all rows in a group.
5. COUNT(column_name) ignores NULL values.
6. COUNT(DISTINCT column_name) counts unique non-NULL values.
7. SUM() calculates the total of non-NULL values.
8. AVG() calculates the average of non-NULL values.
9. MIN() finds the smallest non-NULL value.
10. MAX() finds the largest non-NULL value.
11. HAVING supports multiple conditions.
12. HAVING can be used with JOIN.
13. HAVING can be used with subqueries.
14. HAVING can be used with CASE expressions and conditional aggregation.
15. HAVING can be used without GROUP BY in an aggregate query.
16. ORDER BY sorts the qualifying result rows.
17. LIMIT restricts the final number of returned rows.
18. In MySQL, SELECT-list aliases can be referenced in HAVING.

## 13. Logical Query Processing Order

For a SELECT query containing these clauses, the simplified logical processing order is:

1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT
6. ORDER BY
7. LIMIT

**Remember:** The logical processing order explains how SQL evaluates a query. It is not the same as the written order of the SQL clauses.
